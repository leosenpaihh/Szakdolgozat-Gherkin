# Cluster: 23
# AI: GEMINI
# Tesztesetek száma: 6

# Source: AOOTest-648_Writer_Chart_Title_Format_DLG_Borders.html
Feature: Writer Chart Title Format Borders

  Scenario: Validate chart title border formatting and reset functionality
    Given a new text document is created
    And a chart is created in the document
    When I select Insert then Titles from the main menu
    Then the Titles dialog is displayed
    When I enter "This case" in the Title input field
    And I press OK
    Then the Titles dialog is closed
    When I right click on the new title
    And I choose Format Title from the context menu
    Then the Main Title dialog is displayed
    When I switch to the Borders tab
    And I select 2 dots 1 dash in the Style list box
    And I select Yellow Green 3 in the color picker
    And I enter 0.3 in the Width spin box
    And I enter 50% in the Transparency spin box
    And I press Reset
    Then all changes made to the border settings are discarded
    When I select 2 dots 1 dash in the Style list box
    And I select Yellow Green 3 in the color picker
    And I enter 0.3 in the Width spin box
    And I enter 50% in the Transparency spin box
    And I press OK
    Then the Main Title dialog is closed
    When I select Layout then Format Selection from the main menu
    Then the Main Title dialog is displayed
    When I press Cancel
    Then the Main Title dialog is closed

# Source: AOOTest-649_Writer_Chart_Title_Format_DLG_Font.html
Feature: Writer Chart Title Format Font Dialog

  Scenario: Verify Font formatting reset and application for Chart Title
    Given I create a new Text Document
    And I create a chart in the document
    When I choose "Insert" then "Titles" from the main menu
    Then the "Titles" dialog shows up
    When I input "This case" in the "X axis" field
    And I press "OK"
    Then the dialog closes
    When I right click on the new title
    Then the context menu shows up
    When I choose "Format Title..."
    Then the "X Axis Title" dialog shows up
    When I switch to the "Font" tab
    And I choose "Candara" in "Font"
    And I choose "Bold Italic" in "Style"
    And I choose "15" in "Size"
    And I press "Reset"
    Then the changes to Font, Style, and Size are discarded
    When I choose "Candara" in "Font"
    And I choose "Bold Italic" in "Style"
    And I choose "15" in "Size"
    And I press "OK"
    Then the "X Axis Title" dialog closes
    When I choose "Format" then "Format Selection..." from the main menu
    Then the "X Axis Title" dialog shows up
    When I press "Cancel"
    Then the "X Axis Title" dialog closes

# Source: AOOTest-651_Writer_Chart_Title_Format_DLG_Transparency.html
Feature: Writer Chart Title Format Transparency

  Scenario: Verify transparency settings for chart title in Writer
    Given a new text document is created
    And a chart is created in the document
    When I choose "Insert" then "Titles" from the main menu
    Then the "Titles" dialog is shown
    When I input "This case" in the "Y axis" field
    And I press "OK"
    Then the dialog is closed
    When I right click on the new title
    Then the context menu is shown
    When I choose "Format Title..."
    Then the "Y Axis Title" dialog is shown
    When I choose the "Area" tab
    And I select a fill type other than "none"
    And I choose the "Transparency" tab
    And I choose "Transparency" from the combo box
    Then the transparency spin box is enabled
    When I input "75%" into the spin box
    And I press "Reset"
    Then the combo box selection restores to "No transparency"
    When I select "Radial" in the "Type" list box
    And I select "15%" in the "Center X" list box
    And I select "30%" in the "Center Y" list box
    And I select "10%" in the "Border" list box
    And I select "50%" in the "Start value" list box
    And I select "0%" in the "End value" list box
    And I press "OK"
    Then the "Y Axis Title" dialog is closed
    When I choose "Format" then "Format Selection..." from the main menu
    Then the "Y Axis Title" dialog is shown
    When I press "Cancel"
    Then the "Y Axis Title" dialog is closed

# Source: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html
Feature: Writer Chart Title Format Dialog Font Effects

  Scenario: Verify Font Effects formatting in Chart Title dialog
    Given a new text document is created
    And a chart is created in the document
    When I choose Insert, Titles from the menu
    Then the Titles dialog shows up correctly
    When I input "This case" in the Y axis field
    And I press OK
    Then the dialog closes correctly
    When I right click on the new title
    And I choose Format Title
    Then the Y Axis Title dialog shows up correctly
    When I switch to the Font Effects tab
    And I select "Yellow Green 3" in Font Color
    And I select "Dash" in Overlining
    Then the Overline color picker should be enabled
    When I select "Pink 3" in Overline Color
    And I select "Bold" in Strike through
    And I select "Long Dash" in Underlining
    Then the Underline color picker should be enabled
    When I select "Purple" in Underline color
    And I press Reset
    Then all modifications are disabled
    When I select "Yellow Green 3" in Font Color
    And I select "Dash" in Overlining
    And I select "Pink 3" in Overline Color
    And I select "Bold" in Strike through
    And I select "Long Dash" in Underlining
    And I select "Purple" in Underline color
    And I press OK
    Then the Y Axis Title dialog closes correctly
    When I choose Format, Format Selection from the menu
    Then the Y Axis Title dialog shows up correctly
    When I press Cancel
    Then the Y Axis Title dialog closes correctly

# Source: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html
Feature: Writer Chart Title Format Dialog Alignment

  Scenario: Verify alignment settings in the Secondary X Axis Title dialog
    Given a new text document
    And a chart is created in the document
    When the user navigates to Insert then Titles
    Then the Titles dialog appears
    And the user inputs "This case" in the X axis field in Secondary Axes
    And the user presses the OK button
    And the dialog closes
    When the user selects the new title and right clicks on it
    And the user selects Format Title
    Then the Secondary X Axis Title dialog appears
    When the user switches to the Alignment tab
    And the user inputs "135" in the Degrees spin box
    And the user presses the Reset button
    Then the modification to the Degrees spin box is dropped
    When the user checks the Vertically stacked checkbox
    And the user presses the OK button
    Then the Secondary X Axis Title dialog closes
    When the user navigates to Format then Format Selection
    Then the Secondary X Axis Title dialog appears
    When the user presses the Cancel button
    Then the Secondary X Axis Title dialog closes

# Source: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html
Feature: Writer Chart Title Format Area

  Scenario: Verify Subtitle formatting in Writer Chart
    Given a new text document is created
    And a chart is created in the document
    When I select Insert from the Main Menu and select Titles
    Then the Titles dialog shows up correctly
    When I input "This case" in the SubTitle field
    And I press the OK button
    Then the dialog closes correctly
    When I right click on the new title
    Then the context menu shows up correctly
    When I select Format Title from the context menu
    Then the Subtitle dialog shows up correctly
    When I switch to the Area tab
    And I choose Color in the Fill list box
    Then a color picker for area shows up correctly
    When I choose Yellow Green 3 in the color picker
    And I press the Reset button
    Then the list box restores to none
    When I choose Hatching in the Fill list box
    Then the hatching list box shows up correctly
    When I select Blue crossed 45 degrees
    And I check the Background color check box
    Then the color picker below the check box is enabled
    When I select Turquoise 2 in the color picker
    And I press the OK button
    Then the Subtitle dialog closes correctly
    When I select Format from the Main Menu and select Format Selection
    Then the Subtitle dialog shows up correctly
    When I press the Cancel button
    Then the Subtitle dialog closes correctly

