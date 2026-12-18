# Cluster: 114
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 114
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-642_Writer_Chart_AutomaticLayout.html
Feature: Writer Chart Automatic Layout

Scenario: Reset modified chart layout using Automatic Layout toolbar
  Given a new Text Document is created
  And a chart with any type is created in the new created document
  When the Legend is dragged onto the top-left corner
  And the Wall is resized into 1/4 size of its original size
  And the Wall is dragged onto the bottom-right corner
  And the Automatic Layout toolbar is clicked
  Then the modified layout of chart returns to the default setting

