# Csoport: 33
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-89_Manual_Breaks_-_Page_break.html
# Teszt: AOOTest-51_Manual_Breaks_-_Line_break.html

Feature: Document Breaks Functionality

  Background: 
    Given the user opens AOO Writer

  Scenario: Test page break functionality
    When the user inputs some text with a page break followed, such as "Page1" + [page break]
    Then the input is successful, the document will have many pages, every page has content "Page[N]"
    When the user moves the cursor to the end page content and presses Delete to delete the page break
    Then the page break is deleted, and the string in the next page comes to the end of the page ahead of it
    When the user saves the document as an ODT file
    Then page break can be inserted and deleted successfully
    When the user saves the document as a DOC file
    Then page break can be inserted and deleted successfully

  Scenario: Test line break functionality
    When the user inputs some text with a line break followed, such as "Line1" + [line break]
    Then the input is successful, the document will look like:
    When the user moves the cursor to the end of a line and presses Delete to delete the line break
    Then the line break is deleted, and the string in the next line comes to the end of the line ahead of it
    When the user saves the document as an ODT file
    Then line break can be inserted and deleted successfully
    When the user saves the document as a DOC file
    Then line break can be inserted and deleted successfully
