# Cluster: 23
# AI: DEEPSEEK
# Tesztesetek száma: 6

# Source: AOOTest-648_Writer_Chart_Title_Format_DLG_Borders.html
Feature: Writer Chart Title Format Dialog Borders

Scenario: Format chart title borders and reset changes
Given New a Text Document
And Create a chart with any type in the new created document
When Chose item via Main Menu Insert Titles
Then The dialog 'Titles' show up correctly
When Input 'This case' in the input field 'Title'
And Press push button 'OK'
Then The dialog closed correctly
When Pick up the new created title, and right click on it
Then The context menu show up correctly
When Chose item 'Format Title...'
Then The dialog 'Main Title' show up correctly
When switch to tab page 'Borders'
And Chose '2 dots 1 dash' in list box 'Style'
And Chose 'Yellow Green 3' in color picker
And Input '0.3' in Spin box 'Width'
And Input '50%' in Spin box 'Transparency'
And Press push button 'Reset'
Then All the changes given in step 5-8 should be discard
When Repeat step 8-12
And Press push button 'OK'
Then The dialog 'Main Title' closed correctly
When Chose item via Main Menu Layout Format Selection...
Then The Dialog 'Main Title' should be show up correctly
When Press push button 'Cancel'
Then The dialog 'Main Title' closed correctly

# Source: AOOTest-649_Writer_Chart_Title_Format_DLG_Font.html
Feature: Writer Chart Title Format Dialog Font

Scenario: Verify font formatting in chart title dialog
  Given a new Text Document is created
  And a chart with any type is created in the new document
  When the user chooses the item via Main Menu - Insert - Titles
  Then the dialog 'Titles' shows up correctly
  When the user inputs 'This case' in the input field 'X axis'
  And the user presses the push button 'OK'
  Then the dialog closes correctly
  When the user picks up the new created title and right clicks on it
  Then the context menu shows up correctly
  When the user chooses the item 'Format Title...'
  Then the dialog 'X Axis Title' shows up correctly
  When the user switches to tab page 'Font'
  And the user chooses 'Candara' in list box 'Font'
  And the user chooses 'Bold Italic' in list box 'Style'
  And the user chooses '15' in the list box 'Size'
  And the user presses the push button 'Reset'
  Then all the changes given in the previous steps should be discarded
  When the user repeats the font, style, and size selection steps
  And the user presses the push button 'OK'
  Then the dialog 'X Axis Title' closes correctly
  When the user chooses the item via Main Menu - Format - Format Selection...
  Then the dialog 'X Axis Title' should show up correctly
  When the user presses the push button 'Cancel'
  Then the dialog 'X Axis Title' closes correctly

# Source: AOOTest-651_Writer_Chart_Title_Format_DLG_Transparency.html
Feature: Writer Chart Title Format Dialog Transparency

Scenario: Verify transparency settings in the Y Axis Title format dialog
Given New a Text Document;
And Create a chart with any type in the new created document;
When Chose item via Main Menu Insert Titles...
Then The dialog 'Titles' show up correctly;
When Input 'This case' in the input field 'Y axis'
And Press push button 'OK'
Then The dialog closed correctly;
When Pick up the new created title, and right click on it
Then The context menu show up correctly;
When Chose item 'Format Title...'
Then The dialog 'Y Axis Title' show up correctly;
When Chose tab page 'Area'
And Chose any item in the list box 'Fill' except 'none'
And Switch to tab page 'Transparency'
And Chose combo box 'Transparency'
Then The spin box after it should be enabled;
When Input 75% inside the spin box
And Press push button 'Reset'
Then The Combo box selection restore to 'No transparency';
When Chose 'Radial' in list box 'Type'
And Select '15%' in the list box 'Center X'
And Select '30%' in the list box 'Cewnt Y'
And Select '10%' in the list box 'Border'
And Select '50%' in the list box 'Start value'
And Select '0%' in the list box 'End value'
And Press push button 'OK'
Then The dialog 'Y Axis Title' closed correctly;
When Chose item via Main Menu Format Format Selection...
Then The Dialog 'Y Axis Title' should be show up correctly;
When Press push button 'Cancel'
Then The dialog 'Y Axis Title' closed correctly;
And Manual
And Importance:

