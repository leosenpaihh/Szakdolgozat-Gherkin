# Csoport: 12
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-727_Chart_ContextMenu_DataPoint.html
# Teszt: AOOTest-728_Chart_ContextMenu_DataSeries.html

Feature: Chart Context Menu Testing

  Background:
    Given a new document is created and data is input to create a chart
    And chart title, grid, and data series elements are enabled

  Scenario Outline: Test context menu works well when selecting <element>
    When <action>
    Then <result>

  Examples:
    | element              | action                                                              | result                                                                                                     |
    | chart data point     | select chart data point                                            | Chart point is selected correctly.                                                                         |
    | chart data point     | right click mouse                                                 | Pop up context menu like below picture.                                                                   |
    | chart data point     | select Format Data Point                                          | Data Point dialog is pop up.                                                                               |
    | chart data point     | make some settings on Data Point dialog and click ok             | Setting applied to selected column correctly.                                                              |
    | chart data point     | repeat previous steps                                            |                                                                                                         |
    | chart data point     | select Create Single Data Label                                   | Data Label is created for the selected data point.                                                        |
    | chart data point     | select data point again and right click mouse                    | Pop up context menu shown with options.                                                                    |
    | chart data point     | select Format Single Data Label                                   | Pop up dialog appears.                                                                                     |
    | chart data point     | make some changes and click ok                                    | Setting is applied correctly.                                                                               |
    | chart data point     | repeat previous step                                             |                                                                                                         |
    | chart data point     | select Delete Single Data Label                                   | Data Label deleted correctly.                                                                               |
    | chart data point     | repeat previous step                                             |                                                                                                         |
    | chart data point     | select Reset Data Point                                          | Data point reset correctly.                                                                                 |

    | element              | action                                                              | result                                                                                                     |
    | data series          | select data series                                                 | Chart area is selected correctly.                                                                          |
    | data series          | right click mouse                                                 | Pop up context menu like below picture.                                                                   |
    | data series          | select Format Data Series                                          | Data Series dialog is pop up.                                                                              |
    | data series          | make some settings on this dialog and click ok                    | Setting applied to selected Data Series correctly.                                                         |
    | data series          | select one data series in Legend area                              | Selection is shown correctly.                                                                               |
    | data series          | right click mouse                                                 | Pop up context menu appears.                                                                                |
    | data series          | select Format Data Series                                          | Data Series dialog is displayed.                                                                            |
    | data series          | make some settings on this dialog                                   | Setting applied correctly.                                                                                  |
    | data series          | repeat previous steps                                             |                                                                                                         |
    | data series          | select Create Data Labels                                          | Data label is created for the selected data series.                                                      |
    | data series          | select data series again and right click mouse                     | Pop up menu appears with Delete Data Labels option added.                                                  |
