# Csoport: 24
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1824_Animation-Emphasis-Basic-Contrasting_Color_Effect.html
# Teszt: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html
# Teszt: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
# Teszt: AOOTest-692_Copy_row_to_another_table.html
# Teszt: AOOTest-676_Apply_Numbering_from_menu.html
# Teszt: AOOTest-387_Data_-_Validity_-_Criteria_-Time.html

Feature: Animation Emphasis Basic Contrasting Color Effect
  Scenario: Open and verify contrasting color emphasis animation in AOO and MS PowerPoint
    Given a sample document "FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx" from the OOXML MS PowerPoint 2007 animation emphasis test data
    When the document is opened in AOO
    Then it can be opened successfully
    When the document is played by main menu or by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: Data Subtotals Options Sort Do Not Sort
  Scenario: Apply subtotals without pre-sorting data by groups
    Given a new spreadsheet document with data for subtotals:
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | B Elle    |
      | BS    | 20   | 6   | C Sweet   |
      | BS    | 20   | 2   | A Chcomic |
      | CS    | 30   | 5   | A Ally    |
      | MS    | 10   | 1   | A Joker   |
      | CS    | 10   | 3   | B Kevin   |
    When the cell range to calculate subtotals for is selected so that the first row contents are regarded as column labels
    And Data - Subtotals is clicked
    Then the Subtotal dialog appears on the 1st Group tab page with the Group by combo box using the first column label as its default value
    When a column label is selected in the Group by combo box
    And a checkbox of the numeric column label is selected in the Calculate subtotals for box
    And Sum is selected in the Use function box
    And the Options tab page is selected
    Then the Options tab page appears
    When the checkbox pre-sort area according to groups is unchecked
    Then all items below the Sort label are disabled
    When the OK button is clicked
    Then the subtotal result is displayed correctly and the data is only grouped and not sorted

Feature: TOC Type Index of Tables
  Scenario: Insert multiple Index of Tables with captions
    Given a new text document
    When a table is inserted, renamed to tb1, and a caption c_tb1 is added
    And other tables are inserted with different names and caption contents such as tb2 and c_tb2
    Then several tables are inserted
    When Insert - Indexes and Tables - Indexes and Tables is selected on the Index/Table tab
    Then the Indexes and Tables dialog pops up
    When a title is entered and Index of Tables is selected from the Type combo box
    Then Create from section is changed
    When References is selected from Display and OK is clicked
    Then an Index of Tables is inserted
    When the insertion of an Index of Tables is repeated multiple times
    Then an Index of Tables is inserted each time
    And the test is marked as Manual with Importance noted

Feature: Copy Row to Another Table
  Scenario: Copy and paste rows into a narrower table
    Given a new text document
    When a table is created with data entered in cells and the table is formatted
    And row or rows are selected and copied
    And another table is inserted with fewer columns than the first, a cell is selected, and pasted
    Then the data is pasted from the cell, the data beyond the second column are lost, and the table does not add columns for them
    When Undo and Redo are performed
    Then they succeed
    And the test is marked as Manual with Importance noted

Feature: Apply Numbering from Menu
  Scenario: Apply and change numbering styles from the menu
    Given a new text document
    When some paragraphs are input
    And the cursor is moved into one paragraph and Format - Bullets and Numbering is selected on the Numbering type tab
    Then the numbering style is applied to the paragraph
    When the Bullets and Numbering dialog is reopened, another style is selected, and OK is clicked
    Then the new numbering style is applied to the paragraph
    When multiple paragraphs are selected and numbering is applied
    Then the numbering style is applied to the paragraphs
    When different numbering is applied to other paragraphs
    Then the numbering styles are applied to the paragraphs
    And the test is marked as Manual with Importance noted

Feature: Data Validity Criteria Time
  Scenario: Validate time entries against a Time validity criterion
    Given a new spreadsheet document with a cell range selected and Data - Validity opened on the Criteria tab
    When Time is selected from Allow
    And the Error Alert tab is selected, Show error message when invalid values are entered is checked, error messages are entered, and OK is clicked
    Then the Validity dialog is closed
    When '27:00' is entered in the range and Enter is pressed
    Then no message dialog appears
    When '21:00' is entered in the range and Enter is pressed
    Then no message dialog appears
    When 1.125 is entered in the range and Enter is pressed
    Then no message dialog appears
    When 0.875 is entered in the range and Enter is pressed
    Then no message dialog appears
    When '03:00:01' is entered in the range and Enter is pressed
    Then a stop message dialog appears
    When Enter is pressed
    Then the time input is not accepted
    When '20:59:59' is entered in the range and Enter is pressed
    Then a stop message dialog appears
    When Enter is pressed
    Then the time input is not accepted
    When 1.126 is entered in the range and Enter is pressed
    Then a stop message dialog appears
    When Enter is pressed
    Then the number input is not accepted
    When 0.874 is entered in the range and Enter is pressed
    Then a stop message dialog appears
    When Enter is pressed
    Then the number input is not accepted
    When letters are entered in the range and Enter is pressed
    Then a stop message dialog appears
    When Enter is pressed
    Then the letters input is not accepted
    When 24:00 is entered in the range and Enter is pressed
    Then no message dialog appears
    When 12:00 is entered in the range and Enter is pressed
    Then a stop message dialog appears
    When Enter is pressed
    Then the time input is not accepted
    And the test is marked as Manual with Importance noted
