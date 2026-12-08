from datetime import date

import pandas as pd
import oracledb
import streamlit as st


st.set_page_config(
    page_title="Concrete Quality Control",
    page_icon="CQ",
    layout="wide",
)

st.markdown("""
<style>
:root { --ink:#16202a; --muted:#667085; --line:#dfe5e8; --green:#17795e; --orange:#c26a21; --red:#b42318; }
html, body, [class*="css"] { font-family: "Segoe UI", sans-serif; }
.block-container { max-width: 1180px; padding-top: 1.5rem; }
.topbar { display:flex; justify-content:space-between; align-items:center; border-bottom:1px solid var(--line); padding-bottom:.8rem; margin-bottom:1.2rem; }
.topbar h1 { font-size:1.35rem; margin:0; color:var(--ink); }
.topbar span { color:var(--muted); font-size:.85rem; }
div[data-testid="stMetric"] { border:1px solid var(--line); border-radius:8px; padding:.8rem 1rem; background:#fff; }
div[data-testid="stMetric"] label { color:var(--muted); }
section[data-testid="stSidebar"] { border-right:1px solid var(--line); }
.stTabs [data-baseweb="tab-list"] { gap:.6rem; }
.stTabs [data-baseweb="tab"] { height:42px; }
</style>
""", unsafe_allow_html=True)

st.markdown('<div class="topbar"><h1>Concrete Quality Control</h1><span>C188_EMERY_CONCRETE_DB</span></div>', unsafe_allow_html=True)


import os


def get_connection():
    try:
        if "oracle" in st.secrets:
            config = st.secrets["oracle"]
            username = config["username"]
            password = config["password"]
            host = config["host"]
            port = int(config["port"])
            service_name = config["service_name"]
        else:
            raise RuntimeError("Oracle secrets not found")
    except Exception:
        username = os.getenv("ORACLE_USERNAME", "emery_admin")
        password = os.getenv("ORACLE_PASSWORD")
        host = os.getenv("ORACLE_HOST", "localhost")
        port = int(os.getenv("ORACLE_PORT", "1521"))
        service_name = os.getenv("ORACLE_SERVICE", "C188_EMERY_CONCRETE_DB")
        if not password:
            raise RuntimeError("Set ORACLE_PASSWORD or configure .streamlit/secrets.toml.")

    return oracledb.connect(
        user=username,
        password=password,
        host=host,
        port=port,
        service_name=service_name,
    )


@st.cache_data(ttl=30)
def fetch(sql, params=None):
    with get_connection() as connection:
        cursor = connection.cursor()
        cursor.execute(sql, params or {})
        columns = [column[0].lower() for column in cursor.description]
        rows = cursor.fetchall()
        return pd.DataFrame(rows, columns=columns)


def execute_procedure(call_sql, parameters):
    with get_connection() as connection:
        cursor = connection.cursor()
        cursor.execute(call_sql, parameters)
        connection.commit()


