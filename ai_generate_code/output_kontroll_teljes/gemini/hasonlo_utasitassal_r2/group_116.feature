# Csoport: 116
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-98_Table-Alignment_and_Margin_with_Page.html
# Teszt: AOOTest-97_Table-Shadow.html

Feature: Table properties in AOO Writer

Background:
Given Open AOO

Scenario Outline: Set and verify table properties
Given New a writer document
When I insert a table and set <property_type> as <setting_values>
And I save the document to ODT, close and reopen
Then the table <property_type> should be the same as the original setting
And close AOO

Examples:
| property_type | setting_values |
| alignment and margin | manual, left, right, below, above |
| alignment | automatic, center, left, right, from left |
| shadow | width, color, bottom right, bottom left, top right, top left, none |
