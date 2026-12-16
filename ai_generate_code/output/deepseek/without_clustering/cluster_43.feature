# Cluster: 43
# AI: DEEPSEEK
# Tesztesetek száma: 4

# Source: AOOTest-353_1M_Rows_Data-Subtotals_Page_break_between_groups.html
Feature: Subtotals with page break between groups on large dataset

Scenario: Apply subtotals with page break between groups on data near the end of the sheet
  Given a spreadsheet document is created
  When input data into a range of cells from row 1048560 to 1048570 where the first row of the range contains column labels
  And select the area in the sheet that you want to calculate subtotals for
  And click Data and then Subtotals
  Then the Subtotals dialog appears
  When in the Group By box select the column that you want to add the subtotals to
  And in the Calculate subtotals for box select the check boxes for the columns containing the values that you want to subtotal
  And in the Use function box select the function that you want to use to calculate the subtotals
  And click the Option tab page and select the Page break between groups check box
  And click the OK button
  Then the subtotal result is displayed in hierarchy according to the group options
  And a blue page break line is inserted after each group of subtotaled data
  But there is no page break between each last subtotaled data of current level and its upper level

# Source: AOOTest-352_1M_Rows_Data-Subtotals.html
Feature: Subtotals calculation on large dataset

Scenario: Calculate subtotals for range near last row of sheet
  Given Input data into a range of cells from row 1048560 to 1048570
  And The first row of the range is column labels
  And Select the area in the sheet that you want to calculate subtotals for
  When Click 'Data -) Subtotals'
  Then The 'Subtotals' dialog appears
  When In the 'Group By' box, select the column that you want to add the subtotals to
  And In the 'Calculate subtotals for' box, select the check boxes for the columns containing the values that you want to subtotal
  And In the 'Use function' box, select the function that you want to use to calculate the subtotals
  And Click 'OK' button
  Then The subtotal result is displayed in hierarchy according to the group options

# Source: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
Feature: Data Subtotals with Page Break Between Groups

Scenario: Insert page breaks between subtotal groups
Given a spreadsheet document is created
When I select the area in the sheet that I want to calculate subtotals for
And I click 'Data-> Subtotals'
Then the 'Subtotals' dialog appears
When I select the column that I want to add the subtotals to in the 'Group By' box
And I select the check boxes for the columns containing the values that I want to subtotal in the 'Calculate subtotals for' box
And I select the function that I want to use to calculate the subtotals in the 'Use function' box
And I click the 'Option' tab page and select the 'Page break between groups' check box
And I click 'OK' button
Then the subtotal result is displayed in hierarchy according to the group options and a blue page break line is inserted after each group of subtotaled data
And there is no page break between each last subtotaled data of current level and its upper level

# Source: AOOTest-376_Support_1024ColumnsData-Subtotals_Page_break_between_groups.html
Feature: Subtotals with page break between groups for data up to 1024 columns

  Scenario: Create subtotals with page break between groups using columns 1000 to 1024
    Given a spreadsheet document is created
    When input data into a range of cells between Column 1000 and Column 1024 (Column ALM and Column AMJ) with the first row containing column labels
    And select the area in the sheet that you want to calculate subtotals for
    And click 'Data - Subtotals'
    Then the 'Subtotals' dialog appears
    When in the 'Group By' box, select the column that you want to add the subtotals to
    And in the 'Calculate subtotals for' box, select the check boxes for the columns containing the values that you want to subtotal
    And in the 'Use function' box, select the function that you want to use to calculate the subtotals
    And click the 'Option' tab page and select the 'Page break between groups' check box
    And click the 'OK' button
    Then the subtotal result is displayed in hierarchy according to the group options
    And a blue page break line is inserted after each group of subtotaled data
    But there is no page break between each last subtotaled data of current level and its upper level

