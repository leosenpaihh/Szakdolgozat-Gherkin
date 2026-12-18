# Csoport: 33
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-89_Manual_Breaks_-_Page_break.html
# Teszt: AOOTest-51_Manual_Breaks_-_Line_break.html

Feature: Manual Breaks

  Scenario: Insert and delete page breaks
    Given AOO is open
    When I start AOO Writer
    Then it starts successfully
    When I input text with a page break followed, such as "Page1" + [page break]
    Then the input succeeds and the document has multiple pages with content "Page[N]" on each page
    When I move the cursor to the end of the page content and press Delete to delete the page break
    Then the page break is deleted and the string from the next page moves to the end of the previous page
    When I save it as an ODT file
    Then the page break can be inserted and deleted successfully
    When I save it as a DOC file
    Then the page break can be inserted and deleted successfully

  Scenario: Insert and delete line breaks
    Given AOO is closed
    When I start AOO Writer
    Then it starts successfully
    When I input text with a line break followed, such as "Line1" + [line break]
    Then the input succeeds and the document displays the expected line break layout
    When I move the cursor to the end of a line and press Delete to delete the line break
    Then the line break is deleted and the string from the next line moves to the end of the previous line
    When I save it as an ODT file
    Then the line break can be inserted and deleted successfully
    When I save it as a DOC file
    Then the line break can be inserted and deleted successfully
