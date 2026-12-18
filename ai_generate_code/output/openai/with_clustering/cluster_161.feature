# Cluster: 161
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 161
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-634_Chart_NetFilled_003.html
Feature: Test chart type Filled can create correctly in Text Document

  Background:
    Given a Text Document is created

  Scenario: Verify Filled chart type functionality
    When I double click the chart to enter edit mode
    And I select chart type from the context menu
    And I select Net - Filled from the chart type dialog and click Ok
    Then the chart should display correctly

    When I repeat the previous step and select Net - Filled with Stack Series checked
    Then the chart should display correctly

    When I repeat the previous step and check on Percent
    Then the chart should display correctly

    When I save the file to odt format and reopen it in AOO
    Then the chart should display correctly

    When I open the doc format file in MS Office
    Then the chart should display correctly

