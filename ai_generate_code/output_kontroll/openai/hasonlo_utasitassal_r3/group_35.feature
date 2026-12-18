# Csoport: 35
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html
# Teszt: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html

Feature: Create Column Chart using existing data in table

  Background:
    Given the application is launched

  Scenario Outline: Creating a Column Chart in the document
    When I create a <document_type> document
    And I create a table
    And I select the table and click menu 'Insert-Object-Chart'
    Then the 'Chart Wizard' dialog should popup
    When I modify the data in the table
    Then the chart should refresh correctly

  Examples:
    | document_type |
    | text          |
    | SW            |
