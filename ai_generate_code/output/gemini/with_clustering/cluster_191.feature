# Cluster: 191
# AI: GEMINI
# Tesztesetek száma: 3

Feature: Chart Creation in OpenOffice

Scenario Outline: Create charts with specific configurations
  Given I am using the "<application>" application
  When I create a chart of type "<chart_type>"
  And I apply settings "<settings>"
  Then the chart should be created successfully

  Examples:
  | application | chart_type | settings |
  | Impress     | All        | Stack series and smooth lines |
  | Writer      | All        | Default variables |

Scenario: Create 3D charts in Writer
  Given I have started a Writer document
  When I create all 3D type charts using default variables
  And I save the document and open it again
  Then the charts should show up with no change