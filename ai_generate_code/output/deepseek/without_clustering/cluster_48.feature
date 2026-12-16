# Cluster: 48
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
Feature: Chart Context Menu Drawing Object

Scenario: Test context menu can work well when select Drawing Object
  Given New a sc document, input some data and create a chart
  And Add chart title, grid, data series etc (All chart element should be enable)
  When Insert a drawing object in Chart area
  Then Insert correctly
  When Select the inserted drawing object and right click Mouse
  Then Pop Up context menu as below picture
  When Select Line
  Then Pop up Line dialog
  When Make some changes and click OK
  Then Changes applied to shape correctly
  When Repeat step 4
  Then Pop Up Area dialog
  When Select Area
  Then Pop Up Area dialog
  When Make some changes and click OK
  Then changes applied correctly

# Source: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html
Feature: Context menu functionality for drawing objects in charts

Scenario: Test context menu can work well when select Drawing Object
  Given a new sc document with some data and a chart
  And chart title, grid, and data series are added with all chart elements enabled
  And a drawing object from an SD document is pasted into the chart in chart edit mode
  When the inserted drawing object is selected and right-clicked
  Then the context menu pops up
  When Text Object Properties is selected
  Then the text object properties dialog pops up
  When some changes are made and OK is clicked
  Then the changes are applied to the shape correctly
  When the drawing object is right-clicked again and Position and Size is selected
  Then the position and size dialog pops up
  When some changes are made and OK is clicked
  Then the changes are applied to the shape correctly

