# Csoport: 23
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-648_Writer_Chart_Title_Format_DLG_Borders.html
# Teszt: AOOTest-649_Writer_Chart_Title_Format_DLG_Font.html
# Teszt: AOOTest-651_Writer_Chart_Title_Format_DLG_Transparency.html
# Teszt: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html
# Teszt: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html
# Teszt: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html

Feature: Chart Title Format Dialog Tests

  Background:
    Given a new text document
    When I create a chart with any type in the new created document
    And I choose item via Main Menu-)Insert-)Titles...
    
  Scenario Outline: Formatting Title
    Given I input '<title>' in the input field '<inputField>'
    When I press push button 'OK'
    Then the dialog closed correctly
    And I pick up the new created title, and right click on it
    And the context menu shows up correctly
    And I choose item 'Format Title...'
    Then the dialog '<dialogName>' shows up correctly
    And I switch to tab page '<tabPage>'
    And <actions>
    When I press push button 'Reset'
    Then <resetMessage>
    And I repeat <repeatActions>
    When I press push button 'OK'
    Then the dialog '<dialogName>' closed correctly
    And I choose item via Main Menu-)Format-)Format Selection...
    Then the dialog '<dialogName>' should show up correctly
    When I press push button 'Cancel'
    Then the dialog '<dialogName>' closed correctly

  Examples:
    | title          | inputField         | dialogName       | tabPage            | actions                                                              | resetMessage                                        | repeatActions                       |
    | This case     | Title              | Titles           | Borders            | And I choose '2 dots 1 dash' in list box 'Style'                   | All changes given in step 5-8 should be discarded | Repeat step 8-12                   |
    | This case     | X axis            | X Axis Title     | Font               | And I choose 'Candara' in list box 'Font'                           | All changes given in step 9-11 should be discarded| Repeat step 9-11                   |
    | This case     | Y axis            | Y Axis Title     | Transparency       | And I choose combo box 'Transparency'                                 | The Combo box selection restores to 'No transparency'              | N/A                                 |
    | This case     | Y axis            | Y Axis Title     | Font Effects       | And I select 'Yellow Green 3' in color picker 'Font Color'          | All modifications in step 9-14 were disabled   | Repeat step 9-14                   |
    | This case     | X axis            | Secondary X Axis Title | Alignment      | And I input '135' in the spin box 'Degrees'                         | The modification in step 9 was dropped              | N/A                                 |
    | This case     | Subtitle          | Subtitle         | Area               | And I choose 'Color' in the list box in group 'Fill'                | The list box restores to 'none'                   | And I choose 'Hatching' in the list box in group 'Fill'  |
