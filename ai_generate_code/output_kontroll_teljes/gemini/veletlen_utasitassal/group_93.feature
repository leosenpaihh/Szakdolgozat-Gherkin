# Csoport: 93
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-288_Extend_Text__Cell_Properties_Numbers_Percent.html
# Teszt: AOOTest-1957_Animation-Extrance-Shape_Out_Direction_Circle_Shape_Effect.html
# Teszt: AOOTest-1869_Comments_font_position.html

Feature: Spreadsheet Cell Property Modifications and Format Compatibility

Scenario: Verify percent format application in spreadsheet cells
Given a new spreadsheet
And a decimal value is input into a cell
When I open the Format Cells dialog and navigate to the Numbers tab
Then the category should be General by default
And all other controls should be grayed out
When I change the category to Percent
Then the default percent format is selected and the preview updates
When I click the OK button
Then the default percent format is applied

Scenario Outline: Apply specific percent formats to cells
Given a decimal value is input into a cell
And I open the Format Cells dialog and navigate to the Numbers tab
When I change the category to Percent
And I select the option "<format_option>" from the Format list
And I click the OK button
Then the "<format_option>" percent format should be applied properly

Examples:
| format_option |
| 0%            |
| 0.00%         |

Scenario: Verify undo and redo functionality for cell formatting
Given I have multiple cells with different percent formats
When I select those cells
And I open the Format Cells dialog
And I change the category to Percent and specify a new format
And I click the OK button
And I perform multiple undo actions
And I perform multiple redo actions
Then the formatting operations should be restored correctly
When I save and close the file
Then the file should be saved and reopened properly

Feature: OOXML Compatibility for Animation and Comments

Scenario: Verify Shape Out Direction Circle entrance animation in AOO
Given a sample document with Shape Out Direction Circle animation
When I open the document in AOO Impress
Then the document should open successfully
When I play the animation
Then it should display the same effect as in MS PowerPoint 2007

Scenario Outline: Verify comment font position compatibility with MS Word
Given a sample document "<filename>" with specific comment font positioning
When I open the document in AOO Writer
Then the document should open successfully
And the font position of the text in the comment should match the MS Word display

Examples:
| filename                             |
| FFCMS2007FFCSW_Comment_fontposition0000.docx |
| FFCMS2007FFCSW_Comment_fontposition0001.docx |
