# Csoport: 44
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-89_Manual_Breaks_-_Page_break.html
# Teszt: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
# Teszt: AOOTest-207_List_Style-Level_8-add_Paragraph_style.html

Feature: Page Break and Strikethrough Functionality

  Background:
    Given Open AOO

  Scenario: Test page break can be inserted and deleted in ODT file
    When I start AOO Writer
    Then I should start successfully
    And I input some text with page break followed, such as "Page1" + [page break]
    Then the input should be successful, the document will have many pages, every page has content "Page[N]"
    When I move cursor on the end page content and press Delete to delete the page break
    Then the page break should be deleted, string in next page comes to the end of the page ahead of it
    When I save it as ODT file
    Then page break can be inserted and deleted successfully

  Scenario: Test page break can be inserted and deleted in DOC file
    When I save it as DOC file
    Then page break can be inserted and deleted successfully

  Scenario: Verify text cell properties can be applied/modified properly - effects - strikethrough
    When I create a new spreadsheet
    Then a new spreadsheet should be created
    When I input data into a cell and then select the cell
    When I enter 'Format Cells' dialog and activate Font Effects tab page
    And I select an option from strikethrough list and click OK button
    Then preview in preview field should update, and after clicking OK button strikethrough should be applied properly
    When I repeat the previous step several times, trying different strikethroughs
    Then the results should be the same
    When I select a cell range that covers the cell previously mentioned
    Then the cells should be selected
    When I check strikethrough in Text and Cell Properties dialog
    Then strikethrough should be blank if there are more than one strikethroughs in the selected range
    When I select a strikethrough and click OK button
    Then preview in preview field should update, and after clicking OK button, strikethrough should be applied to all selected cells
    When I undo several times and then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    When I re-open the file and check
    Then applied strikethrough should be saved properly

  Scenario: Test list style with added paragraph style can be exported and imported in AOO
    When I launch Apache OpenOffice and create a new writer document
    Then new document should be created successfully
    When I input some text and enable "style list" by "F11", switch to "Numbering styles" type, and select style list as "Numbering list 4"
    Then I can select it
    When I click "Modify..." button in the style list box, switch to "options" tab, and click "level 8"
    Then the "paragraph style" should be enabled
    When I select one paragraph style as "heading2" or another and click "OK" button to close dialog
    Then the paragraph style should be applied
    When I switch to "paragraph styles" in style type box and apply the paragraph style selected previously to the text
    Then it should be applied successfully
    When I save to ODT file and reopen it with AOO and check the paragraph style
    Then it should be the same as the setting in the previous step
