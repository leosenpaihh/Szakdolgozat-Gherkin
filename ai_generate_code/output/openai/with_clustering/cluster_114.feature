# Cluster: 114
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 114
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-642_Writer_Chart_AutomaticLayout.html
Feature: Automatic Layout of Chart

  Background: 
    Given a new Text Document is created 

  Scenario: Modifying the layout of a chart
    When a chart of any type is created in the new document
    And the Legend is dragged to the top-left corner
    And the Wall is resized to 1/4 of its original size
    And the Wall is dragged to the bottom-right corner
    And the Automatic Layout toolbar is clicked
    Then the modified layout of the chart returns to the default setting
    And the importance is marked as Manual

