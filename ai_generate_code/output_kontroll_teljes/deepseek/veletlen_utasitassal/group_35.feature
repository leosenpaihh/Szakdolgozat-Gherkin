# Csoport: 35
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-725_Chart_ContextMenu_ChartWall.html
# Teszt: AOOTest-747_Adjust_chart_Chart_type_Stock.html

Feature: Chart Context Menu and Chart Type Adjustment

  Scenario: Test context menu functionality when selecting chart wall
    Given a new spreadsheet document is created with data and a chart
    And chart title, grid, and data series are added with all chart elements enabled
    When the chart wall is selected
    Then the chart area is selected correctly
    When the mouse is right-clicked
    Then the context menu is displayed
    When Format Wall is selected
    Then the Chart Wall dialog is displayed
    When settings are made in the Chart Wall dialog and OK is clicked
    Then the settings are applied to the chart wall correctly
    When the chart wall is selected and the mouse is right-clicked again
    And Position and Size is selected
    Then the Position and Size dialog is displayed
    When changes are made and OK is clicked
    Then the settings are applied correctly
    When the chart wall is selected and the mouse is right-clicked again
    And Create/Delete Axes is selected
    Then the insert title dialog is displayed
    When checkboxes are toggled in the Axes dialog and OK is clicked
    Then the settings are applied
    When the chart wall is selected and the mouse is right-clicked again
    And Chart Type is selected
    Then the Chart Type dialog is displayed correctly
    When the chart type is changed and OK is clicked
    Then the chart type is changed correctly

  Scenario: Adjust chart type to Stock
    Given a spreadsheet document is created with data containing Item, Units, Counts, and Total columns
    And a range is selected and a chart is created using the Create Chart wizard
    And the chart is created on the selected range
    And the chart is double-clicked to enter chart edit mode
    When Layout then Chart Type is clicked
    Then the Chart Type dialog pops up
    When Stock is checked in the left panel
    Then the Stock type is displayed in the right panel
    When one stock type is selected from the type list
    Then the chart changes to the selected stock type
    When OK is clicked
    Then the chart type is applied
    When the document is saved, closed, and re-opened
    Then the chart setting is not lost
