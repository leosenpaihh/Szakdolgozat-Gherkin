# Csoport: 33
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-89_Manual_Breaks_-_Page_break.html
# Teszt: AOOTest-51_Manual_Breaks_-_Line_break.html

Feature: Manual Breaks - Page break and Line break

  Scenario: Insert and delete page breaks
    Given AOO is open
    When Start AOO Writer
    Then Start Successfully
    When Input some text with page break followed, such as "Page1" + [page break]
    Then Input successfully, the document will has many pages, every page has content "Page[N]"
    When Move cursor on the end page content, press Delete to delete the page break
    Then Page break was deleted, string in next page come to the end of the page ahead of it
    When Save it as ODT file
    Then page break can be inserted and deleted successfully
    When Save it as DOC file
    Then page break can be inserted and deleted successfully

  Scenario: Insert and delete line breaks
    Given AOO is closed
    When Start AOO Writer
    Then Start Successfully
    When Input some text with line break followed, such as "Line1" + [line break]
    Then Input successfully, the document will look like
    When Move cursor on the end of a line, press Delete to delete the line break
    Then Line break was deleted, string in next line come to the end of the line ahead of it
    When Save it as ODT file
    Then line break can be inserted and deleted successfully
    When Save it as DOC file
    Then line break can be inserted and deleted successfully
