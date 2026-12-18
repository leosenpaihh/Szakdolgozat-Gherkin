# Csoport: 23
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-627_AutoText_-_Save_autotext_as_ODT.html
# Teszt: AOOTest-638_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-365_Data-Subtotals_Label-Subtotal_on_one_column_not_the_used_for_Group_by.html
# Teszt: AOOTest-2015_Form_TextFormField.html
# Teszt: AOOTest-753_CoreFunctionFilter-Auto_Filter-Standard_Filter.html
# Teszt: AOOTest-1815_Underline_color.html

Feature: AutoText save as ODT

  Scenario: Save AutoText as ODT
    Given a Text Document is created
    When the user selects Edit - Auto Text or presses Ctrl+F3
    Then the Auto Text dialog pops up
    When the user selects an AutoText Entry and clicks Auto Text - Edit
    Then a new document with Auto text is created in the main window
    When the user edits auto text, such as inserting a shape, graphic, or OLE object
    Then the Save as dialog pops up
    When the user inputs a name, selects odt type, clicks OK, and reopens the file
    Then the file is saved successfully

Feature: Writer 2D Chart Chart Wall Borders Tab via Context Menu Cancel

  Scenario: Chart Wall Borders Tab cancel via context menu
    Given a new Text Document is created
    When the user selects Insert - Object - Chart and creates a 2D chart
    And the user double clicks on the chart to trigger the Chart Wall dialogue
    Then the Chart Wall dialogue pops out
    When the user selects any one style from the styles drop down combo box
    Then the style changes according to the choice
    When the user selects any color from the color drop down combo box
    Then the border color changes according to the choice
    When the user clicks the up/down arrow in the width drop down combo box to increase or reduce the border width
    Then the width of the border increases or reduces
    When the user sets the value for transparency to 0%, 35%, 50%, 75%, and 100%
    Then the border disappears at 100% and becomes increasingly vague as the value increases
    When the user repeats the style, color, width, and transparency steps several times
    And clicks the CANCEL button from the dialogue
    Then all selected styles are NOT applied to the chart
    When the user clicks undo and redo from the edit menu
    Then undo and redo work correctly

Feature: Data Subtotals label subtotal on one column not used for Group by

  Scenario: Subtotal on one column not used for Group by
    Given the application is launched
    And a new spreadsheet document is created
    And data for Subtotals is inserted with columns Level, Code, No., Team Name
    When the user selects the cell range to calculate subtotals for
    Then the contents in the first row are regarded as column labels
    When the user clicks Data - Subtotals
    Then the Subtotal dialog appears with the 1st Group tab active and the Group by combo box defaulting to the first column label
    When the user selects a column label in the Group by combo box to group the data
    And selects a check box of a numeric column label in the Calculate subtotals for box that is not the Group by column
    And selects the function Sum in the Use function box
    And clicks the OK button
    Then the subtotal result is displayed correctly
    And the labels format for each group is {value} {Function}

Feature: Form TextFormField OOXML support

  Scenario: Check OOXML support for TextFormField
    Given the sample document FFCMS2007FFCSW_Comments_Macro.docx is opened in MS Word 2007
    When the user opens it in AOO
    Then it can be opened successfully
    When the user checks the comments for macro in step 1 and step 2
    Then it displays and acts the same between MS Word and AOO Writer

Feature: CoreFunctionFilter Auto Filter Standard Filter

  Scenario: Apply Standard Filter via Auto Filter
    Given a spreadsheet document is created
    And a list of numbers is input in a column with a label in the first cell of the data range
    When the user selects all of them and clicks Data - Filter - Auto Filter
    Then a small icon button is added at the top right corner of the first cell of the list
    When the user clicks the icon button and selects Standard Filter in the popped list box
    Then the Standard Filter dialog pops up
    When the user sets the Filtering options and clicks OK
    Then the data is arrayed as customized sort

Feature: Underline color OOXML support

  Scenario: Check OOXML support for Underline color
    Given the sample document FFCMS2007FFCSW_CharacterStyle_underlineColor0000.docx is opened in MS Word 2007
    When the user opens it in AOO
    Then it can be opened successfully
    When the user checks the character styles in step 1 and step 2
    Then it displays the same between MS Word and AOO Writer
