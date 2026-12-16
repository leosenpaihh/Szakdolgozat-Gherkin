# Cluster: 47
# AI: OPENAI
# Tesztesetek száma: 3

Feature: Chart Creation in SC

  Background: 
    Given Launch application and create a SC document
    And Input some data in several columns and rows

  Scenario Outline: Create and modify a column chart
    When Select these data and from menu 'Insert-)Chart' and then click 'Finish' button
    Then A default Normal Column chart is created
    And Double click chart to make sure chart is in edit mode
    Then Chart type is changed
    When Change Chart Type from '<initial_type>' to '<final_type>'
    Then Chart type is changed
    When In Chart Type dialog, check '3D Look' and choose 'Simple' select '<shape>' for 'Shape' option
    Then <shape>:
    
  Examples:
    | initial_type     | final_type        | shape     |
    | Column Stacked   | Percent Stacked    | Box      |
    | Column Stacked   | Percent Stacked    | Cylinder  |
    | Column Stacked   | Percent Stacked    | Cone      |
    | Column Stacked   | Percent Stacked    | Pyramid   |