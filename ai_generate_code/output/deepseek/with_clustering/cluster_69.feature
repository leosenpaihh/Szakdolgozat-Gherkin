# Cluster: 69
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 69
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-630_Chart_Bubble_002.html
Feature: Test chart type Bubble can create correctly in writer

  Scenario: AOOTest-630_Chart_Bubble_002
    Given Create a Text Document and create a chart in it
    When Double click chart enter into edit mode, right click mouse select chart type
    And Select bubble and click Ok
    Then Bubble chart create correctly
    When Double click chart, from context menu select Chart Data Table
    Then Pop up chart data dialog
    When Click insert series icon on Data Table
    Then A data series is inserted
    When Input data in the new insert data series and click OK
    Then New data series is added correctly
    When Repeat step 4
    And Move focus on one data series and click Delete data series icon
    Then Data series delete correctly (X-Values, Y-Values, Bubble Sizes are all delete)
    When Click Ok
    Then Chart update correctly
    When Save this file and reopen
    Then Open correctly
    When Save this file to doc format and reopen both in AOO and MS Office
    Then Open correctly.

