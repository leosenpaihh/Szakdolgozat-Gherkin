# Cluster: 192
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 192
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-307_UI_wording_Dialog_Title_SC_Create-Chart.html
Feature: Chart Dialog Title Verification

  Background: 
    Given the user has opened a file that SC supports

  Scenario: Verify the title of the Chart dialog
    When the user clicks on the main menu and selects "Insert" then "Chart"
    Then the dialog's title should be "Chart Wizard"

