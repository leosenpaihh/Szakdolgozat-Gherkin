# Csoport: 128
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-735_Chart_ContextMenu_TrendLine.html
# Teszt: AOOTest-729_Chart_ContextMenu_DataSeries_2.html

Feature: Chart Context Menu Functionality

  Background:
    Given a new document is created
    And some data is input to create a chart
    And chart title, grid, and data series are added

  Scenario Outline: Test context menu with chart elements
    When <action>
    Then <expectedResult>

    Examples:
      | action                                                                               | expectedResult                                   |
      | select one data series and click Right mouse                                        | Pop up context menu                             |
      | select Create Trend Line                                                              | Trend line created successfully                  |
      | select the trend line and right click mouse                                          | Pop up context menu                             |
      | select Format Trend Line                                                              | Pop up Trend Line dialog                        |
      | make some changes and click ok                                                       | Changes applied to trend line successfully.     |
      | select Create Trend Line Equation                                                      | Equation is created correctly                   |
      | select Format Trend Line Equation                                                      | Pop up below picture                            |
      | make some changes and click OK                                                        | Setting applied correctly                        |
      | select Delete Trend Line Equation                                                      | Delete correctly                                |
      | select Create R2 and Trend Line Equation                                              | Trend line like below is created                |
      | select the Equation text box and Right click mouse                                    | Pop up context menu                             |
      | select Delete R2                                                                      | R2 is delete correctly                          |
      | select Position and Size                                                               | Pop up Position and Size dialog.                |
      | make some changes and click ok                                                        | Changes applied correctly                       |

  Scenario Outline: Test context menu with data series
    When <dataSeriesAction>
    Then <dataSeriesExpectedResult>

    Examples:
      | dataSeriesAction                                                                    | dataSeriesExpectedResult                         |
      | select data series                                                                   | Chart area is select correctly. Like below picture |
      | right click mouse                                                                    | Pop up context menu Like below picture.          |
      | select Create Trend Line                                                              | Pop Up trend Line dialog                          |
      | make some change and click Ok                                                        | Trend line is created for this data series        |
      | select this data series again and click right mouse                                  | Pop up context menu, Format Trend Line and Delete Trend Line is added. |
      | select Create Trend Line Equation                                                      | An equation is created                             |
      | select Create Mean Value Line                                                          | Mean Value line is added                          |
      | select Format Mean Value Line                                                          | Pop up dialog                                     |
      | make some change and click ok                                                        | Setting is applied                               |
      | select create Y Error Bars                                                            | Pop up dialog                                     |
      | make some change and click Ok                                                        | setting applied correctly                          |
      | select Delete Trend Line, Delete Trend Line Equation, Delete Mean Value Line, Delete Y Error Bars respectively | Could delete successfully.                        |
