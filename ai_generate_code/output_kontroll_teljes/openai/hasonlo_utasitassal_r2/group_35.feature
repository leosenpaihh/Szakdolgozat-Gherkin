# Csoport: 35
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html
# Teszt: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html

Feature: Creating Charts from Existing Data

  Background:
    Given the user has launched AOO

  Scenario Outline: Create a Column Chart from Existing Data in a Document
    When the user creates a <document_type> document
    And the user creates a table
    And the user selects the table and clicks menu 'Insert-)Object-)Chart'
    Then the 'Chart Wizard' dialog popup appears
    When the user modifies the data in the table
    Then the chart refreshes correctly

  Examples:
    | document_type |
    | text         |
    | SW           |
