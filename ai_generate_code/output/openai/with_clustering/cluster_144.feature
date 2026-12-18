# Cluster: 144
# AI: OPENAI
# Tesztesetek száma: 3

Feature: Chart Context Menu Functionality

  Background:
    Given a new spreadsheet document
    And input some data
    And create a chart
    And add chart title, grid, data series etc (All chart elements should be enabled)

  Scenario Outline: Context menu operations for chart elements
    When I select one data series and click the right mouse button
    Then a context menu should pop up
    When I select "<operation>"
    Then "<result>" is displayed
    When I select "<next_operation>"
    Then "<next_result>" is displayed
    When I make some changes and click OK
    Then "<final_result>" is displayed
    When I select Data Range
    Then a data range dialog should pop up
    When I make some changes
    Then "<data_change_result>" is displayed

  Examples:
    | operation                | result                                      | next_operation             | next_result                           | final_result                               | data_change_result                     |
    | Create Y Error Bars     | Y Error Bars created successfully          | Format Y Error Bars       | Pop up Error Bars dialog              | Changes applied to mean value line successfully. | Changes applied to chart successfully  |
    | Create Mean Value Line   | Mean Value Line created successfully       | Format Mean Value Line    | Pop up Mean value Line dialog         | Changes applied to mean value line successfully. | Changes applied to chart successfully  |
    | Create data label        | Create successfully                        | Format Data Labels        | Pop up Data Labels dialog             | Data Labels for selected data series are changed successfully. | Changes applied to chart successfully  |
    | Chart Type               | Pop Up Chart Type dialog                   | Change chart type        | Change chart type correctly             |                                             |                                        |