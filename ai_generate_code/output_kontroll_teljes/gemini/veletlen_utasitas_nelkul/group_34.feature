# Csoport: 34
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-654_Default_jumping_TOC--CtrlClick_will_do_jumping_in_multi-pages.html
# Teszt: AOOTest-265_Extend_Cell_Cell_Comments_CopyPaste.html
# Teszt: AOOTest-1897_Comments_picture.html
# Teszt: AOOTest-1814_Text_direction.html

Feature: Table of Contents navigation and Office features support

Scenario: Default jumping TOC
Given a new text document with two pages
And two paragraphs in page 1 and two paragraphs in page 2
And the first paragraph assigned to Heading 1 style and the second to Heading 2 style on both pages
When I insert a default Index and Table
And I press Ctrl key and click the third TOC item
Then it jumps to the first paragraph of page 2
When I click the fourth TOC item
Then no jumping happens
When I press Ctrl key and click the fourth TOC item
Then it jumps to the second paragraph of page 2

Scenario: Extend Cell Comments Copy Paste
Given a new spreadsheet
When I create a cell comment for a cell
And I copy the cell
And I paste it to another cell
Then the cell comment is pasted properly
When I perform undo and redo multiple times
Then undo and redo perform properly
When I save and close the file
And I re-open the file
Then the file is saved properly

Scenario: OOXML MS Word support for comments on pictures
Given a sample document with comments on pictures created in MS Word 2007
When I open the document in AOO
Then the document opens successfully
And the comments display the same as in MS Word

Scenario: OOXML MS Word support for text direction
Given sample documents with text direction styles created in MS Word 2007
When I open the documents in AOO
Then the documents open successfully
And the character styles display the same as in MS Word
