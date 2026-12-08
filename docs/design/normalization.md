# Normalization and Logical Design

## Raw structure
The starter data contains eight related CSV entities. Repeated business concepts are separated rather than stored in one wide file.

## UNF
The raw batch concept initially combined batch, site, supplier, grade, pours, tests, inspections and actions. Repeating pours, tests, inspections and actions are not represented as scalar batch columns.

## 1NF
Each entity row contains one value per column:
- Each batch has one site, supplier and grade.
- Each pour belongs to one batch.
- Each test belongs to one batch.
- Each inspection belongs to one batch.
- Each corrective action belongs to one batch.

## 2NF
Site details, supplier details and grade details were moved to parent tables. Batch, pour, test, inspection and action identifiers are surrogate keys. Details that depend only on a parent key are not repeated in child tables.

## 3NF
No non-key attribute depends on another non-key attribute in the final model:
- District, name and type stay in their owning entity tables.
- Supplier status stays in SUPPLIERS.
- Minimum strength stays in CONCRETE_GRADES.
- Batch status stays in CONCRETE_BATCHES.
- Closed date depends on the corrective action, not on the batch.

## Final entities
CONSTRUCTION_SITES, SUPPLIERS, CONCRETE_GRADES, CONCRETE_BATCHES, POUR_RECORDS, CONCRETE_TESTS, QUALITY_INSPECTIONS, NONCONFORMITY_ACTIONS, HOLIDAYS and AUDIT_LOG.
