# Cluster: 148
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 148
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-263_Verify_Delete_Contents_in_main_menu_and_in_context_menu.html
Feature: Verify Delete Contents in main menu and context menu

  Background:
    Given Launch application and create a SC document

  Scenario: Delete Contents functionality
    When I input a string into a cell and set format for it
    And I input date or time into a cell
    And I input a formula into a cell
    And I input a string into a cell then create a note for it
    And I create a chart in the document
    And I select two or more elements and click Edit > Delete Contents in the main menu
    Then the Delete Contents dialog should pop up
    When I select data and click Delete Contents
    Then the Delete Contents dialog should pop up
    When I click OK
    Then the contents and formats should be removed completely
    When I undo and repeat the previous step
    Then only contents should be removed

