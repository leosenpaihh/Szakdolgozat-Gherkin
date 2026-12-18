# Csoport: 174
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-257_Drag_and_move_data_from_row_column_header_bar_-_conditional_formatting_not_lost.html
# Teszt: AOOTest-2000_Animation-Extrance-Fly_In_From_Left_Effect.html
# Teszt: AOOTest-1899_Comments_hyperlink.html
# Teszt: AOOTest-69_TOCSettings-BuiltInFormat-Fancy.html
# Teszt: AOOTest-707_Number_Format.html
# Teszt: AOOTest-1827_Column_right.html
# Teszt: AOOTest-256_Drag_and_move_data_from_row_column_header_bar_-_Comments_not_lost.html

Feature: Spreadsheet and Document Functionality Validation

Scenario: Drag and move data with conditional formatting
Given a spreadsheet document with input data
And customized styles created via Layout Style List
And conditional formatting applied to a range of cells
When I drag and move rows or columns with format to a position inside the applied range
Then the selected rows or columns are moved to the position correctly
When I drag and move rows or columns with format to a position outside the applied range
Then the selected rows or columns are moved to the position correctly

Scenario Outline: Verify OOXML document compatibility
Given a sample document <file_name> from <url>
When I open the document in MS Word or PowerPoint 2007
And I open the same document in AOO
Then the content displays the same between MS Word or PowerPoint and AOO
Examples:
| file_name | url |
| FFCMS2007FFCSD_Animation_Fly0020.pptx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
| comments_document | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ |
| FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/ |

Scenario: Verify TOC Built-in Fancy style
Given a document with a Table of Contents
When I compare the TOC with the MS Word 2003 version
Then the TOC in AOO is same with that in MS Word 2003
And Ctrl+Click on TOC entry jumps to corresponding content
When I update the TOC
Then the TOC remains the same after update

Scenario: Verify Number Format settings in table cells
Given a new text document with a table
And input numbers in cells
When I open Table Number Format
And I set Category to Number
And I set Decimal places to 5 and Leading zeroes to 4
And I check Negative numbers red and Thousands separator
And I click OK
Then the cell number format matches the settings
When I copy the cell and paste it to another cell
Then the format is kept
When I perform Undo and Redo operations
Then the changes are applied successfully

Scenario: Drag and move data with comments
Given a spreadsheet document with comments on cells
When I drag and move a row or column with comments to another position
Then the selected row or column is moved to the position correctly
When I perform Undo
Then the move operation is reversed successfully
When I perform Redo
Then the move operation is reapplied successfully
When I drag and move multiple rows or columns with comments to another position
Then the selected rows or columns are moved to the position correctly
When I perform Undo
Then the move operation is reversed successfully
When I perform Redo
Then the move operation is reapplied successfully
