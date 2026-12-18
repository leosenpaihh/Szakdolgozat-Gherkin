# Csoport: 35
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html
# Teszt: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html

Feature: Create Column Chart from Existing Table Data

  Background:
    Given the application is launched

  Scenario: Create Column Chart in Writer using existing data
    Given a text document is created
    And a table is created
    When the table is selected and the menu 'Insert -> Object -> Chart' is clicked
    Then the 'Chart Wizard' dialog popup appears
    When the data in the table is modified
    Then the chart refreshes correctly

  Scenario: Create Column Chart in SW using existing data
    Given a SW document is created
    And a table is created
    When the table is selected and the menu 'Insert -> Object -> Chart' is clicked
    Then the 'Chart Wizard' dialog popup appears
    When the data in the table is modified
    Then the chart refreshes correctly
