# Csoport: 33
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-89_Manual_Breaks_-_Page_break.html
# Teszt: AOOTest-51_Manual_Breaks_-_Line_break.html

Feature: Manual Breaks

  Background:
    Given I have started AOO Writer successfully

  Scenario: Test page break insertion and deletion
    When I input "Page1" followed by a page break
    And I move the cursor to the end of the page content
    And I press Delete to delete the page break
    Then the page break is deleted and the string in the next page moves to the end of the previous page
    And I save the document as an ODT file
    And I close and reopen the document
    Then the page break can be inserted and deleted successfully
    And I save the document as a DOC file
    And I close and reopen the document
    Then the page break can be inserted and deleted successfully

  Scenario: Test line break insertion and deletion
    When I input "Line1" followed by a line break
    And I move the cursor to the end of the line
    And I press Delete to delete the line break
    Then the line break is deleted and the string in the next line moves to the end of the previous line
    And I save the document as an ODT file
    Then the line break can be inserted and deleted successfully
    And I save the document as a DOC file
    Then the line break can be inserted and deleted successfully