# Source: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html
Feature: Writer Chart Title Format Dialog Font Effects

  Scenario: Verify Font Effects tab in Y Axis Title Format dialog
    Given a new text document is created
    And a chart with any type is created in the new document
    When the user chooses item via Main Menu - Insert - Titles
    Then the dialog 'Titles' shows up correctly
    When the user inputs 'This case' in the input field 'Y axis'
    And the user presses push button 'OK'
    Then the dialog closes correctly
    When the user picks up the new created title and right clicks on it
    Then the context menu shows up correctly
    When the user chooses item 'Format Title...'
    Then the dialog 'Y Axis Title' shows up correctly
    And the user switches to tab page 'Font Effects'
    And the user selects 'Yellow Green 3' in color picker 'Font Color'
    And the user selects 'Dash' in list box 'Overlining'
    Then the color picker 'Overline color' should be enabled
    When the user selects 'Pink 3' in color picker 'Overline Color'
    And the user selects 'Bold' in list box 'Strike through'
    And the user selects 'Long Dash' in the list box 'Underlining'
    Then the color picker 'Underline color' should be enabled
    When the user selects 'Purple' in the color picker 'Underline color'
    And the user presses push button 'Reset'
    Then all the modifications made were disabled
    When the user repeats the font effects modifications
    And the user presses push button 'OK'
    Then the dialog 'Y Axis Title' closes correctly
    When the user chooses item via Main Menu - Format - Format Selection...
    Then the dialog 'Y Axis Title' should show up correctly
    When the user presses push button 'Cancel'
    Then the dialog 'Y Axis Title' closes correctly

# Source: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html
Feature: Writer Chart Title Format Dialog Alignment

  Scenario: Verify alignment settings in chart title format dialog
    Given a new Text Document is created
    And a chart with any type is created in the new document
    When the item is chosen via Main Menu - Insert - Titles
    Then the dialog 'Titles' shows up correctly
    When 'This case' is input in the input field 'X axis' in Secondary Axes
    And the push button 'OK' is pressed
    Then the dialog closes correctly
    When the new created title is picked up and right-clicked
    Then the context menu shows up correctly
    When the item 'Format Title...' is chosen
    Then the dialog 'Secondary X Axis Title' shows up correctly
    When the tab page 'Alignment' is switched to
    And '135' is input in the spin box 'Degrees'
    And the push button 'Reset' is pressed
    Then the modification in step 9 is dropped
    When the check box 'Vertically stacked' is checked
    And the push button 'OK' is pressed
    Then the dialog 'Secondary X Axis Title' closes correctly
    When the item is chosen via Main Menu - Format - Format Selection...
    Then the dialog 'Secondary X Axis Title' shows up correctly
    When the push button 'Cancel' is pressed
    Then the dialog 'Secondary X Axis Title' closes correctly

# Source: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html
Feature: Writer Chart Title Format Dialog Area

Scenario: Verify chart title area formatting dialog options
  Given New a Text Document
  And Create a chart with any type in the new created document
  When Chose item via Main Menu-)Insert-)Titles...
  Then The dialog 'Titles' show up correctly
  When Input 'This case' in the input field 'SubTitle'
  And Press push button 'OK'
  Then The dialog closed correctly
  When Pick up the new created title, and right click on it
  Then The context menu show up correctly
  When Chose item 'Format Title...'
  Then The dialog 'Subtitle' show up correctly
  When switch to tab page 'Area'
  And Chose 'Color' in the list box in group 'Fill'
  Then A color picker of area show up correctly
  When Chose 'Yellow Green 3' in color picker
  And Press push button 'Reset'
  Then The list box restore to 'none'
  When Chose 'Hatching' in the list box in group 'Fill'
  Then The hatching list box show up correctly
  When Select item 'Blue crossed 45 degrees'
  And Check the check box 'Background color'
  Then the color picker below the check box was enabled
  When select 'Turquoise 2' in the color picker
  And Press push button 'OK'
  Then The dialog 'Subtitle' closed correctly
  When Chose item via Main Menu-)Format-)Format Selection...
  Then The Dialog 'Subtitle'' should be show up correctly
  When Press push button 'Cancel'
  Then The dialog 'Subtitle' closed correctly
  And Manual
  And Importance:

