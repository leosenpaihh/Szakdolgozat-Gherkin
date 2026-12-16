# Cluster: 12
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-727_Chart_ContextMenu_DataPoint.html
Feature: Test context menu functionality for chart data points

  Background: 
    Given a new document is created
    And some data is inputted to create a chart
    And chart elements such as title, grid, and data series are enabled

  Scenario: Context menu works correctly when selecting a chart data point
    Given a chart data point is selected
    Then the chart point is selected correctly
    When the user right clicks on the chart data point
    Then a context menu is displayed
    And if the chart is not a 3D type, a 3D view will not display
    When the user selects "Format Data Point"
    Then the Data Point dialog is displayed
    When some settings are made on the Data Point dialog and the user clicks OK
    Then the settings are applied to the selected column correctly
    When the user repeats selecting the chart data point and right clicking
    Then the context menu is displayed again
    When the user selects "Create Single Data Label"
    Then a Data Label is created for the selected data point
    When the user selects the data point again and right clicks
    Then the context menu is displayed
    When the user selects "Format Single Data Label"
    Then the dialog for formatting the single data label is displayed
    When changes are made and the user clicks OK
    Then the settings are applied correctly
    When the user repeats selecting "Format Single Data Label"
    When the user selects "Delete Single Data Label"
    Then the Data Label is deleted correctly
    When the user repeats selecting "Delete Single Data Label"
    When the user selects "Reset Data Point"
    Then the data point is reset correctly

# Source: AOOTest-728_Chart_ContextMenu_DataSeries.html
Feature: Test context menu functionality for Data Series in chart

  Background:
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enable)

  Scenario: Verify context menu for selected Data Series
    Given Select data series
    Then Chart area is select correctly
    When Right click mouse
    Then Pop up context menu is displayed
    And If chart is not 3D type, 3D view will not display
    When Select Format Data Series
    Then Data Series dialog is pop up
    When Make some setting on this dialog and click ok
    Then Setting applied to select Data Series correctly

  Scenario: Verify legend interaction for Data Series
    Given Select one data series in Legend area
    When Right click mouse
    Then Pop up context menu is displayed
    When Select Format Data Series
    Then Pop up Data Series dialog is displayed
    When Make some setting on this dialog
    Then Setting applied correctly

  Scenario: Create Data Labels for Data Series
    When Repeat step 3 and Step 4
    And Select Create Data Labels
    Then Data label is created for the selected data series

  Scenario: Verify deletion of Data Labels
    Given Select the data series which selected in step 11 again and right click mouse
    Then Pop up menu is displayed
    And There is Delete Data labels is added

  Scenario: Validate importance
    Given Manual
    Then Importance is noted

