# Csoport: 35
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html
# Teszt: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html

Feature: Create and update charts from table data in documents

  Scenario Outline: Create and update a column chart from a table in a document
    Given I launch AOO and create a <document_type> document
    And I create a table in the document
    When I select the table and click menu "Insert-Object-Chart"
    Then the "Chart Wizard" dialog should appear
    When I modify the data in the table
    Then the chart should refresh correctly

    Examples:
      | document_type |
      | text          |
      | SW            |
