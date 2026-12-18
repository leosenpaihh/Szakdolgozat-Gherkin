# Cluster: 115
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Chart Formatting Accessibility

  Scenario Outline: Keyboard navigation and screen reader announcement for chart formatting options
    Given a new spreadsheet document with data and a chart
    When the user double-clicks the chart to enter edit mode
    And the user selects "<element>" and opens the "<dialog>" from the context menu
    And the user goes to the "<tab>" tab
    And the user presses "<key>" to focus the "<checkbox>" checkbox
    Then the "<checkbox>" checkbox is selectable
    And JAWS announces the new UI properly

    Examples:
      | element       | dialog                 | tab                | key    | checkbox                                                        |
      | chart title   | Format Title           | Asian Typography   | Alt+s  | Apply spacing between Asian, Latin and Complex text cells       |
      | data series   | Format Data Series     | Options            | Alt+v  | Include values from hidden cells                                |