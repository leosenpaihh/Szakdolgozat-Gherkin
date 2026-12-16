# Cluster: 23
# AI: OPENAI
# Tesztesetek száma: 6

# Source: AOOTest-648_Writer_Chart_Title_Format_DLG_Borders.html
Feature: Chart Title Formatting

  Background:
    Given a user has created a new text document
    And a chart is created in the document

  Scenario: Format the title of the chart
    When the user selects "Insert" from the Main Menu and chooses "Titles"
    Then the dialog "Titles" should show up correctly

    When the user inputs "This case" in the input field "Title"
    And presses the button "OK"
    Then the dialog should close correctly

    When the user right clicks on the new title
    Then the context menu should show up correctly

    When the user chooses "Format Title..." from the context menu
    Then the dialog "Main Title" should show up correctly

    When the user switches to the tab page "Borders"
    And chooses "2 dots 1 dash" in the list box "Style"
    And chooses "Yellow Green 3" in the color picker
    And inputs "0.3" in the spin box "Width"
    And inputs "50%" in the spin box "Transparency"
    And presses the button "Reset"
    Then all the changes made should be discarded

    When the user repeats the last steps
    And presses the button "OK"
    Then the dialog "Main Title" should close correctly

    When the user selects "Layout" from the Main Menu and chooses "Format Selection..."
    Then the dialog "Main Title" should show up correctly

    When the user presses the button "Cancel"
    Then the dialog "Main Title" should close correctly

# Source: AOOTest-649_Writer_Chart_Title_Format_DLG_Font.html
Feature: Title formatting in chart documents

  Background:
    Given a new text document is created
    And a chart of any type is created in the document

  Scenario: Format X Axis Title
    When the user chooses item via Main Menu - Insert - Titles
    Then the dialog 'Titles' shows up correctly
    When the user inputs 'This case' in the input field 'X axis'
    And the user presses push button 'OK'
    Then the dialog closes correctly
    When the user picks up the new created title and right clicks on it
    Then the context menu shows up correctly
    When the user chooses item 'Format Title...'
    Then the dialog 'X Axis Title' shows up correctly
    When the user switches to tab page 'Font'
    When the user chooses 'Candara' in list box 'Font'
    When the user chooses 'Bold Italic' in list box 'Style'
    When the user chooses '15' in the list box 'Size'
    When the user presses push button 'Reset'
    Then all the changes given in previous steps should be discarded
    When the user repeats the previous steps
    When the user presses push button 'OK'
    Then the dialog 'X Axis Title' closes correctly
    When the user chooses item via Main Menu - Format - Format Selection
    Then the dialog 'X Axis Title' should show up correctly
    When the user presses push button 'Cancel'
    Then the dialog 'X Axis Title' closes correctly

# Source: AOOTest-651_Writer_Chart_Title_Format_DLG_Transparency.html
Feature: Chart Title Format Transparency

  Background:
    Given a new text document is created

  Scenario: Format Y Axis Title with Transparency
    When a chart is created in the document
    And the item "Titles" is chosen via Main Menu "Insert"
    Then the dialog "Titles" should show up correctly
    When "This case" is input in the input field "Y axis"
    And the push button "OK" is pressed
    Then the dialog should close correctly
    When the new title is picked up and right clicked on
    Then the context menu should show up correctly
    When the item "Format Title..." is chosen
    Then the dialog "Y Axis Title" should show up correctly
    When the tab page "Area" is chosen
    And any item in the list box "Fill" except "none" is chosen
    When the tab page "Transparency" is switched to
    Then the combo box "Transparency" should be enabled
    When "75%" is input inside the spin box
    And the push button "Reset" is pressed
    Then the combo box selection should restore to "No transparency"
    When "Radial" is chosen in the list box "Type"
    And "15%" is selected in the list box "Center X"
    And "30%" is selected in the list box "Center Y"
    And "10%" is selected in the list box "Border"
    And "50%" is selected in the list box "Start value"
    And "0%" is selected in the list box "End value"
    When the push button "OK" is pressed
    Then the dialog "Y Axis Title" should close correctly
    When the item "Format Selection..." is chosen via Main Menu "Format"
    Then the dialog "Y Axis Title" should show up correctly
    When the push button "Cancel" is pressed
    Then the dialog "Y Axis Title" should close correctly

