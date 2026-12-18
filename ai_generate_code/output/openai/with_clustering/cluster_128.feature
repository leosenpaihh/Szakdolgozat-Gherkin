# Cluster: 128
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Chart Context Menu Functionality

  Background: 
    Given a new spreadsheet document is created
    And some data is inputted
    And a chart is created
    And chart title, grid, and data series are added

  Scenario Outline: Test context menu functionality
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                     | expected_result                                            |
      | Select one data series and click Right mouse                               | Pop up context menu                                       |
      | Select Create Trend Line                                                    | Trend line created successfully                           |
      | Select the trend line and right click mouse                                 | Pop up context menu                                       |
      | Select Format Trend Line                                                    | Pop up Trend Line dialog                                  |
      | Make some changes and click ok                                             | Changes applied to trend line successfully.               |
      | Select Create Trend Line Equation                                            | Equation is created correctly                             |
      | Select Format Trend Line Equation                                            | Pop up below picture                                      |
      | Make some changes and click OK                                             | Setting applied correctly                                  |
      | Select Delete Trend Line Equation                                            | Delete correctly                                          |
      | Select Create R2 and Trend Line Equation                                    | Trend line like below is created                          |
      | Select the Equation text box, and Right click mouse                        | Pop up context menu                                       |
      | Select Delete R2                                                          | R2 is delete correctly                                     |
      | Select Position and Size                                                    | Pop up Position and Size dialog.                          |
      | Make some changes and click ok                                             | Changes applied correctly                                  |
      | Select Create Mean Value Line                                               | Mean Value line is added.                                 |
      | Select create Y Error Bars                                                 | Pop up dialog                                            |
      | Select Format Y Error Bars                                                 | Pop up Error bars dialog                                   |
      | Repeat context menu selections for Delete Trend Line, Delete Trend Line Equation, Delete Mean Value Line, and Delete Y Error Bars respectively | Could delete successfully.                                 |

  Scenario: Test context menu with Data Series
    When Select data series
    Then Chart area is selected correctly 
    And Right click mouse
    And Pop up context menu displayed 
    And Select Create Trend Line
    And Pop Up trend Line dialog 
    And Make some change and click Ok
    And Trend line is created for this data series
    And Select this data series again and click right mouse
    And Pop up context menu confirmed 
    And Select Create Trend Line Equation
    And A equation is created 
    And Select Create Mean Value Line
    And Mean Value line is added 
    And Select Format Mean Value Line
    And Pop up dialog 
    And Make some change and click ok
    And Setting is applied
    And Select create Y Error Bars
    And setting applied correctly
    And Repeat context menu selections for Delete Trend Line, Delete Trend Line Equation, Delete Mean Value Line, Delete Y Error Bars respectively 
    And Could delete successfully.