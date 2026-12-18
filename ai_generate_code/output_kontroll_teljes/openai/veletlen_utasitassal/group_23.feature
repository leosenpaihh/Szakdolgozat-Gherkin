# Csoport: 23
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-627_AutoText_-_Save_autotext_as_ODT.html
# Teszt: AOOTest-638_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-365_Data-Subtotals_Label-Subtotal_on_one_column_not_the_used_for_Group_by.html
# Teszt: AOOTest-2015_Form_TextFormField.html
# Teszt: AOOTest-753_CoreFunctionFilter-Auto_Filter-Standard_Filter.html
# Teszt: AOOTest-1815_Underline_color.html

Feature: Auto Text and Chart Functionalities

  Background:
    Given I launch the application

  Scenario: Saving autotext as ODT
    When I create a Text Document
    And I select menu Edit->Auto Text... or press Ctrl+F3
    Then the Auto Text dialog pops up
    When I select an Autotext Entry and click "Auto Text->Edit"
    Then a new document with Auto text will be created in the main window
    When I edit the auto text and insert some shapes, graphic, OLE
    Then the Save as dialog pops up
    When I input a name and select ODT type and confirm
    Then the file is saved successfully

  Scenario: Cancelling chart wall modifications via context menu
    When I create a new Text Document
    And I go to the main menu and select Insert->Object->Chart to create a 2D chart
    Then the Chart Wall dialogue should pop out
    When I double click on the chart
    And I select any style from the line property dialogue
    Then the style should change according to my choice
    When I select a color from the color drop down combo box
    Then the border color should change according to my choice
    When I adjust the border width using the width drop down combo box
    Then the width of the border will increase or decrease accordingly
    When I set the value for transparency
    Then the border will disappear at 100% and become increasingly vague as the value increases
    When I click on the CANCEL button from the dialogue
    Then all selected styles will not apply to the chart
    When I click undo and redo from the edit menu
    Then undo and redo will work correctly

  Scenario: Subtotals for a single column
    Given I create a new spreadsheet document
    And I insert data for subtotals as follows: 
      | Level | Code | No. | Team Name |
      | 20    | 4    | B   | Elle      |
      | 20    | 6    | C   | Sweet     |
      | 20    | 2    | A   | Chcomic   |
      | 30    | 5    | A   | Ally      |
      | 10    | 1    | A   | Joker     |
      | 10    | 3    | B   | Kevin     |
    When I select the cell range that I want to calculate subtotals for
    And I click 'Data->Subtotals'
    Then the 'Subtotal' dialog appears
    And I select a column label in the 'Group by' combo box
    When I select a check box in the 'Calculate subtotals for' box
    And I select 'Sum' in the 'Use function' box
    And I click the OK button
    Then the subtotal result is displayed correctly
    And the labels for subtotal results are in the format {value} {Function}

  Scenario: Checking OOXML support for TextFormField
    Given I open the sample document FFCMS2007FFCSW_Comments_Macro.docx in MS Word 2007
    When I open it in AOO
    Then it can be opened successfully
    And the comments for macro display and usage in AOO is the same as in MS Word

  Scenario: Filtering functionality in spreadsheet
    Given I create a spreadsheet document
    When I input a list of numbers in a column with a label in the first cell
    And I select all of them
    And I click the menu 'Data->Filter->Auto Filter'
    Then a small icon button is added at the top right corner of the first cell
    When I click the icon button and select 'Standard Filter'
    Then the 'Standard Filter' dialog pops up
    When I set the filtering options and click OK
    Then the data should be arrayed as a customized sort

  Scenario: Checking OOXML support for underline color
    Given I open the sample document FFCMS2007FFCSW_CharacterStyle_underlineColor0000.docx in MS Word 2007
    When I open it in AOO
    Then it can be opened successfully
    And the character styles display the same in AOO as in MS Word
