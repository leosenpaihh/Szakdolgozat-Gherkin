# Csoport: 23
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-627_AutoText_-_Save_autotext_as_ODT.html
# Teszt: AOOTest-638_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-365_Data-Subtotals_Label-Subtotal_on_one_column_not_the_used_for_Group_by.html
# Teszt: AOOTest-2015_Form_TextFormField.html
# Teszt: AOOTest-753_CoreFunctionFilter-Auto_Filter-Standard_Filter.html
# Teszt: AOOTest-1815_Underline_color.html

Feature: AutoText Save as ODT
  Scenario: Save AutoText as ODT
    Given a new Text Document is created
    When the user selects Edit - Auto Text or presses Ctrl+F3
    Then the Auto Text dialog pops up
    When the user selects an AutoText entry and clicks Auto Text - Edit
    Then a new document with Auto text is created in the main window
    When the user edits the auto text such as inserting a shape, graphic, or OLE
    Then the Save as dialog pops up
    When the user inputs a name, selects the odt type, clicks OK, and reopens the file
    Then the file is saved successfully

Feature: Writer 2D Chart Chart Wall Borders Tab via Context Menu Cancel
  Scenario: Cancel border changes in Chart Wall dialog
    Given a new Text Document is created
    When the user selects Insert - Object - Chart and creates a 2D chart
    Then the chart is created
    When the user double clicks on the chart to trigger the Chart Wall dialogue
    Then the Chart Wall dialogue pops out
    When the user selects a style from the styles drop down combo box
    Then the style changes according to the choice in the blank area
    When the user selects a color from the color drop down combo box
    Then the border color changes according to the choice
    When the user clicks the up or down arrow in the width drop down combo box
    Then the width of the border increases or reduces
    When the user sets the transparency value such as 0%, 35%, 50%, 75%, and 100%
    Then the border disappears at 100% and becomes increasingly vague as the value increases
    When the user repeats the steps several times and clicks the CANCEL button
    Then all selected styles are NOT applied to the chart
    When the user clicks undo and redo from the edit menu
    Then undo and redo work correctly

Feature: Data Subtotals Label Subtotal on one column not the used for Group by
  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And data is inserted for Subtotals with columns Level, Code, No., Team Name and rows BS 20 4 B Elle, BS 20 6 C Sweet, BS 20 2 A Chcomic, CS 30 5 A Ally, MS 10 1 A Joker, CS 10 3 B Kevin
  Scenario: Calculate subtotals grouped by a column not used for subtotal
    When the user selects the cell range to calculate subtotals for
    And clicks Data - Subtotals
    Then the Subtotal dialog appears with the current tab page 1st Group and the Group by combo box using the first column label as default
    When the user selects a column label in the Group by combo box
    And selects one check box of the column labels containing numbers but not the Group by column in the Calculate subtotals for box
    And selects the function Sum in the Use function box
    And clicks OK
    Then the subtotal result is displayed correctly
    And the labels format for each group is {value} {Function}

Feature: Form TextFormField OOXML support
  Scenario: Open and verify TextFormField in OOXML sample document
    Given the sample document FFCMS2007FFCSW_Comments_Macro.docx is opened in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    And the comments for macro display and act the same between MS Word and AOO Writer

Feature: CoreFunctionFilter Auto Filter Standard Filter
  Scenario: Apply Standard Filter via Auto Filter
    Given a spreadsheet document is created
    And a list of numbers is input in a column with a label in the first cell of the data range and all of them are selected
    When the user clicks Data - Filter - Auto Filter
    Then a small icon button is added at the top right corner of the first cell of the list
    When the user clicks the icon button and selects Standard Filter in the popped list box
    Then the Standard Filter dialog pops up
    When the user sets the Filtering options and clicks OK
    Then the data is arrayed as customized sort

Feature: Underline color OOXML support
  Scenario: Open and verify Underline color in OOXML sample document
    Given the sample document FFCMS2007FFCSW_CharacterStyle_underlineColor0000.docx is opened in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    And the character styles display the same between MS Word and AOO Writer
