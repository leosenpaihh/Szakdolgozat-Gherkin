# Csoport: 24
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1824_Animation-Emphasis-Basic-Contrasting_Color_Effect.html
# Teszt: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html
# Teszt: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
# Teszt: AOOTest-692_Copy_row_to_another_table.html
# Teszt: AOOTest-676_Apply_Numbering_from_menu.html
# Teszt: AOOTest-387_Data_-_Validity_-_Criteria_-Time.html

Feature: Validate Apache OpenOffice Features

  Scenario: Check OOXML support with Contrasting Color Basic Emphasis Animation Effect
    Given I have an apache.org account to get the sample document
    When I open the sample document FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx in MS PowerPoint 2007
    Then I should be able to play it by main menu (or press F5) and see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Data Subtotals Options Sort - Do not sort
    Given I launch the application
    When I create a new spreadsheet document
    And I insert the following data for subtotals: 
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic  |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | CS    | 10   | 3  | B Kevin   |
    When I select the cell range that I want to calculate subtotals for
    Then the contents in the first row will be regarded as column labels
    When I click 'Data - Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select a column label to group the data in the 'Group by' combo box
    And I select a check box of the column labels which contains numbers to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Sum' in the 'Use function' box
    And I shift to tab page 'Options'
    Then the tab page 'Options' appears
    When I uncheck the check box 'pre-sort area according to groups'
    Then all items below label 'Sort' are disabled
    When I click the 'OK' button
    Then the subtotal result is displayed correctly
    And the data is only grouped, not sorted

  Scenario: Create Index of Tables
    Given I create a new SW
    When I insert a table, change its name to tb1, and add caption c_tb1
    And I insert other tables with different names and captions
    Then several tables are inserted
    When I select menu Insert - Indexes and Tables - Indexes and Tables...
    Then the Indexes and Tables dialog pops up
    When I input a title and select Index of Tables from Type combo box
    Then Create from section is changed
    When I select References from Display and click OK
    Then Index of Tables is inserted
    When I repeat the insertion of Index of Tables
    Then Index of Tables is inserted repeatedly

  Scenario: Copy row to another table
    Given I create a new Text Document
    When I create a table, input some data in cells, and format the table
    And I select row(s) and copy them
    And I insert another table with fewer columns, select a cell, and paste
    Then the data is pasted from the cell and the data beyond the second column is lost
    And the table does not add a column for them
    When I use Undo/Redo
    Then it is successful

  Scenario: Apply Numbering from menu
    Given I create a new Text Document
    When I input some paragraphs
    And I move the cursor in one paragraph and select menu Format - Bullets and Numbering in Numbering type tab
    Then the Numbering style is applied to the paragraph
    When I reopen the Bullets and Numbering dialog and select another style
    And I click OK
    Then the new Numbering style is applied to the paragraph
    When I select multiple paragraphs and apply Numbering
    Then the Numbering style is applied to the paragraphs
    And I apply different Numbering to other paragraphs
    Then the Numbering styles are applied to those paragraphs

  Scenario: Test Data Validity Criteria for Time
    Given I create a new spreadsheet, select a cell range, and click menu 'Data - Validity', then select Criteria tab
    When I select 'Time' from 'Allow'
    And I select 'Error Alert' tab, check 'Show error message when invalid values are entered' and input messages in 'Error message', then click OK
    When I input '27:00' in the range and press 'Enter'
    Then no message dialog is displayed
    When I input '21:00' in the range and press 'Enter'
    Then no message dialog is displayed
    When I input 1.125 in the range and press 'Enter'
    Then no message dialog is displayed
    When I input 0.875 in the range and press 'Enter'
    Then no message dialog is displayed
    When I input '03:00:01' in the range and press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the time I input in step 8 is not accepted
    When I input '20:59:59' in the range and press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the time I input in step 10 is not accepted
    When I input 1.126 in the range and press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the number I input in step 12 is not accepted
    When I input 0.874 in the range and press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the number I input in step 14 is not accepted
    When I input letters in the range and press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the letters I input in step 16 are not accepted
    When I input 24:00 in the range and press 'Enter'
    Then no message dialog is displayed
    When I input 12:00 in the range and press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the time I input in step 19 is not accepted
