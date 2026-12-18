# Cluster: 114
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 114
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-642_Writer_Chart_AutomaticLayout.html
Feature: Writer Chart Automatic Layout

  Scenario: Reset chart layout to default using Automatic Layout tool
    Given a new Text Document is created
    And a chart is created in the document
    And the Legend is dragged to the top-left corner
    And the Wall is resized to 1/4 of its original size
    And the Wall is dragged to the bottom-right corner
    When I click the Automatic Layout toolbar
    Then the modified layout of the chart returns to the default setting

