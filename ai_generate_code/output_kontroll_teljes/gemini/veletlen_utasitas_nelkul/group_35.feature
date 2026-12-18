# Csoport: 35
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-725_Chart_ContextMenu_ChartWall.html
# Teszt: AOOTest-747_Adjust_chart_Chart_type_Stock.html

Feature: Chart Context Menu and Stock Chart Type Adjustments

  Scenario: Test context menu can work well when select chart wall
    Given a new document is created with input data and a chart
    And all chart elements like title, grid, and data series are enabled
    When I select the chart wall
    Then the chart area should be selected correctly
    When I right click the mouse
    Then a context menu should pop up
    When I select Format Wall
    Then the Chart Wall dialog should pop up
    And I apply settings on the Chart Wall dialog
    Then the setting should be applied to the chart wall correctly
    When I select the chart wall
    And I right click the mouse
    And I select Position and Size
    Then the Position and Size dialog should pop up
    And I make changes and click OK
    Then the setting should be applied correctly
    When I select the chart wall
    And I right click the mouse
    And I select Create/Delete Axes
    Then the insert title dialog should pop up
    And I toggle checkboxes on the Axes dialog and click OK
    Then the setting should be applied
    When I select the chart wall
    And I right click the mouse
    And I select Chart Type
    Then the Chart Type dialog should pop up
    And I change the chart type and click OK
    Then the chart type should change correctly

  Scenario: Adjust chart type to Stock
    Given the application is launched and a document with data is created
    And a range is selected and a chart is created
    And the chart is in edit mode
    When I click Layout then Chart Type
    Then the Chart Type dialog should pop up
    When I check Stock in the left panel
    Then the Stock type should be displayed in the right panel
    When I select a type in the type list
    Then the chart should change to the selected stock type
    When I click OK
    And I save and close the document and re-open it
    Then the chart setting should not be lost
