# Cluster: 148
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 148
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-263_Verify_Delete_Contents_in_main_menu_and_in_context_menu.html
Feature: Verify Delete Contents in main menu and context menu

  Scenario: Verify Delete Contents dialog appears and deletes contents and formats correctly
    Given Launch application and create a sc document
    Then SC document is created successfully
    When Input string into a cell and set format for it, for example, Font type or Font size or Color or Effect
    And Input date or time into a cell
    And Input a formula into a cell
    And Input a string into a cell then create a note for it
    And Create a chart in document
    And Select two or more of them then click Edit-Delete Contents in main menu
    Then Delete Contents dialog should pops up
    When For example, select data in step2 and data in step3, click Delete Contents
    Then Delete Contents dialog should pops up
    When Click OK
    Then Contents and formats should be removed completely
    When Undo then repeat step8
    Then Only contents are removed

