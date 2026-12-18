# Csoport: 174
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-257_Drag_and_move_data_from_row_column_header_bar_-_conditional_formatting_not_lost.html
# Teszt: AOOTest-2000_Animation-Extrance-Fly_In_From_Left_Effect.html
# Teszt: AOOTest-1899_Comments_hyperlink.html
# Teszt: AOOTest-69_TOCSettings-BuiltInFormat-Fancy.html
# Teszt: AOOTest-707_Number_Format.html
# Teszt: AOOTest-1827_Column_right.html
# Teszt: AOOTest-256_Drag_and_move_data_from_row_column_header_bar_-_Comments_not_lost.html

Feature: AOOTest-257 Drag and move data from row column header bar - conditional formatting not lost
  Scenario: Drag and move rows or columns with conditional formatting
    Given Launch application and create a sc document
    Then SC document is created
    When Input data into cells
    And Click Layout-Style List and create some styles
    Then Verify all customize styles are created
    When Select the data in step2 and click Layout-Cell Formatting Conditions and apply different styles according to different conditions
    Then Verify conditional formatting work correctly
    When Drag and move several rows/columns with the format to the position inside the range which is applied the conditional formatting
    Then Verify the selected rows/columns are moved to the position correctly
    When Drag and move several rows/columns with the format to the position outside the range which is applied the conditional formatting
    Then Verify the selected rows/columns are moved to the position correctly

Feature: AOOTest-2000 Animation-Entrance-Fly In From Left Effect
  Scenario: Check OOXML MS PowerPoint support with feature Fly In From Left Effect Entrance Animation Effect in AOO
    Given Open the sample document FFCMS2007FFCSD_Animation_Fly0020.pptx from svn in MS PowerPoint 2007, Play it by main menu or press F5 and See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

Feature: AOOTest-1899 Comments hyperlink
  Scenario: Check OOXML MS Word support with feature Comments hyperlink in AOO
    Given Open the following sample documents from svn in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    When Check the comments for hyperlink in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

Feature: AOOTest-69 TOCSettings-BuiltInFormat-Fancy
  Scenario: Verify Built-in TOC styles have same looking with that in MS Word 2003 focusing on Fancy style
    Given Sample file is available
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then the TOC in AOO is same with that in MS Word 2003
    And the jump function work well, that is to say, Ctrl+Click on TOC entry can jump to corresponding main content
    When Update TOC
    Then TOC after update is same as before update

Feature: AOOTest-707 Number Format
  Scenario: Test number format in table cells
    Given New a Text Document
    When Create a table, input some Number in cells
    And Click Table-Number Format
    Then Number Format dialog pop up
    When Change Category to Number
    And In Options section, Change the Decimal places to 5 and Leading zeroes to 4
    And Check on Negative numbers red and Thousands separator
    And Click OK button
    Then Number Format dialog closed, the number in the cell should change the format as you setting in the dialog
    When Copy the cell Number then paste it to another table cell
    Then Paste successfully and the format should be kept
    When Undo/Redo
    Then Undo/Redo successfully

Feature: AOOTest-1827 Column right
  Scenario: Check OOXML MS Word support with feature Underline style in AOO
    Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

Feature: AOOTest-256 Drag and move data from row column header bar - Comments not lost
  Scenario: Drag and move rows or columns with comments
    Given Launch application and create a sc document
    Then SC document is created
    When Input data into cells
    And Select data and click Insert-Comments then input notes
    Then Comments are created
    When Drag and move a row/column with Comments to another position
    Then Verify the selected row/column is moved to the position correctly
    When Press Ctrl+Z or Click Edit-Undo
    Then Undo move row/column successfully
    When Press Ctrl+Y or Click Edit-Redo
    Then Redo move row/column successfully
    When Drag and move several rows/columns with Comments to another position
    Then Verify the selected rows/columns are moved to the position correctly
    When Press Ctrl+Z or Click Edit-Undo
    Then Undo move rows/columns successfully
    When Press Ctrl+Y or Click Edit-Redo
    Then Redo move rows/columns successfully
