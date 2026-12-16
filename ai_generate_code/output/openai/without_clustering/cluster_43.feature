# Cluster: 43
# AI: OPENAI
# Tesztesetek száma: 4

# Source: AOOTest-353_1M_Rows_Data-Subtotals_Page_break_between_groups.html
Feature: Create a spreadsheet document

  Background:
    Given input data into a range of cells from row 1048560 to 1048570
    And the first row of the range is column labels

  Scenario: Calculate subtotals with page break between groups
    When I click 'Data' then 'Subtotals'
    Then the 'Subtotals' dialog appears
    When I select the column to add the subtotals in the 'Group By' box
    And I select the check boxes for the columns containing the values to subtotal in the 'Calculate subtotals for' box
    And I select the function to use in the 'Use function' box
    And I click on the 'Option' tab page and select the 'Page break between groups' check box
    When I click the 'OK' button
    Then the subtotal result is displayed in hierarchy according to the group options
    And a blue page break line is inserted after each group of subtotaled data
    But there is no page break between each last subtotaled data of current level and its upper level

# Source: AOOTest-352_1M_Rows_Data-Subtotals.html
Feature: Subtotals Calculation in Spreadsheet

  Background:
    Given input data into a range of cells from row 1048560 to 1048570
    And the first row of the range is column labels

  Scenario: Calculate subtotals for selected data
    When I click on 'Data - Subtotals'
    Then the 'Subtotals' dialog appears
    When I select the column that I want to add the subtotals to in the 'Group By' box
    And I select the check boxes for the columns containing the values that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function that I want to use to calculate the subtotals in the 'Use function' box
    When I click the 'OK' button
    Then the subtotal result is displayed in hierarchy according to the group options

# Source: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
Feature: Create a spreadsheet document with subtotals

  Background:
    Given the user has a spreadsheet document open

  Scenario: Calculate subtotals with page break between groups
    When the user selects the area in the sheet that they want to calculate subtotals for
    And the user clicks 'Data' and then 'Subtotals'
    Then the 'Subtotals' dialog appears
    When the user selects the column that they want to add the subtotals to in the 'Group By' box
    And the user selects the check boxes for the columns containing the values that they want to subtotal in the 'Calculate subtotals for' box
    And the user selects the function that they want to use to calculate the subtotals in the 'Use function' box
    And the user clicks the 'Option' tab page and selects the 'Page break between groups' check box
    When the user clicks the 'OK' button
    Then the subtotal result is displayed in hierarchy according to the group options 
    And a blue page break line is inserted after each group of subtotaled data 
    But there is no page break between each last subtotaled data of current level and its upper level

# Source: AOOTest-376_Support_1024ColumnsData-Subtotals_Page_break_between_groups.html
Feature: Subtotals in Spreadsheet

  Background: 
    Given a spreadsheet document is created

  Scenario: Calculate subtotals with page break between groups
    Given input data into a range of cells between Column 1000 and Column 1024
    When I click on 'Data' and then 'Subtotals'
    Then the 'Subtotals' dialog appears
    When I select the column that I want to add the subtotals to in the 'Group By' box
    And I select the check boxes for the columns containing the values that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function that I want to use to calculate the subtotals in the 'Use function' box
    And I click on the 'Option' tab page and select the 'Page break between groups' check box
    When I click the 'OK' button
    Then the subtotal result is displayed in hierarchy according to the group options
    And a blue page break line is inserted after each group of subtotaled data
    But there is no page break between each last subtotaled data of current level and its upper level

