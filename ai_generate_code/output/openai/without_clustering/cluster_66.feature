# Cluster: 66
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-700_Nested_Table_-_Column_Width.html
Feature: Nested Table Column Width

  Background: 
    Given I have a text document

  Scenario: Modify column width of nested table
    When I create a table and insert another table in a cell
    And I input some data in the inner table
    And I select the menu Table -> AutoFit -> Column Width
    Then the Column width dialog pops up
    When I modify the width and click OK
    Then the column width should be set correctly
    And I should see the importance of the manual adjustment

# Source: AOOTest-683_20121024_AutoFit_-_Column.html
Feature: AutoFit Column Width Adjustment

  Background:
    Given I have a text document open
    And I have created a table with an inner table

  Scenario: Adjusting column width using AutoFit
    When I move the cursor to the inner table
    And I select the menu Table -> AutoFit -> Optimal Column Width
    Then the column width is adjusted to match the contents of the cell

  Scenario: Undo/Redo functionality
    When I perform the AutoFit action
    And I undo the action
    Then the previous state is restored
    And I redo the action
    Then the AutoFit action is successful

  Scenario: Manual column width adjustment
    Given I want to adjust the column width manually
    Then I note that it is important to adjust column width per content

