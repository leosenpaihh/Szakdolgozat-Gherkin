# Cluster: 186
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 186
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-796_Create_Column_Chart_in_SW.html
Feature: Create Column Chart in SW

  Background: 
    Given I launch AOO and create a SW document

  Scenario Outline: Changing chart type
    When I select "<Action>"
    Then "<Expected Result>"

    Examples: 
      | Action                                                     | Expected Result                    |
      | From menu 'Insert-)Object-)Chart'                        | A default Column chart is created.|
      | From menu 'Format-)Chart Type...'                         | Chart type is changed.            |
      | Change Chart Type from 'Stacked' to 'Percent Stacked'   | Chart type is changed.            |
      | In Chart Type dialog, check '3D Look' and choose 'Simple' select '<Shape>' for 'Shape' option. | Chart type is changed.            |
      | Select 'Realistic'                                        | Chart type is changed.            |
      | Select 'Simple'                                           | Chart type is changed.            |

