# Cluster: 131
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 131
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-368_Data-Subtotals_Options_Include_format.html
Feature: Data Subtotals Options Include Format

  Background: 
    Given I have installed Apache OpenOffice
    And I have opened the sample spreadsheet "AOO_Calc_Subtotal_Formatted_YuZhen.ods"

  Scenario: Calculate subtotals without including formats
    When I select the cell range in column C
    Then column C should be highlighted
    When I click 'Data -> Subtotals'
    Then the 'Subtotals' dialog appears
    When I select "Data" in the 'Group by' combo box
    Then "Data" should be highlighted
    When I select "Data" in the 'Calculate subtotals for' box
    Then I should be able to select "Data"
    When I select "Count" in the 'Use function' box
    Then I should be able to highlight "Count"
    When I ensure the 'Include format' checkbox is unchecked in the 'Options' tab
    When I click the 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And the data will be sorted according to the 'Group by' option specified
    And the cell format can't be moved with its original value
    And the new value moved into the cell inherits the format
    When I press Ctrl_Z to undo the subtotal
    Then the worksheet is returned to its original state

  Scenario: Calculate subtotals including formats
    When I repeat the steps from the previous scenario
    And I check the 'Include format' checkbox in the 'Options' tab
    When I click the 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And the data will be sorted according to the 'Group by' option specified
    And the cell format will be moved with its original value

