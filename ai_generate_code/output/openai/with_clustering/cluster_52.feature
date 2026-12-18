# Cluster: 52
# AI: OPENAI
# Tesztesetek száma: 3

Feature: Cell Properties Modification

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Verify cell properties can be applied/modified properly for <category>
    When I input <inputValue> into one cell and select the cell
    And I enter the 'Format Cells' dialog and activate the Numbers tab
    Then the category should be <defaultCategory>
    When I change the category to <category>
    Then the default <category> format should be selected and the preview should update
    And I click OK button
    Then the default <category> format should be applied properly
    When I repeat the steps several times selecting other options in Format list
    Then specific <category> format should be applied properly
    When I input <inputValue> into another cell and repeat the steps
    Then specific <category> format should be applied properly
    When I select the two cells mentioned
    And I enter the 'Format Cells' dialog and activate the Numbers tab
    Then the category should be General
    When I change the category to <category> and specify a format and click OK button
    Then specific <category> format should be applied to selected cells
    When I undo several times and then redo several times
    Then undo and redo should perform properly
    And I save and close the file
    And I open the file
    Then the file should be saved properly

  Examples:
    | category | defaultCategory | inputValue  |
    | Date     | General         | a number    |
    | Language | General         | a decimal    |
    | Percent  | General         | a decimal    |