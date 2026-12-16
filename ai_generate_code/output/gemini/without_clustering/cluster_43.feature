# Cluster: 43
# AI: GEMINI
# Tesztesetek száma: 4

# Source: AOOTest-353_1M_Rows_Data-Subtotals_Page_break_between_groups.html
Feature: Spreadsheet Subtotals with Page Breaks

  Scenario: Create a spreadsheet document with subtotals and page breaks
    Given a new spreadsheet document is open
    And input data into the range from row 1048560 to 1048570
    And the first row of the range contains column labels
    When the user selects the area in the sheet to calculate subtotals for
    And the user selects Data then Subtotals
    Then the Subtotals dialog appears
    When the user selects the column in the Group By box
    And the user selects the check boxes in the Calculate subtotals for box
    And the user selects the function in the Use function box
    And the user clicks the Option tab
    And the user selects the Page break between groups check box
    And the user clicks the OK button
    Then the subtotal result is displayed in hierarchy according to the group options
    And a blue page break line is inserted after each group of subtotaled data

# Source: AOOTest-352_1M_Rows_Data-Subtotals.html
Feature: Subtotal calculation with large datasets

Scenario: Calculate subtotals for a range near the row limit
Given input data exists in the range from row 1048560 to 1048570
And the first row of the range contains column labels
When I select the area in the sheet for subtotal calculation
And I click Data - Subtotals
Then the Subtotals dialog appears
When I select the column to group by in the Group By box
And I select the check boxes for the columns to subtotal in the Calculate subtotals for box
And I select the function in the Use function box
And I click the OK button
Then the subtotal result is displayed in hierarchy according to the group options

# Source: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
Feature: Data Subtotals Page break between groups

  Scenario: Create subtotal with page break between groups
    Given a spreadsheet document
    And the user selects the area in the sheet to calculate subtotals for
    When the user clicks Data then Subtotals
    Then the Subtotals dialog appears
    And the user selects the column in the Group By box
    And the user selects the check boxes for the columns to subtotal in Calculate subtotals for box
    And the user selects the function in the Use function box
    And the user navigates to the Option tab
    And the user selects Page break between groups check box
    And the user clicks the OK button
    Then the subtotal result is displayed in hierarchy according to group options
    And a blue page break line is inserted after each group of subtotaled data

# Source: AOOTest-376_Support_1024ColumnsData-Subtotals_Page_break_between_groups.html
Feature: Support 1024 Columns Data Subtotals with Page Break

  Scenario: Create spreadsheet with subtotals and page breaks
    Given a new spreadsheet document
    And input data into the range between Column 1000 and Column 1024 including column labels
    And select the area in the sheet to calculate subtotals for
    When I click Data then Subtotals
    Then the Subtotals dialog appears
    When I select the column to group by in the Group By box
    And I select the check boxes for the columns containing the values to subtotal
    And I select the function in the Use function box
    And I click the Option tab
    And I select the Page break between groups check box
    And I click the OK button
    Then the subtotal result is displayed in hierarchy
    And a blue page break line is inserted after each group of subtotaled data

