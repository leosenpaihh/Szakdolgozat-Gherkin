# Cluster: 141
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 141
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-301_Chart_Wizard_SC.html
Feature: Chart Wizard

  Scenario: Create a chart using the Chart Wizard
    Given the application is launched and a SC document is created
    And some data is input in several columns and rows
    When the data is selected
    And the Chart Wizard is opened via menu or toolbar
    And a chart type and chart are selected
    And the Next button is clicked
    Then the Data Range tab is displayed
    When the Next button is clicked on the Data range tab
    Then the Data series tab is displayed
    When the Add button is clicked on the Data series tab
    Then a data series is added
    When the shrink button for Range for Name is clicked and a data source is selected
    Then the data source is selected correctly
    When an existing data series is selected and the Remove button is clicked
    Then the data series is removed
    When the Up arrow is clicked on the Data series tab
    Then the selected data series moves up
    When the Down arrow is clicked on the Data series tab
    Then the selected data series moves down
    When the Next button is clicked on the Data series tab
    Then the Chart Elements tab is displayed
    When content is input into the edit text
    And a radio box for Legend display position is selected
    And the Finish button is clicked
    Then the chart is created according to the specified settings

