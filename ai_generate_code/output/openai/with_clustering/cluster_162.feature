# Cluster: 162
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 162
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-270_Look_and_Feel_Cell_Border_style_for_SC.html
Feature: Look and Feel Cell Border Style for SC

  Background: 
    Given a new SC is created successfully

  Scenario: Verify cell border style selection
    When I select one or more cells and open the "Format Cells" dialog
    And I switch to the "Borders" tab page
    And I find "Borders-)Shadow style" and select a style
    Then the shadow style selected control is activated
    And it should look like the expected design
    When I find the unactivated shadow styles
    Then it should match the reference image for step 3

