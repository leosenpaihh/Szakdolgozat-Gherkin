# Cluster: 162
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 162
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-270_Look_and_Feel_Cell_Border_style_for_SC.html
Feature: AOOTest-270 Look and Feel Cell Border style for SC

  Scenario: Verify Shadow style in Format Cells dialog
    Given a new Spreadsheet document
    When I create a new cell content
    And I select one or more cells
    And I open the Format Cells dialog
    And I switch to the Borders tab page
    Then the Borders Shadow style control should be available
    When I select one shadow style
    Then the shadow style control should be activated
    And the selected style should look as expected
    And the unactivated shadow styles should look as expected

