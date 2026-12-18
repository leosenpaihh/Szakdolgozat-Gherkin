# Csoport: 35
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-725_Chart_ContextMenu_ChartWall.html
# Teszt: AOOTest-747_Adjust_chart_Chart_type_Stock.html

Feature: Chart Context Menu and Chart Type Adjustment

  Background:
    Given I launch the application and create a new sc document

  Scenario: Test context menu can work well when selecting chart wall
    Given I input some data and create a chart
    And I add chart title, grid, data series etc
    And I select chart wall
    Then the chart area is selected correctly
    When I right click the mouse
    Then a context menu pops up
    And I select Format Wall
    Then the Chart Wall dialog pops up
    When I make some settings on the Chart Wall dialog and click ok
    Then the settings are applied to the chart wall correctly
    When I repeat step 3 and step 4
    When I select Position and Size
    Then the Position and Size dialog pops up
    When I make some changes and click ok
    Then the settings are applied correctly
    When I repeat step 3 and step 4
    When I select Create/Delete Axes
    Then the insert title dialog pops up
    When I check or uncheck some checkboxes on the Axes dialog and click OK
    Then the settings are applied
    When I repeat step 3 and step 4
    When I select Chart Type
    Then the Chart Type dialog pops up correctly
    When I change the type and click ok
    Then the change is applied correctly

  Scenario: Adjust chart type to Stock
    Given I input the following data:
      | Item         | Units | Counts | Total    |
      | Binders      | 3.00  | 38     | 114.00   |
      | Desk         | 5.00  | 47     | 235.00   |
      | PEN          | 8.00  | 34     | 272.00   |
      | Pen Sets     | 12.00 | 15     | 180.00   |
      | Pencils      | 1.00  | 55     | 55.00    |
    When I select a range from the data then click Create -> Chart
    And I click the Finish button
    Then a chart is created on the selected range
    When I double-click the chart to enter chart edit mode
    When I click Layout -> Chart Type
    Then the Chart Type dialog pops up
    When I check 'Stock' in the left panel
    Then the Stock type is displayed in the right panel
    When I select one type in the type list
    Then the chart changes to the selected stock type
    When I click OK
    And I save and close the document
    And I re-open the document
    Then the chart setting is not lost
