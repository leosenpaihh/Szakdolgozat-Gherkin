# Csoport: 43
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-353_1M_Rows_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-352_1M_Rows_Data-Subtotals.html
# Teszt: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-376_Support_1024ColumnsData-Subtotals_Page_break_between_groups.html

Feature: Spreadsheet Subtotals Functionality

  Background:
    Given a new spreadsheet document is created

  Scenario Outline: Calculate subtotals with or without page breaks
    Given input data into range "<range>"
    And select the data area
    When I click "Data" then "Subtotals"
    Then the "Subtotals" dialog appears
    When I select the "Group By" column
    And I check the columns to calculate subtotals for
    And I select the function in the "Use function" box
    And I click the "Option" tab
    And I set "Page break between groups" to <page_break>
    And I click "OK"
    Then the subtotal result is displayed in hierarchy
    And if page break is enabled a blue page break line is inserted after each group

    Examples:
      | range                         | page_break |
      | rows 1048560 to 1048570       | true       |
      | rows 1048560 to 1048570       | false      |
      | default range                 | true       |
      | columns 1000 to 1024          | true       |
