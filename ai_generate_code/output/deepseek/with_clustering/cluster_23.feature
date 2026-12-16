# Cluster: 23
# AI: DEEPSEEK
# Tesztesetek száma: 6

Feature: Writer Chart Title Format Dialog

  Background:
    Given a new Text Document is created
    And a chart with any type is created in the document

  Scenario Outline: Verify Title Format dialog tabs
    Given the "Titles" dialog is opened via Insert - Titles
    And "<value>" is entered in the input field "<field>"
    And the "Titles" dialog is closed by pressing OK
    When the newly created title is right-clicked
    And "Format Title..." is chosen from the context menu
    Then the "<title_dialog>" dialog appears
    And the "<tab>" tab page is opened

    Examples:
      | field      | value     | title_dialog           | tab          |
      | Title      | This case | Main Title             | Borders      |
      | X axis     | This case | X Axis Title           | Font         |
      | Y axis     | This case | Y Axis Title           | Transparency |
      | Y axis     | This case | Y Axis Title           | Font Effects |
      | X axis     | This case | Secondary X Axis Title | Alignment    |
      | SubTitle   | This case | Subtitle               | Area         |

  Scenario: Discard border style changes in Main Title dialog
    Given the "Titles" dialog is opened via Insert - Titles
    And "This case" is entered in the input field "Title"
    And the "Titles" dialog is closed by pressing OK
    When the newly created title is right-clicked
    And "Format Title..." is chosen from the context menu
    And the "Borders" tab page is opened
    And "2 dots 1 dash" is chosen in the list box "Style"
    And "Yellow Green 3" is chosen in the color picker
    And "0.3" is entered in the spin box "Width"
    And "50%" is entered in the spin box "Transparency"
    And the Reset button is pressed
    Then all changes from steps 5-8 are discarded
    When steps 8-12 are repeated
    And the OK button is pressed
    Then the "Main Title" dialog closes correctly
    When Format Selection... is chosen via Format menu
    Then the "Main Title" dialog appears correctly
    And pressing Cancel closes the "Main Title" dialog correctly

  Scenario: Discard font changes in X Axis Title dialog
    Given the "Titles" dialog is opened via Insert - Titles
    And "This case" is entered in the input field "X axis"
    And the "Titles" dialog is closed by pressing OK
    When the newly created title is right-clicked
    And "Format Title..." is chosen from the context menu
    And the "Font" tab page is opened
    And "Candara" is chosen in the list box "Font"
    And "Bold Italic" is chosen in the list box "Style"
    And "15" is chosen in the list box "Size"
    And the Reset button is pressed
    Then all changes from steps 9-11 are discarded
    When steps 9-11 are repeated
    And the OK button is pressed
    Then the "X Axis Title" dialog closes correctly
    When Format Selection... is chosen via Format menu
    Then the "X Axis Title" dialog appears correctly
    And pressing Cancel closes the "X Axis Title" dialog correctly

  Scenario: Reset and configure transparency in Y Axis Title dialog
    Given the "Titles" dialog is opened via Insert - Titles
    And "This case" is entered in the input field "Y axis"
    And the "Titles" dialog is closed by pressing OK
    When the newly created title is right-clicked
    And "Format Title..." is chosen from the context menu
    And the "Area" tab page is opened
    And any item except "none" is chosen in the list box "Fill"
    And the "Transparency" tab page is opened
    And the combo box "Transparency" is chosen
    Then the spin box after it is enabled
    When 75% is entered in the spin box
    And the Reset button is pressed
    Then the combo box selection restores to "No transparency"
    When "Radial" is chosen in the list box "Type"
    And "15%" is selected in the list box "Center X"
    And "30%" is selected in the list box "Center Y"
    And "10%" is selected in the list box "Border"
    And "50%" is selected in the list box "Start value"
    And "0%" is selected in the list box "End value"
    And the OK button is pressed
    Then the "Y Axis Title" dialog closes correctly
    When Format Selection... is chosen via Format menu
    Then the "Y Axis Title" dialog appears correctly
    And pressing Cancel closes the "Y Axis Title" dialog correctly

  Scenario: Discard font effect changes in Y Axis Title dialog
    Given the "Titles" dialog is opened via Insert - Titles
    And "This case" is entered in the input field "Y axis"
    And the "Titles" dialog is closed by pressing OK
    When the newly created title is right-clicked
    And "Format Title..." is chosen from the context menu
    And the "Font Effects" tab page is opened
    And "Yellow Green 3" is selected in the color picker "Font Color"
    And "Dash" is selected in the list box "Overlining"
    Then the color picker "Overline color" is enabled
    When "Pink 3" is selected in the color picker "Overline Color"
    And "Bold" is selected in the list box "Strike through"
    And "Long Dash" is selected in the list box "Underlining"
    Then the color picker "Underline color" is enabled
    When "Purple" is selected in the color picker "Underline color"
    And the Reset button is pressed
    Then all modifications from steps 9-14 are disabled
    When steps 9-14 are repeated
    And the OK button is pressed
    Then the "Y Axis Title" dialog closes correctly
    When Format Selection... is chosen via Format menu
    Then the "Y Axis Title" dialog appears correctly
    And pressing Cancel closes the "Y Axis Title" dialog correctly

  Scenario: Reset and configure alignment in Secondary X Axis Title dialog
    Given the "Titles" dialog is opened via Insert - Titles
    And "This case" is entered in the input field "X axis" in Secondary Axes
    And the "Titles" dialog is closed by pressing OK
    When the newly created title is right-clicked
    And "Format Title..." is chosen from the context menu
    And the "Alignment" tab page is opened
    And "135" is entered in the spin box "Degrees"
    And the Reset button is pressed
    Then the modification from step 9 is dropped
    When the check box "Vertically stacked" is checked
    And the OK button is pressed
    Then the "Secondary X Axis Title" dialog closes correctly
    When Format Selection... is chosen via Format menu
    Then the "Secondary X Axis Title" dialog appears correctly
    And pressing Cancel closes the "Secondary X Axis Title" dialog correctly

  Scenario: Reset and configure area fill in Subtitle dialog
    Given the "Titles" dialog is opened via Insert - Titles
    And "This case" is entered in the input field "SubTitle"
    And the "Titles" dialog is closed by pressing OK
    When the newly created title is right-clicked
    And "Format Title..." is chosen from the context menu
    And the "Area" tab page is opened
    And "Color" is chosen in the list box in group "Fill"
    Then a color picker of area appears correctly
    When "Yellow Green 3" is chosen in the color picker
    And the Reset button is pressed
    Then the list box restores to "none"
    When "Hatching" is chosen in the list box in group "Fill"
    Then the hatching list box appears correctly
    When item "Blue crossed 45 degrees" is selected
    And the check box "Background color" is checked
    Then the color picker below the check box is enabled
    When "Turquoise 2" is selected in the color picker
    And the OK button is pressed
    Then the "Subtitle" dialog closes correctly
    When Format Selection... is chosen via Format menu
    Then the "Subtitle" dialog appears correctly
    And pressing Cancel closes the "Subtitle" dialog correctly