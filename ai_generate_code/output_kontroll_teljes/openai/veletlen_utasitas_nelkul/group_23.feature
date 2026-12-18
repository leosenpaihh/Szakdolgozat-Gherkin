# Csoport: 23
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-627_AutoText_-_Save_autotext_as_ODT.html
# Teszt: AOOTest-638_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-365_Data-Subtotals_Label-Subtotal_on_one_column_not_the_used_for_Group_by.html
# Teszt: AOOTest-2015_Form_TextFormField.html
# Teszt: AOOTest-753_CoreFunctionFilter-Auto_Filter-Standard_Filter.html
# Teszt: AOOTest-1815_Underline_color.html

Feature: Auto Text Saving and Chart Formatting in Writer

  Scenario: Save autotext as ODT
    Given Create a Text Document
    When Select menu Edit-)Auto Text... or press Ctrl+F3
    Then Auto Text dialog pops up
    When Select an Autotext Entry and Click “Auto Text-)Edit”
    Then A new document with Auto text will be created in main window
    When Edit auto text, such as insert some shape, graphic, ole
    Then Save as dialog pops up
    When Input name and select odt type, ok, reopen the file
    Then Save successfully

  Scenario: Cancel Chart Wall changes via context menu
    Given New a Text Document
    When Go to main menu, select Insert-)Object-)Chart and create 2D chart
    Then Double click on the chart to trigger the Chart Wall dialogue
    And The Chart Wall dialogue should pop out
    When In the line property dialogue, select any one style from the styles drop down combo box
    Then In the blank area of the dialogue, verify the style should change according to the choice
    When In the color drop down combo box, select any color
    Then From the blank area below, verify the color the border should change according to the choice
    When In the width drop down combo box, click on the up/down arrow to increase/reduce the width for the border
    Then Verify the width of the border will increase or reduce
    When Set the value for transparency, such as 0%, 35%, 50%, 75% and 100%
    Then Verify the border will disappear when using 100%, and the border will become increasingly vague as the value increases
    When Repeat the step 4 to step 7 several times
    And Click on the CANCEL button from the dialogue
    Then Verify all selected styles will NOT apply to the chart
    When Click undo and redo from the edit menu
    Then Verify undo and redo work correctly

  Scenario: Subtotals label on a single column
    Given Launch application
    And Create a new spreadsheet document
    And Insert some data for Subtotals
    When Select the cell range that you want to calculate subtotals for
    Then The contents in the first row will be regarded as column labels
    When Click 'Data-) Subtotals'
    Then The 'Subtotal' dialog appears
    And The current tab page is '1st Group'
    And The combo box 'Group by' uses the first column label as its default value
    When In the 'Group by' combo box select a column label which will be used to group the data
    And In the 'Calculate subtotals for' box, select one checkbox of the column labels which contains numbers that you want to subtotal but not the column 'Group by'
    And In the 'Use function' box, select the function 'Sum'
    When Click 'OK' button
    Then The subtotal result is displayed correctly
    And Check the labels for subtotal results
    Then The labels' format for each group is {value} {Function}

  Scenario: Check OOXML support with Form(TextFormField)
    Given Open the sample document FFCMS2007FFCSW_Comments_Macro.docx in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    When Check the comments for macro in step 1 and step 2
    Then It displays and acts same between MS Word and AOO Writer

  Scenario: Auto Filter functionality in spreadsheet
    Given Create a spreadsheet document
    When Input a list of numbers in a column and a label in the first cell of the data range
    And Then select all of them
    When Click the menu 'Data-) Filter-) Auto Filter'
    Then A small icon button is added at the top right corner of the first cell of the list
    When Click the icon button and select 'Standard Filter' in the popped list box
    Then Pop up 'Standard Filter' dialog
    When Set the Filtering options then click OK button
    Then Data should be arrayed as customize sort

  Scenario: Check OOXML support with Underline color
    Given Open the sample document FFCMS2007FFCSW_CharacterStyle_underlineColor0000.docx in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    When Check the following character styles in step 1 and step 2
    Then It displays same between MS Word and AOO Writer
