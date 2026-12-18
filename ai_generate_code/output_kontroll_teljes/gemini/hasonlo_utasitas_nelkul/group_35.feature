# Csoport: 35
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html
# Teszt: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html

Feature: Create Column Chart from table data

Scenario: Create Column Chart in Writer from existing table data
Given I have launched AOO and created a text document
And I have created a table in the document
When I select the table and click menu Insert then Object then Chart
Then the Chart Wizard dialog should popup
When I modify the data in the table
Then the chart should refresh correctly

Scenario: Create Column Chart in SW from existing table data
Given I have launched AOO and created a SW document
And I have created a table in the document
When I select the table and click menu Insert then Object then Chart
Then the Chart Wizard dialog should popup
When I modify the data in the table
Then the chart should refresh correctly
