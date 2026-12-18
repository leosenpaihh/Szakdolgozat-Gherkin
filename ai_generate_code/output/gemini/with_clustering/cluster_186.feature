# Cluster: 186
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 186
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-796_Create_Column_Chart_in_SW.html
Feature: Create Column Chart in SW

  Background:
    Given I launch AOO and create a SW document

  Scenario: Create and modify a column chart
    When I select "Insert" then "Object" then "Chart" from the menu
    Then a default column chart is created
    When I select "Format" then "Chart Type..." from the menu
    And I change the chart type from "Stacked" to "Percent Stacked"
    Then the chart type is changed

  Scenario Outline: Modify 3D chart properties
    When I open the Chart Type dialog
    And I check "3D Look"
    And I choose "<style>"
    And I select "<shape>" for the shape option
    Then the chart type is changed
    And I toggle the view between "Realistic" and "Simple" multiple times
    Then the chart type is changed

    Examples:
      | shape    | style  |
      | Box      | Simple |
      | Cylinder | Simple |
      | Cone     | Simple |
      | Pyramid  | Simple |

