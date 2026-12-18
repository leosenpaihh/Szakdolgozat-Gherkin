# Csoport: 44
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-89_Manual_Breaks_-_Page_break.html
# Teszt: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
# Teszt: AOOTest-207_List_Style-Level_8-add_Paragraph_style.html

Feature: Writer Page Break Management

  Scenario: Insert, delete, save, and reopen page breaks in ODT and DOC formats
    Given Start AOO Writer
    Then Start Successfully
    When Input some text with page break followed, such as "Page1" + [page break]
    Then Input successfully, the document will has many pages, every page has content "Page[N]"
    When Move cursor on the end page content, press Delete to delete the page break
    Then Page break was deleted, string in next page come to the end of the page ahead of it
    When Save it as ODT file
    Then page break can be inserted and deleted successfully
    When Save it as DOC file
    Then page break can be inserted and deleted successfully

Feature: Spreadsheet Cell Text Effects Strikethrough

  Scenario Outline: Apply and verify strikethrough effect on cell text
    Given New a spreadsheet
    Then New spreadsheet is created
    When Input data into a cell, then select the cell
    And Enter 'Format Cells' dialog then active Font Effects tab page
    And Select an option from strikethrough list, then click OK button
    Then Preview in preview field should update, and after click OK button strikethrough is applied properly
    When Repeat steps 3 and 4 several times, try different strikethroughs
    Then Ditto
    When Select a cell range which covers the cell mentioned in step 2
    Then Cells are selected
    When Check strikethrough in Text and Cell Properties dialog
    Then Strikethrough is blank if there are more than one strikethroughs in selected range
    When Select a strikethrough, then click OK button
    Then Preview in preview field should update, and after click OK button, strikethrough is applied to all selected cells
    When Undo several times, then redo several times
    Then Undo and redo should perform properly
    When Save and close file
    And Re-open the file and check
    Then Applied strikethrough should be saved properly
    Examples:
      | strikethrough |
      | single        |
      | double        |
      | none          |

Feature: Writer List Style Level 8 Add Paragraph Style

  Scenario: Export and import list style with added paragraph style in AOO
    Given launch Apache OpenOffice and new a writer document
    Then new successfully
    When input some text, enable "style list" by "F11", switch to "Numbering styles" type, and select one style list as "Numbering list 4"
    Then can select it
    When click "Modify..." button in th style list box, and the "Numbering styles" dialog pop up, switch to "options" tab, click "level 8"
    Then the "paragraph style" enabled
    When select one paragraph style as "heading2" ot other, click "ok" button to close dialog
    Then the paragraph style is applied
    When switch to "paragraph styles" in style type box, and applied the paragraph style selected in step 5 to apply on the text
    Then apply successfully
    When save to odt file and reopen it with AOO, and check the paragraph style
    Then same with setting in step 4
