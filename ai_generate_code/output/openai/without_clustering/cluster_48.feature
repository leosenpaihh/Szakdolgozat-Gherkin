# Cluster: 48
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
Feature: Test context menu functionality for drawing objects in charts

  Background:
    Given a new document is created
    And some data is inputted to create a chart
    And a chart title, grid, and data series are added

  Scenario: Context menu works well when selecting a drawing object
    When a drawing object is inserted in the chart area
    Then the drawing object is inserted correctly
    When the inserted drawing object is selected and right-clicked
    Then a context menu should pop up
    When "Line" is selected from the context menu
    Then a Line dialog should pop up
    When changes are made and "OK" is clicked
    Then changes should be applied to the shape correctly
    When the above step is repeated
    When "Area" is selected from the context menu
    Then an Area dialog should pop up
    When changes are made and "OK" is clicked
    Then changes should be applied correctly

# Source: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html
Feature: Test context menu functionality for drawing objects

  Background:
    Given a new document is created
    And some data is input and a chart is created
    And chart elements such as title, grid, and data series are enabled

  Scenario: Verify context menu actions on a drawing object
    Given a new document is created to create a drawing object
    When the drawing object is copied to the chart in edit mode
    Then the chart should correctly paste the drawing object
    
    When the inserted drawing object is selected and right-clicked 
    Then a context menu should pop up
    
    When "Text Object Properties" is selected from the context menu
    Then the text object properties should pop up
    
    When changes are made and OK is clicked
    Then the changes should be applied to the shape correctly
    
    When the drawing object is selected again and "Position and Size" is chosen
    Then the position and size dialog should pop up
    
    When changes are made to position and size and OK is clicked
    Then the changes should be applied to the shape correctly

