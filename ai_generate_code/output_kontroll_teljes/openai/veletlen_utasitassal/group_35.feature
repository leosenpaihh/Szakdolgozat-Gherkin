# Csoport: 35
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-725_Chart_ContextMenu_ChartWall.html
# Teszt: AOOTest-747_Adjust_chart_Chart_type_Stock.html

Feature: Chart Context Menu and Type Adjustment

  Background: 
    Given the application is launched
    And a new document is created with sample data

  Scenario Outline: Test context menu functionality on chart wall
    Given a chart is created from the data
    When I <action> on the chart wall
    Then <expected_result>

  Examples:
    | action                                                | expected_result                                                                                       |
    | select chart wall                                     | chart area is selected correctly.                                                                    |
    | right click mouse                                     | pop up context menu is displayed like below picture.                                                 |
    | select Format Wall                                    | Chart Wall dialog is popped up.                                                                       |
    | make some setting on Chart Wall dialog and click ok   | settings are applied to chart wall correctly.                                                         |
    | select Position and Size                              | pop up Position and Size dialog.                                                                      |
    | make some change and click                           | settings are applied correctly.                                                                         |
    | select Create/Delete Axes                             | pop up insert title dialog.                                                                            |
    | check on or check off some check box on the Axes dialog and click OK | setting is applied.                                                                                     |
    | select Chart Type                                     | Chart Type dialog pops up correctly.                                                                   |
    | change type and click Ok                              | changes are applied correctly.                                                                          |

  Scenario: Adjust chart type to Stock
    Given a chart is created from the data
    When I click Layout -> Chart Type
    Then Chart Type dialog pops up
    And I check 'Stock' in the left panel
    And I select one type in the type list
    Then the chart changes to the selected stock type
    And I click OK
    And I save and close the document
    And I re-open the document
    Then the chart setting is not lost
