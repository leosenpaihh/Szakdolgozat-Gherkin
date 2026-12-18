# Csoport: 44
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-89_Manual_Breaks_-_Page_break.html
# Teszt: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
# Teszt: AOOTest-207_List_Style-Level_8-add_Paragraph_style.html

Feature: OpenOffice Document Editing and Formatting

Scenario: Verify manual page break insertion and deletion in Writer
  Given I have started AOO Writer
  When I input text with a page break
  And I delete the page break by pressing Delete
  Then the content from the next page moves to the end of the previous page
  And I save the document as an ODT file and reopen it, the page break behavior is preserved
  And I save the document as a DOC file and reopen it, the page break behavior is preserved

Scenario Outline: Verify strikethrough cell property application in Spreadsheet
  Given I have a new spreadsheet
  When I input data into a cell and select it
  And I enter the Format Cells dialog and select a "<strikethrough>" from the Font Effects tab
  Then the strikethrough is applied to the cell
  When I select a range covering the cell and re-enter the Format Cells dialog
  And I select a new "<strikethrough>" and click OK
  Then the strikethrough is applied to the entire range
  And I perform undo and redo operations
  And I save, close, and reopen the file to verify the strikethrough is maintained

  Examples:
    | strikethrough    |
    | Single           |
    | Double           |
    | Bold             |

Scenario: Verify list style with added paragraph style in Writer
  Given I have started AOO Writer and created a new document
  When I input text and enable Numbering list 4 via the style list
  And I modify the numbering style at level 8 to use heading2 paragraph style
  And I switch to paragraph styles and apply heading2 to the text
  Then I save to an ODT file and reopen it to verify the paragraph style matches the settings
