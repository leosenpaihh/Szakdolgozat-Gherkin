# Cluster: 162
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 162
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-270_Look_and_Feel_Cell_Border_style_for_SC.html
Feature: Cell Border style for SC

  Scenario: AOOTest-270 Look and Feel Cell Border style for SC
    Given New a SC.
    Then Create successfully.
    When Select one or more cells then open 'Format Cells' dialog.
    And Switch to the 'Borders' tab page.
    When Find 'Borders-)Shadow style' and select one style.
    Then Shadow style selected control is activated and it should like:
    When Find the unactivated shadow styles.
    Then It should like the pic in the step3.
    And Manual
    And Importance:

