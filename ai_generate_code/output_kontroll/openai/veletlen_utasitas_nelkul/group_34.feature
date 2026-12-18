# Csoport: 34
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
# Teszt: AOOTest-661_TOC_-_Background_-_Graphic.html
# Teszt: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html
# Teszt: AOOTest-89_Manual_Breaks_-_Page_break.html

Feature: Spreadsheet Regular Expression and TOC Management

  Background:
    Given the application AOO is launched

  Scenario: Meta character for Spreadsheet regular expression in LOOKUP
    When I open the ods sample file with AOO
    Then the sample file should be loaded successfully
    And I check actual results
    Then formulas with wildcard '*', '?', '^', '$', '+', '.', '\\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result
    When I save the sample file as an Excel file
    Then it should show 'Not support'

  Scenario: TOC Background with Graphic
    When I create a new Text Document and input 3 paragraphs, applying Heading 1-3 style to them for each paragraph
    Then I select menu Insert -> Indexes and Tables -> Indexes and Tables -> Background tab
    And the Indexes and Tables dialog pops up
    When I select Graphic from Background type
    Then TOC is inserted
    When I edit the TOC, select Background tab, select Area option, and click OK
    Then the background is covered by the stretched graphic
    When I edit the TOC, select Background tab, select Position option, click a position such as Left, and click OK
    Then it should be successful

  Scenario: Nested Table - Copy row to other row
    When I create a new Text Document
    And I create a table, create another table in a cell, input some data in the inner table, and format the table
    When I select row(s) in the inner table and copy them
    And I put cursor in the first cell of another row in the inner table and paste
    Then these rows are pasted successfully
    When I undo and redo
    Then it should be successful
    When I put cursor in the first cell of the last row in the inner table and paste
    Then these rows are pasted successfully
    When I undo and redo
    Then it should be successful
    When I put cursor in the middle cell of the inner table and paste
    Then the data is pasted from the cell, and the data beyond the column are lost, and the inner table does not add columns for them
    When I undo and redo
    Then it should be successful

  Scenario: Manual Breaks - Page break
    Given I have the requirement to test page break insertion and deletion
    When I start AOO Writer
    Then it should start successfully
    When I input some text with a page break followed, such as "Page1" + [page break]
    Then the input should be successful, and the document will have many pages, every page has content "Page[N]"
    When I move the cursor on the end page content and press Delete to delete the page break
    Then the page break was deleted, and the string in the next page comes to the end of the page ahead of it
    When I save it as an ODT file
    Then page break can be inserted and deleted successfully
    When I save it as a DOC file
    Then page break can be inserted and deleted successfully
