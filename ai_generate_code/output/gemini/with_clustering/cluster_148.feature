# Cluster: 148
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 148
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-263_Verify_Delete_Contents_in_main_menu_and_in_context_menu.html
Feature: Verify Delete Contents in main menu and context menu

  Scenario: Verify Delete Contents functionality in main menu and context menu
    Given the application is launched and a SC document is created
    And a string is input into a cell with a specific format
    And a date or time is input into a cell
    And a formula is input into a cell
    And a note is created for a string in a cell
    And a chart is created in the document
    When I select two or more elements
    And I click Edit then Delete Contents in the main menu
    Then the Delete Contents dialog should pop up
    When I click OK
    Then the contents and formats should be removed completely
    And I undo the action
    And I select two or more elements
    And I click Edit then Delete Contents in the main menu
    And I perform the deletion
    Then only the contents should be removed

