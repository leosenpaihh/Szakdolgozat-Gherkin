# Cluster: 69
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 69
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-630_Chart_Bubble_002.html
Feature: Bubble Chart Creation in Writer

  Background:
    Given a Text Document is created

  Scenario: Creating and editing a Bubble chart
    When I create a chart in the document
    And I double click the chart to enter edit mode
    And I right click the mouse and select chart type
    And I select bubble and click Ok
    Then the bubble chart is created correctly
    When I double click the chart and select Chart Data Table from the context menu
    Then a chart data dialog pops up
    When I click the insert series icon on the Data Table
    Then a data series is inserted
    When I input data in the new inserted data series and click OK
    Then the new data series is added correctly
    When I repeat the step of selecting bubble chart
    When I move focus on one data series and click Delete data series icon
    Then the data series is deleted correctly (X-Values, Y-Values, Bubble Sizes are all deleted)
    When I click Ok
    Then the chart updates correctly
    When I save this file and reopen it
    Then it opens correctly
    When I save this file to doc format and reopen both in AOO and MS Office
    Then it opens correctly

