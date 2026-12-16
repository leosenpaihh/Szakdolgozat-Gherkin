# Cluster: 43
# AI: OPENAI
# Tesztesetek száma: 4

Feature: Data Subtotals Functionality

  Background:
    Given I have created a spreadsheet document

  Scenario Outline: Calculate subtotals with page break options
    Given I input data into a range of cells <rowRange>
    And I select the area in the sheet that I want to calculate subtotals for
    When I click 'Data -) Subtotals'
    Then the 'Subtotals' dialog appears
    And I select the column that I want to add the subtotals to in the 'Group By' box
    And I select the check boxes for the columns containing the values that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function that I want to use to calculate the subtotals in the 'Use function' box
    And I click 'Option' tab page, and select 'Page break between groups' check box
    When I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the group options and a blue page break line is inserted after each group of subtotaled data (However there is no page break between each last subtotaled data of current level and its upper level)

  Examples:
    | rowRange                               |
    | row 1048560 to 1048570                |
    | area in the sheet                      |
    | between Column 1000 and Column 1024    |