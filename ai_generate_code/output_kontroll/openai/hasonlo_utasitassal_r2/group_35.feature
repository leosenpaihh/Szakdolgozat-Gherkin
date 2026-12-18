# Csoport: 35
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html
# Teszt: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html

Feature: Create Column Chart using existing data in table

  Background: 
    Given the user has launched AOO and created a document

  Scenario Outline: Create Column Chart in document
    When the user creates a table
    And selects the table and clicks menu 'Insert-)Object-)Chart'
    Then the 'Chart Wizard' dialog should popup
    When the user modifies the data in the table
    Then the chart should refresh correctly

  Examples:
    | Document Type |
    | Writer        |
    | SW            |
