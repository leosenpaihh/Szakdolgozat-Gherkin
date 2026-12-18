# Csoport: 174
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-257_Drag_and_move_data_from_row_column_header_bar_-_conditional_formatting_not_lost.html
# Teszt: AOOTest-2000_Animation-Extrance-Fly_In_From_Left_Effect.html
# Teszt: AOOTest-1899_Comments_hyperlink.html
# Teszt: AOOTest-69_TOCSettings-BuiltInFormat-Fancy.html
# Teszt: AOOTest-707_Number_Format.html
# Teszt: AOOTest-1827_Column_right.html
# Teszt: AOOTest-256_Drag_and_move_data_from_row_column_header_bar_-_Comments_not_lost.html

Feature: Data and Formatting Operations

Scenario: AOOTest-257 Drag and move data with conditional formatting
  Given a new SC document is created
  When I input data into cells
  And I create customized styles via Layout and Style List
  And I apply different conditional formatting styles to data
  Then conditional formatting works correctly
  When I drag and move rows or columns inside the applied conditional formatting range
  Then the selected rows or columns are moved to the position correctly
  When I drag and move rows or columns outside the applied conditional formatting range
  Then the selected rows or columns are moved to the position correctly

Scenario: AOOTest-2000 Animation Fly In From Left Effect
  Given a sample document FFCMS2007FFCSD_Animation_Fly0020.pptx is opened in MS PowerPoint 2007
  When I open the document in AOO
  Then it opens successfully
  When I play the presentation
  Then it displays the same animation effect in AOO Impress as in MS PowerPoint

Scenario: AOOTest-1899 Comments hyperlink
  Given a sample document with comments and hyperlinks is opened in MS Word 2007
  When I open it in AOO
  Then it opens successfully
  And the comments display the same in AOO Writer as in MS Word

Scenario: AOOTest-69 TOC Settings Built-in Fancy Format
  Given a TOC exists in the document
  When I compare the TOC with the MS Word 2003 version
  Then the TOC in AOO looks the same as in MS Word 2003
  And Ctrl+Click on a TOC entry jumps to the corresponding content
  When I update the TOC
  Then the TOC remains the same after the update

Scenario: AOOTest-707 Number Format
  Given a new text document with a table containing numbers
  When I open the Table Number Format dialog
  And I change category to Number
  And I set Decimal places to 5 and Leading zeroes to 4
  And I select Negative numbers red and Thousands separator
  And I click OK
  Then the cell format updates correctly
  When I copy and paste the cell to another table cell
  Then the format is kept
  When I perform Undo and Redo operations
  Then the operations are successful

Scenario: AOOTest-1827 Underline style
  Given a sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened in MS Word 2007
  When I open it in AOO
  Then it opens successfully
  And the character styles display the same in AOO Writer as in MS Word

Scenario: AOOTest-256 Drag and move data with Comments
  Given a new SC document is created with comments in cells
  When I drag and move a row or column with comments to another position
  Then the row or column is moved correctly
  And Undo and Redo operations work for the move
  When I drag and move multiple rows or columns with comments to another position
  Then the rows or columns are moved correctly
  And Undo and Redo operations work for the move
