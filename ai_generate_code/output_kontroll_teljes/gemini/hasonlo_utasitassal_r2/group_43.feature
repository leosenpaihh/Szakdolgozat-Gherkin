# Csoport: 43
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-353_1M_Rows_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-352_1M_Rows_Data-Subtotals.html
# Teszt: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-376_Support_1024ColumnsData-Subtotals_Page_break_between_groups.html

Feature: Spreadsheet Subtotal Functionality

  Background:
    Given a new spreadsheet document is created

  Scenario Outline: Calculate subtotals with or without page breaks
    Given input data is populated into "<data_range>"
    And the data range is selected
    When the user navigates to "Data -> Subtotals"
    Then the "Subtotals" dialog appears
    When the user selects "<group_by>" in the "Group By" box
    And the user selects columns in "Calculate subtotals for"
    And the user selects "<function>" in the "Use function" box
    And "<page_break_option>" is toggled on the "Option" tab
    And the user clicks "OK"
    Then the subtotal result is displayed in hierarchy
    And if "<page_break_option>" is selected a blue page break line is inserted after each group

    Examples:
      | data_range                  | group_by | function | page_break_option |
      | rows 1048560 to 1048570     | Column   | Sum      | Page break between groups |
      | rows 1048560 to 1048570     | Column   | Sum      | None                      |
      | default selection area      | Column   | Sum      | Page break between groups |
      | Columns 1000 to 1024       | Column   | Sum      | Page break between groups |
