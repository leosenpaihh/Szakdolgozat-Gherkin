# Csoport: 44
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-89_Manual_Breaks_-_Page_break.html
# Teszt: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
# Teszt: AOOTest-207_List_Style-Level_8-add_Paragraph_style.html

Feature: Manual page breaks in AOO Writer

  Scenario: Verify page break insertion and deletion in different file formats
    Given AOO Writer is started successfully
    When I input "Page1" followed by a page break
    Then the document has multiple pages with content "Page[N]"
    When I move the cursor to the end of the page content and press Delete
    Then the page break is deleted and the string in the next page moves to the end of the preceding page
    When I save the document as an ODT file
    Then the page break can be inserted and deleted successfully
    When I save the document as a DOC file
    Then the page break can be inserted and deleted successfully

Feature: Text cell properties effects strikethrough

  Scenario Outline: Verify strikethrough application on cell properties
    Given a new spreadsheet is created
    When I input data into a cell and select it
    And I open Format Cells dialog and activate Font Effects tab
    And I select "<strikethrough>" from strikethrough list
    Then the preview updates and strikethrough is applied after clicking OK
    When I select a cell range covering the cell
    And I check strikethrough in Text and Cell Properties dialog
    Then the strikethrough state is blank if there are multiple strikethroughs in the range
    When I select a new strikethrough and click OK
    Then the strikethrough is applied to all selected cells
    When I perform undo and redo several times
    Then undo and redo perform properly
    When I save and close the file
    And I re-open the file
    Then the applied strikethrough is saved properly

    Examples:
      | strikethrough |
      | Single        |
      | Double        |
      | Bold          |

Feature: List style level 8 with paragraph style

  Scenario: Verify list style level 8 with added paragraph style export and import
    Given a new writer document is launched
    When I input text and enable style list from F11
    And I switch to Numbering styles and select "Numbering list 4"
    And I click Modify button and switch to options tab level 8
    And I select paragraph style "heading2" and click OK
    And I switch to paragraph styles and apply the style to the text
    And I save to ODT file and reopen it with AOO
    Then the paragraph style setting is preserved
