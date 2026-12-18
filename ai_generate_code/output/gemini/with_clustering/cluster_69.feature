# Cluster: 69
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 69
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-630_Chart_Bubble_002.html
Feature: Chart Bubble creation and manipulation in writer

  Scenario: Test chart type Bubble can create correctly in writer
    Given a new text document
    When I create a chart in the document
    And I enter edit mode and select chart type Bubble
    Then the bubble chart is created correctly
    When I open the Chart Data Table
    Then the chart data dialog appears
    When I click the insert series icon
    Then a new data series is inserted
    When I input data into the new series and click OK
    Then the new data series is added correctly
    When I select a data series and click the delete data series icon
    Then the data series including X-Values, Y-Values, and Bubble Sizes is deleted
    When I click OK
    Then the chart updates correctly
    When I save and reopen the file
    Then the file opens correctly
    When I save the file as doc format and reopen in AOO and MS Office
    Then the file opens correctly

