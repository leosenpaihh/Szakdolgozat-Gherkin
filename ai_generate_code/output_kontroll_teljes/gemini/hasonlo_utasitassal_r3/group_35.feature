# Csoport: 35
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html
# Teszt: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html

Feature: Create and update charts from tables in Apache OpenOffice

  Scenario Outline: Create and update a column chart using table data
    Given I have launched Apache OpenOffice and created a <document_type> document
    And I have created a table in the document
    When I select the table
    And I navigate to Insert then Object then Chart
    Then the Chart Wizard dialog should appear
    When I modify the data in the table
    Then the chart should refresh correctly

    Examples:
      | document_type |
      | text          |
      | SW            |
