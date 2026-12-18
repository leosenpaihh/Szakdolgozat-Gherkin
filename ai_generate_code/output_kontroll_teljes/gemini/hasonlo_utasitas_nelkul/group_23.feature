# Csoport: 23
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-648_Writer_Chart_Title_Format_DLG_Borders.html
# Teszt: AOOTest-649_Writer_Chart_Title_Format_DLG_Font.html
# Teszt: AOOTest-651_Writer_Chart_Title_Format_DLG_Transparency.html
# Teszt: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html
# Teszt: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html
# Teszt: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html

Feature: Writer Chart Title Formatting

  Background:
    Given a new text document is created
    And a chart is created in the document

  Scenario: AOOTest-648 Writer Chart Title Format Dialog Borders
    When I choose "Insert" then "Titles" from the Main Menu
    And I input "This case" in the "Title" field
    And I press "OK"
    And I right click on the new title and choose "Format Title..."
    And I switch to the "Borders" tab
    And I choose "2 dots 1 dash" in "Style"
    And I choose "Yellow Green 3" in the color picker
    And I input "0.3" in "Width"
    And I input "50%" in "Transparency"
    And I press "Reset"
    And I repeat the styling steps
    And I press "OK"
    And I choose "Layout" then "Format Selection..."
    Then the "Main Title" dialog should show up
    And I press "Cancel"

  Scenario: AOOTest-649 Writer Chart Title Format Dialog Font
    When I choose "Insert" then "Titles" from the Main Menu
    And I input "This case" in the "X axis" field
    And I press "OK"
    And I right click on the new title and choose "Format Title..."
    And I switch to the "Font" tab
    And I choose "Candara" in "Font"
    And I choose "Bold Italic" in "Style"
    And I choose "15" in "Size"
    And I press "Reset"
    And I repeat the font steps
    And I press "OK"
    And I choose "Format" then "Format Selection..."
    Then the "X Axis Title" dialog should show up
    And I press "Cancel"

  Scenario: AOOTest-651 Writer Chart Title Format Dialog Transparency
    When I choose "Insert" then "Titles" from the Main Menu
    And I input "This case" in the "Y axis" field
    And I press "OK"
    And I right click on the new title and choose "Format Title..."
    And I choose the "Area" tab
    And I choose an item in "Fill"
    And I switch to the "Transparency" tab
    And I choose "Transparency" combo box
    And I input "75%" in the spin box
    And I press "Reset"
    And I choose "Radial" in "Type"
    And I select "15%" in "Center X"
    And I select "30%" in "Cewnt Y"
    And I select "10%" in "Border"
    And I select "50%" in "Start value"
    And I select "0%" in "End value"
    And I press "OK"
    And I choose "Format" then "Format Selection..."
    Then the "Y Axis Title" dialog should show up
    And I press "Cancel"

  Scenario: AOOTest-650 Writer Chart Title Format Dialog Font Effects
    When I choose "Insert" then "Titles" from the Main Menu
    And I input "This case" in the "Y axis" field
    And I press "OK"
    And I right click on the new title and choose "Format Title..."
    And I switch to the "Font Effects" tab
    And I select "Yellow Green 3" in "Font Color"
    And I select "Dash" in "Overlining"
    And I select "Pink 3" in "Overline Color"
    And I select "Bold" in "Strike through"
    And I select "Long Dash" in "Underlining"
    And I select "Purple" in "Underline color"
    And I press "Reset"
    And I repeat the font effect steps
    And I press "OK"
    And I choose "Format" then "Format Selection..."
    Then the "Y Axis Title" dialog should show up
    And I press "Cancel"

  Scenario: AOOTest-646 Writer Chart Title Format Dialog Alignment
    When I choose "Insert" then "Titles" from the Main Menu
    And I input "This case" in the "X axis" field
    And I press "OK"
    And I right click on the new title and choose "Format Title..."
    And I switch to the "Alignment" tab
    And I input "135" in "Degrees"
    And I press "Reset"
    And I check "Vertically stacked"
    And I press "OK"
    And I choose "Format" then "Format Selection..."
    Then the "Secondary X Axis Title" dialog should show up
    And I press "Cancel"

  Scenario: AOOTest-647 Writer Chart Title Format Dialog Area
    When I choose "Insert" then "Titles" from the Main Menu
    And I input "This case" in the "SubTitle" field
    And I press "OK"
    And I right click on the new title and choose "Format Title..."
    And I switch to the "Area" tab
    And I choose "Color" in "Fill"
    And I choose "Yellow Green 3"
    And I press "Reset"
    And I choose "Hatching" in "Fill"
    And I select "Blue crossed 45 degrees"
    And I check "Background color"
    And I select "Turquoise 2"
    And I press "OK"
    And I choose "Format" then "Format Selection..."
    Then the "Subtitle" dialog should show up
    And I press "Cancel"
