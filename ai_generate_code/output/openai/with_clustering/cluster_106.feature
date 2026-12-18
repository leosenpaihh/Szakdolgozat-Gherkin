# Cluster: 106
# AI: OPENAI
# Tesztesetek száma: 6

Feature: Chart Context Menu Functionality

  Background: 
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enable)

  Scenario Outline: Test context menu when selecting different chart elements
    Given Select <element>
    Then Chart area is select correctly
    When Right click mouse
    Then Pop up context menu
    When Select <action>
    Then <dialog> dialog is pop up
    And Make some setting on <dialog> and click ok
    Then Setting applied <correctly/or not>
    Examples:
      | element               | action                     | dialog              | correctly        |
      | Legend                | Format Legend             | Legend             | correctly        |
      | Chart Wall            | Format Wall               | Chart Wall         | correctly        |
      | Drawing Object        | Description                | Description         | correctly        |
      | Chart Floor           | 3D View                   | 3D View            | correctly        |
      | X or Y axis          | Format Axis               | X Axis             | correctly        |
      | Chart area            | Format Chart Area         | Chart Area         | correctly        |

  Scenario: Additional actions for Chart Wall
    When Select Create/Delete Axes
    Then Pop up insert title dialog
    And Check on or Check Off some check box on the Axes dialog and click OK
    Then Setting is applied.
    When Select Chart Type
    Then Chart Type dialog pop up correctly
    And Change type and click Ok
    Then change correctly.

  Scenario: Additional actions for Drawing Object
    When Input some data and click OK
    Then Description is added correctly
    When Repeat step and select Name
    Then Object Name dialog pop up 
    And Input data and click OK
    Then Name added correctly.

  Scenario: Additional actions for Axis
    When Select Create Major Grid
    Then Grid created correctly
    When Select Format Major Grid
    Then Pop up dialog
    And Make some changes and click OK
    Then Changes applied correctly
    When Select Create Axis Title
    Then Axis title created correctly
    When Select Create Minor Grid
    Then Minor Grid is created
    When Select Format Minor Grid
    Then Pop up Minor Grid dialog
    And Make some changes and click Ok
    Then Setting applied correctly.

  Scenario: Additional actions for Chart Area
    When Select Insert Titles 
    Then Pop up insert title dialog
    And Input title and click OK
    Then Title is create successfully
    When Select Chart Type
    Then Chart Type dialog pop up correctly
    And Change type and click Ok
    Then change correctly.