try:
    kpi = fetch("""
        SELECT
          (SELECT COUNT(*) FROM concrete_batches) batch_count,
          (SELECT COUNT(*) FROM concrete_tests
           WHERE test_status = 'RECORDED'
             AND measured_strength_mpa < (SELECT MIN(minimum_28_day_strength_mpa)
                                          FROM concrete_grades)) failed_tests,
          (SELECT COUNT(*) FROM nonconformity_actions
           WHERE action_status IN ('OPEN','IN_PROGRESS')) open_actions,
          (SELECT COUNT(*) FROM pour_records) pour_count
        FROM dual
    """)

    batch_count = int(kpi.iloc[0]["batch_count"])
    failed_tests = int(kpi.iloc[0]["failed_tests"])
    open_actions = int(kpi.iloc[0]["open_actions"])
    pour_count = int(kpi.iloc[0]["pour_count"])

    metric_columns = st.columns(4)
    metric_columns[0].metric("Batches", batch_count)
    metric_columns[1].metric("Recorded failures", failed_tests, help="Tests below the lowest configured grade threshold")
    metric_columns[2].metric("Open actions", open_actions)
    metric_columns[3].metric("Pour records", pour_count)

    trace_tab, compliance_tab, operations_tab = st.tabs(["Traceability", "Supplier compliance", "Operations"])

    with trace_tab:
        search = st.text_input("Search batch or site", key="trace_search")
        trace = fetch("SELECT * FROM vw_batch_traceability ORDER BY batch_id DESC")
        if search:
            search_lower = search.lower()
            trace = trace[trace.astype(str).apply(lambda column: column.str.lower().str.contains(search_lower, na=False)).any(axis=1)]
        st.dataframe(trace, use_container_width=True, hide_index=True)

    with compliance_tab:
        compliance = fetch("SELECT * FROM vw_supplier_compliance ORDER BY pass_rate_pct DESC NULLS LAST")
        st.dataframe(compliance, use_container_width=True, hide_index=True)

        if not compliance.empty:
            chart_data = compliance[["supplier_name", "pass_rate_pct"]].set_index("supplier_name")
            st.bar_chart(chart_data)

    with operations_tab:
        batch_tab, pour_tab, test_tab = st.tabs(["Register batch", "Record pour", "Add strength test"])

        with batch_tab:
            sites = fetch("SELECT site_id, site_name FROM construction_sites ORDER BY site_name")
            suppliers = fetch("SELECT supplier_id, supplier_name FROM suppliers WHERE status='ACTIVE' ORDER BY supplier_name")
            grades = fetch("SELECT grade_id, grade_code FROM concrete_grades ORDER BY grade_code")

            with st.form("register_batch"):
                batch_code = st.text_input("Batch code")
                site_id = st.selectbox("Construction site", sites["site_id"], format_func=lambda value: sites.loc[sites["site_id"] == value, "site_name"].iloc[0])
                supplier_id = st.selectbox("Supplier", suppliers["supplier_id"], format_func=lambda value: suppliers.loc[suppliers["supplier_id"] == value, "supplier_name"].iloc[0])
                grade_id = st.selectbox("Concrete grade", grades["grade_id"], format_func=lambda value: grades.loc[grades["grade_id"] == value, "grade_code"].iloc[0])
                batch_date = st.date_input("Batch date", value=date.today())
                volume = st.number_input("Volume (m3)", min_value=0.01, step=0.5)
                truck = st.text_input("Truck registration")
                submitted = st.form_submit_button("Register batch")

            if submitted:
                try:
                    batch_id = cursor_value = st.session_state.get("new_batch_id", 0)
                    execute_procedure(
                        "BEGIN register_concrete_batch(:code,:site,:supplier,:grade,:batch_date,:volume,:truck,:batch_id); END;",
                        {
                            "code": batch_code,
                            "site": int(site_id),
                            "supplier": int(supplier_id),
                            "grade": int(grade_id),
                            "batch_date": batch_date,
                            "volume": float(volume),
                            "truck": truck,
                            "batch_id": oracledb.OUT(oracledb.DB_TYPE_NUMBER),
                        },
                    )
                    st.success("Batch registered through the protected PL/SQL procedure.")
                    fetch.clear()
                    st.rerun()
                except Exception as error:
                    st.error(str(error))

        with pour_tab:
            batches = fetch("SELECT batch_id, batch_code FROM concrete_batches ORDER BY batch_id DESC")
            with st.form("record_pour"):
                batch_id = st.selectbox("Batch", batches["batch_id"], format_func=lambda value: batches.loc[batches["batch_id"] == value, "batch_code"].iloc[0])
                pour_date = st.date_input("Pour date", value=date.today())
                element = st.text_input("Structural element")
                location = st.text_input("Location reference")
                volume = st.number_input("Volume used (m3)", min_value=0.01, step=0.5)
                supervisor = st.text_input("Supervisor")
                submitted = st.form_submit_button("Record pour")

            if submitted:
                try:
                    execute_procedure(
                        "BEGIN record_concrete_pour(:batch,:pour_date,:element,:location,:volume,:supervisor,:pour_id); END;",
                        {
                            "batch": int(batch_id),
                            "pour_date": pour_date,
                            "element": element,
                            "location": location,
                            "volume": float(volume),
                            "supervisor": supervisor,
                            "pour_id": oracledb.OUT(oracledb.DB_TYPE_NUMBER),
                        },
                    )
                    st.success("Pour recorded through the protected PL/SQL procedure.")
                    fetch.clear()
                    st.rerun()
                except Exception as error:
                    st.error(str(error))

        with test_tab:
            batches = fetch("SELECT batch_id, batch_code FROM concrete_batches ORDER BY batch_id DESC")
            with st.form("add_test"):
                batch_id = st.selectbox("Batch", batches["batch_id"], format_func=lambda value: batches.loc[batches["batch_id"] == value, "batch_code"].iloc[0], key="test_batch")
                test_type = st.text_input("Test type", value="Compressive strength")
                test_date = st.date_input("Test date", value=date.today())
                test_age = st.number_input("Test age (days)", min_value=1, step=1)
                strength = st.number_input("Measured strength (MPa)", min_value=0.0, step=0.1)
                lab_reference = st.text_input("Laboratory reference")
                submitted = st.form_submit_button("Add strength test")

            if submitted:
                try:
                    execute_procedure(
                        "BEGIN add_strength_test(:batch,:test_type,:test_date,:age,:strength,:lab,:test_id); END;",
                        {
                            "batch": int(batch_id),
                            "test_type": test_type,
                            "test_date": test_date,
                            "age": int(test_age),
                            "strength": float(strength),
                            "lab": lab_reference,
                            "test_id": oracledb.OUT(oracledb.DB_TYPE_NUMBER),
                        },
                    )
                    st.success("Strength test recorded through the protected PL/SQL procedure.")
                    fetch.clear()
                    st.rerun()
                except Exception as error:
                    st.error(str(error))

except Exception as error:
    st.error("Oracle connection could not be established.")
    st.code(str(error))
