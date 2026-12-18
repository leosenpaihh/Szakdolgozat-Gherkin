# Csoport: 35
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html
# Teszt: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html

Feature: Creating Column Charts from Existing Data

  Background: 
    Given the AOO application is launched

  Scenario: Creating a Column Chart in Writer using existing data from a table
    When a text document is created
    And a table is created
    And the table is selected
    And the menu 'Insert)Object)Chart' is clicked
    Then the 'Chart Wizard' dialog pops up
    When the data in the table is modified
    Then the chart refreshes correctly

  Scenario: Creating a Column Chart in SW using existing data from a table
    When a SW document is created
    And a table is created
    And the table is selected
    And the menu 'Insert)Object)Chart' is clicked
    Then the 'Chart Wizard' dialog pops up
    When the data in the table is modified
    Then the chart refreshes correctly