# Source: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html
Feature: Writer Chart Title Format

  Background:
    Given a text document is created
    And a chart is created in the new document

  Scenario: Formatting the Y Axis Title
    When the user chooses the item via Main Menu -> Insert -> Titles
    Then the dialog 'Titles' shows up correctly
    When the user inputs 'This case' in the input field 'Y axis'
    When the user presses push button 'OK'
    Then the dialog closes correctly
    When the user picks up the newly created title and right clicks on it
    Then the context menu shows up correctly
    When the user chooses item 'Format Title...'
    Then the dialog 'Y Axis Title' shows up correctly
    When the user switches to tab page 'Font Effects'
    When the user selects 'Yellow Green 3' in color picker 'Font Color'
    When the user selects 'Dash' in list box 'Overlining'
    Then the color picker 'Overline color' should be enabled
    When the user selects 'Pink 3' in color picker 'Overline Color'
    When the user selects 'Bold' in list box 'Strike through'
    When the user selects 'Long Dash' in the list box 'Underlining'
    Then the color picker 'Underline color' should be enabled
    When the user selects 'Purple' in color picker 'Underline color'
    When the user presses push button 'Reset'
    Then all modifications in steps 9-14 are disabled
    When the user repeats steps 9-14
    When the user presses push button 'OK'
    Then the dialog 'Y Axis Title' closes correctly
    When the user chooses item via Main Menu -> Format -> Format Selection
    Then the dialog 'Y Axis Title' shows up correctly
    When the user presses push button 'Cancel'
    Then the dialog 'Y Axis Title' closes correctly

# Source: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html
Feature: Chart Title Formatting in Writer

  Background:
    Given a new text document is created

  Scenario: Format chart title alignment
    When I create a chart with any type in the new document
    Then the dialog "Titles" should show up correctly
    And I input "This case" in the input field "X axis" in Secondary Axes
    And I press the push button "OK"
    Then the dialog should close correctly
    And I pick up the newly created title and right click on it
    Then the context menu should show up correctly
    When I choose the item "Format Title..."
    Then the dialog "Secondary X Axis Title" should show up correctly
    When I switch to the tab page "Alignment"
    And I input "135" in the spin box "Degrees"
    And I press the push button "Reset"
    Then the modification in step 9 should be dropped
    And I check the check box "Vertically stacked"
    And I press the push button "OK"
    Then the dialog "Secondary X Axis Title" should close correctly
    When I choose the item via Main Menu "Format" "Format Selection..."
    Then the dialog "Secondary X Axis Title" should show up correctly
    And I press the push button "Cancel"
    Then the dialog "Secondary X Axis Title" should close correctly

# Source: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html
Feature: Writer Chart Title Format

  Background:
    Given a new text document has been created

  Scenario: Configure and format chart title
    When a chart of any type is created in the document
    And the user chooses "Titles..." from the main menu
    Then the dialog "Titles" should show up correctly
    When the user inputs "This case" in the input field "SubTitle"
    And the user presses the push button "OK"
    Then the dialog should close correctly
    When the user picks up the newly created title and right clicks on it
    Then the context menu should show up correctly
    When the user chooses "Format Title..."
    Then the dialog "Subtitle" should show up correctly
    When the user switches to the tab page "Area"
    When the user chooses "Color" in the list box in group "Fill"
    Then a color picker for area should show up correctly
    When the user chooses "Yellow Green 3" in the color picker
    And the user presses the push button "Reset"
    Then the list box should restore to "none"
    When the user chooses "Hatching" in the list box in group "Fill"
    Then the hatching list box should show up correctly
    When the user selects the item "Blue crossed 45 degrees"
    And the user checks the check box "Background color"
    Then the color picker below the check box should be enabled
    When the user selects "Turquoise 2" in the color picker
    And the user presses the push button "OK"
    Then the dialog "Subtitle" should close correctly
    When the user chooses "Format Selection..." from the main menu
    Then the dialog "Subtitle" should show up correctly
    When the user presses the push button "Cancel"
    Then the dialog "Subtitle" should close correctly

