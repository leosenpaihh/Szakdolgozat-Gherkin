# Csoport: 128
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-735_Chart_ContextMenu_TrendLine.html
# Teszt: AOOTest-729_Chart_ContextMenu_DataSeries_2.html

Feature: Chart Context Menu Functionality

  Background:
    Given a new spreadsheet document
    And I input some data and create a chart
    And I add chart title, grid, and data series

  Scenario Outline: Test context menu actions on chart elements
    When I <action>
    Then <expectedOutcome>

    Examples:
      | action                                                          | expectedOutcome                                   |
      | select one data series and click right mouse                   | pop up context menu                               |
      | select Create Trend Line                                         | trend line created successfully                   |
      | select the trend line and right click mouse                     | pop up context menu                               |
      | select Format Trend Line                                         | pop up Trend Line dialog                          |
      | make some changes and click ok                                  | changes applied to trend line successfully        |
      | repeat step 5, select Create Trend Line Equation                | equation is created correctly                     |
      | repeat step 5                                                   | check the context menu, change to below          |
      | select Format Trend Line Equation                                 | pop up below picture                              |
      | make some changes and click OK                                   | setting applied correctly                          |
      | repeat step 5 and select Delete Trend Line Equation             | delete correctly                                  |
      | repeat step 5, select Create R2 and Trend Line Equation        | trend line created as described                   |
      | select the Equation text box and right click mouse              | pop up context menu                               |
      | select Delete R2                                                | R2 is deleted correctly                           |
      | repeat step 14                                                  |                                                   |
      | select Position and Size                                         | pop up Position and Size dialog                   |
      | make some changes and click ok                                   | changes applied correctly                         |

  Scenario Outline: Test context menu actions on data series
    When I <dataSeriesAction>
    Then <expectedDataSeriesOutcome>

    Examples:
      | dataSeriesAction                                               | expectedDataSeriesOutcome                         |
      | select data series                                             | chart area is selected correctly                  |
      | right click mouse                                             | pop up context menu                              |
      | select Create Trend Line                                       | pop up Trend Line dialog                          |
      | make some change and click ok                                 | trend line is created for this data series       |
      | select this data series again and click right mouse          | pop up context menu, Format Trend Line and Delete Trend Line is added |
      | select Create Trend Line Equation                              | an equation is created                            |
      | repeat step 7                                                | pop up context menu as expected                   |
      | select Create Mean Value Line                                  | mean value line is added                          |
      | repeat step 7                                                | pop up context menu as expected                   |
      | select Format Mean Value Line                                  | pop up dialog                                     |
      | make some change and click ok                                 | setting is applied                                |
      | repeat step 7                                                |                                                   |
      | select create Y Error Bars                                    | pop up dialog                                     |
      | make some change and click ok                                 | setting applied correctly                          |
      | repeat step 7                                                | pop up context menu as expected                   |
      | select Format Y Error Bars                                     | pop up Error bars dialog                          |
      | make some changes and click ok                                | changes applied correctly                          |
      | repeat step 7, from context menu select Delete Trend Line, Delete Trend Line Equation, Delete Mean Value Line, Delete Y Error Bars respectively | could delete successfully                        |
