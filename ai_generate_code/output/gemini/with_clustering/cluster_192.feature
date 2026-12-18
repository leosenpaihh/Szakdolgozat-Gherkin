# Cluster: 192
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 192
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-307_UI_wording_Dialog_Title_SC_Create-Chart.html
Feature: UI wording of Chart dialog title

  Scenario: Verify the title of the Chart dialog
    Given a new or existing document is open
    When the user clicks on the main menu Insert then selects Chart
    Then the dialog title should be "Chart Wizard"

