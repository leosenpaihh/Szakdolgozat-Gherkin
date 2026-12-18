# Csoport: 88
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-643_Writer_Chart_Legend_PositionAndSize_AutoFit.html
# Teszt: AOOTest-748_Adjust_chart_Chart_type_XYScatter.html

Feature: Chart Legend Position and Size AutoFit

  Background:
    Given a new document is created
    And a chart of any type is created in the new document
    And the legend inside the chart is selected

  Scenario: Adjust legend position and size
    When I right click on the legend
    Then the item 'Position and Size...' should appear in the pop-up context menu
    When I choose the item 'Position and Size...'
    Then the 'Position and Size' dialog should be created correctly
    When I change the selected point in 'Base Point' to the bottom-left one
    When I change the value inside spin box 'Position Y' to '0' and leave focus
    Then the value inside spin box 'Position Y' should change to 0.62
    When I change the value inside spin box 'Position X' to '0' and leave focus
    Then the value inside spin box 'Position X' should change to 0.81
    When I change the selected point in 'Base Point' to the middle-center one
    Then the value inside spin box 'Position Y' should change to 0.31
    When I change the value inside spin box 'Position Y' to '100' and leave focus
    Then the value inside spin box 'Position Y' should change to 3.23
    When I change the value inside spin box 'Position X' to '100' and leave focus
    Then the value inside spin box 'Position X' should change to 5.90
    When I press the 'Cancel' push button
    Then the dialog should close correctly

Feature: Adjust Chart Type to XY Scatter

  Background:
    Given an application is launched
    And a spreadsheet document is created with data

  Scenario: Change chart type to XY Scatter
    When I select a range from the data and click Insert -> Chart
    And I click the Finish button
    Then a chart should be created on the selected range
    When I double-click the chart to enter chart edit mode
    When I click Layout -> Chart Type
    Then the Chart Type dialog should pop up
    When I check 'XY(Scatter)' in the left panel
    Then the XY(Scatter) type should be displayed in the right panel
    When I select one type in the type list
    Then the chart changes to the selected XY(Scatter) type
    When I check the option 'Smooth lines' and click button Properties
    Then the Smooth Lines dialog should pop up
    When I check 'Cubic spline' or 'B-Spline' and adjust Resolution and Data points order and click OK
    Then the smooth lines properties should be saved
    When I check or uncheck the option 'Sort by X values'
    Then the chart should change to the setting
    When I click OK
    Then I should save and close the document
    And when I re-open the document
    Then the chart setting should not be lost
