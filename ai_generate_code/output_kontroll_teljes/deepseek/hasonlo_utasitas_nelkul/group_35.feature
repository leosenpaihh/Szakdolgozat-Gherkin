# Csoport: 35
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html
# Teszt: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html

Feature: Create Column Chart from existing table data

Scenario: Create Column Chart from existing table data in Writer
Given Launch AOO and create a text document
And Create table, e.g.
When Select the table, click menu 'Insert-)Object-)Chart'
Then 'Chart Wizard' dilaog popup
When Modify the data in table
Then Chart refresh correctly

Scenario: Create Column Chart from existing table data in SW
Given Launch AOO and create a SW document
And Create table, e.g.
When Select the table, click menu 'Insert-)Object-)Chart'
Then 'Chart Wizard' dilaog popup
When Modify the data in table
Then Chart refresh correctly
