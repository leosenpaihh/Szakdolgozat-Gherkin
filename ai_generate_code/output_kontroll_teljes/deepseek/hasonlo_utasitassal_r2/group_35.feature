# Csoport: 35
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html
# Teszt: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html

Feature: Create Column Chart from existing table data

  Scenario Outline: Create a column chart from existing table data in <application>
    Given I launch AOO and create a <documentType> document
    And I create a table in the document
    When I select the table and click "Insert -> Object -> Chart" from the menu
    Then the "Chart Wizard" dialog pops up
    When I modify the data in the table
    Then the chart refreshes correctly

    Examples:
      | application | documentType |
      | Writer      | text         |
      | SW          | spreadsheet  |
