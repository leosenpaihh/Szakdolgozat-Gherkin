# Cluster: 23
# AI: OPENAI
# Tesztesetek száma: 6

Feature: Chart Title Formatting

  Background:
    Given a new text document
    When a chart of any type is created in the new document
    And the item is chosen via Main Menu-)Insert-)Titles...

  Scenario Outline: Formatting chart titles
    Given input '<input>' in the input field '<field>'
    When I press push button 'OK'
    Then the dialog closed correctly
    And I pick up the new created title and right click on it
    And the context menu shows up correctly
    And I choose item 'Format Title...'
    Then the dialog '<dialog>' shows up correctly
    And I switch to tab page '<tab>'
    <actions>
    And I press push button 'Reset'
    And all previous modifications are discarded
    <repeat_for>
    And I press push button 'OK'
    Then the dialog '<dialog>' closed correctly
    And I choose item via Main Menu-)Format-)Format Selection...
    Then the dialog '<dialog>' should show up correctly
    And I press push button 'Cancel'
    Then the dialog '<dialog>' closed correctly

  Examples:
    | input            | field        | dialog                | tab              | actions                                                              | repeat_for             |
    | This case       | Title        | Titles                | Borders          | And I choose '2 dots 1 dash' in list box 'Style'                  |
    | This case       | X axis       | X Axis Title          | Font             | And I choose 'Candara' in list box 'Font'                          |
    | This case       | Y axis       | Y Axis Title          | Transparency      | And I choose combo box 'Transparency'                               |
    | This case       | X axis       | Y Axis Title          | Font Effects      | And I select 'Yellow Green 3' in color picker 'Font Color'         |
    | This case       | X axis       | Secondary X Axis Title | Alignment         | And I input '135' in the spin box 'Degrees'                        |
    | This case       | SubTitle      | Subtitle              | Area              | And I choose 'Color' in the list box in group 'Fill'               |