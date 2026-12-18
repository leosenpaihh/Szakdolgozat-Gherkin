# Csoport: 23
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-648_Writer_Chart_Title_Format_DLG_Borders.html
# Teszt: AOOTest-649_Writer_Chart_Title_Format_DLG_Font.html
# Teszt: AOOTest-651_Writer_Chart_Title_Format_DLG_Transparency.html
# Teszt: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html
# Teszt: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html
# Teszt: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html

Feature: Writer Chart Title Format Dialog Testing

  Background:
    Given a new text document
    And a chart created with any type in the new document

  Scenario: Format Borders
    When I choose item via Main Menu-)Insert-)Titles
    Then the dialog 'Titles' shows up correctly
    When I input 'This case' in the input field 'Title'
    And I press push button 'OK'
    Then the dialog closed correctly
    When I pick up the newly created title and right-click on it
    Then the context menu shows up correctly
    When I choose item 'Format Title...'
    Then the dialog 'Main Title' shows up correctly
    When I switch to tab page 'Borders'
    And I choose '2 dots 1 dash' in list box 'Style'
    And I choose 'Yellow Green 3' in color picker
    And I input '0.3' in Spin box 'Width'
    And I input '50%' in Spin box 'Transparency'
    When I press push button 'Reset'
    Then all changes given in previous steps should be discarded
    When I repeat the last set of steps
    When I press push button 'OK'
    Then the dialog 'Main Title' closed correctly
    When I choose item via Main Menu-)Layout-)Format Selection
    Then the dialog 'Main Title' should show up correctly
    When I press push button 'Cancel'
    Then the dialog 'Main Title' closed correctly

  Scenario: Format Font
    When I choose item via Main Menu-)Insert-)Titles
    Then the dialog 'Titles' shows up correctly
    When I input 'This case' in the input field 'X axis'
    And I press push button 'OK'
    Then the dialog closed correctly
    When I pick up the newly created title and right-click on it
    Then the context menu shows up correctly
    When I choose item 'Format Title...'
    Then the dialog 'X Axis Title' shows up correctly
    When I switch to tab page 'Font'
    And I choose 'Candara' in list box 'Font'
    And I choose 'Bold Italic' in list box 'Style'
    And I choose '15' in the list box 'Size'
    When I press push button 'Reset'
    Then all changes given in previous steps should be discarded
    When I repeat the last set of steps
    When I press push button 'OK'
    Then the dialog 'X Axis Title' closed correctly
    When I choose item via Main Menu-)Format-)Format Selection
    Then the dialog 'X Axis Title' should show up correctly
    When I press push button 'Cancel'
    Then the dialog 'X Axis Title' closed correctly

  Scenario: Format Transparency
    When I choose item via Main Menu-)Insert-)Titles
    Then the dialog 'Titles' shows up correctly
    When I input 'This case' in the input field 'Y axis'
    And I press push button 'OK'
    Then the dialog closed correctly
    When I pick up the newly created title and right-click on it
    Then the context menu shows up correctly
    When I choose item 'Format Title...'
    Then the dialog 'Y Axis Title' shows up correctly
    When I choose tab page 'Area'
    And I choose any item in the list box 'Fill' except 'none'
    When I switch to tab page 'Transparency'
    And I choose combo box 'Transparency'
    Then the spin box after it should be enabled
    When I input '75%' inside the spin box
    When I press push button 'Reset'
    Then the combo box selection restores to 'No transparency'
    When I choose 'Radial' in list box 'Type'
    And I select '15%' in the list box 'Center X'
    And I select '30%' in the list box 'Center Y'
    And I select '10%' in the list box 'Border'
    And I select '50%' in the list box 'Start value'
    And I select '0%' in the list box 'End value'
    When I press push button 'OK'
    Then the dialog 'Y Axis Title' closed correctly
    When I choose item via Main Menu-)Format-)Format Selection
    Then the dialog 'Y Axis Title' should show up correctly
    When I press push button 'Cancel'
    Then the dialog 'Y Axis Title' closed correctly

  Scenario: Format Font Effects
    When I choose item via Main Menu-)Insert-)Titles
    Then the dialog 'Titles' shows up correctly
    When I input 'This case' in the input field 'Y axis'
    And I press push button 'OK'
    Then the dialog closed correctly
    When I pick up the newly created title and right-click on it
    Then the context menu shows up correctly
    When I choose item 'Format Title...'
    Then the dialog 'Y Axis Title' shows up correctly
    When I switch to tab page 'Font Effects'
    And I select 'Yellow Green 3' in color picker 'Font Color'
    And I select 'Dash' in list box 'Overlining'
    Then the color picker 'Overline color' should be enabled
    And I select 'Pink 3' in color picker 'Overline Color'
    And I select 'Bold' in list box 'Strike through'
    And I select 'Long Dash' in the list box 'Underlining'
    Then the color picker 'Underline color' should be enabled
    And I select 'Purple' in the color picker 'Underline color'
    When I press push button 'Reset'
    Then all modifications in previous steps were disabled
    When I repeat the last set of steps
    When I press push button 'OK'
    Then the dialog 'Y Axis Title' closed correctly
    When I choose item via Main Menu-)Format-)Format Selection
    Then the dialog 'Y Axis Title' should show up correctly
    When I press push button 'Cancel'
    Then the dialog 'Y Axis Title' closed correctly

  Scenario: Format Alignment
    When I choose item via Main Menu-)Insert-)Titles
    Then the dialog 'Titles' shows up correctly
    When I input 'This case' in the input field 'X axis' in Secondary Axes
    And I press push button 'OK'
    Then the dialog closed correctly
    When I pick up the newly created title and right-click on it
    Then the context menu shows up correctly
    When I choose item 'Format Title...'
    Then the dialog 'Secondary X Axis Title' shows up correctly
    When I switch to tab page 'Alignment'
    And I input '135' in the spin box 'Degrees'
    When I press push button 'Reset'
    Then the modification in previous steps was dropped
    When I check the check box 'Vertically stacked'
    When I press push button 'OK'
    Then the dialog 'Secondary X Axis Title' closed correctly
    When I choose item via Main Menu-)Format-)Format Selection
    Then the dialog 'Secondary X Axis Title' should show up correctly
    When I press push button 'Cancel'
    Then the dialog 'Secondary X Axis Title' closed correctly

  Scenario: Format Area
    When I choose item via Main Menu-)Insert-)Titles
    Then the dialog 'Titles' shows up correctly
    When I input 'This case' in the input field 'SubTitle'
    And I press push button 'OK'
    Then the dialog closed correctly
    When I pick up the newly created title and right-click on it
    Then the context menu shows up correctly
    When I choose item 'Format Title...'
    Then the dialog 'Subtitle' shows up correctly
    When I switch to tab page 'Area'
    And I choose 'Color' in the list box in group 'Fill'
    Then a color picker of area shows up correctly
    When I choose 'Yellow Green 3' in color picker
    When I press push button 'Reset'
    Then the list box restores to 'none'
    When I choose 'Hatching' in the list box in group 'Fill'
    Then the hatching list box shows up correctly
    When I select item 'Blue crossed 45 degrees'
    When I check the check box 'Background color'
    Then the color picker below the check box is enabled
    When I select 'Turquoise 2' in the color picker
    When I press push button 'OK'
    Then the dialog 'Subtitle' closed correctly
    When I choose item via Main Menu-)Format-)Format Selection
    Then the dialog 'Subtitle' should show up correctly
    When I press push button 'Cancel'
    Then the dialog 'Subtitle' closed correctly
