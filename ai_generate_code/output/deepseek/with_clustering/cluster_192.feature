# Cluster: 192
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 192
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-307_UI_wording_Dialog_Title_SC_Create-Chart.html
Feature: Chart Wizard Dialog Title Wording

  Scenario: Verify the UI wording of the Chart dialog title
    Given New a SC or open a file that SC support.
    When Open 'Chart' dialog(Click main menu  Insert-)Chart)
    Then Check the UI wording of the dialog's title.
    And The dialog's tilte should be 'Chart Wizard'.

