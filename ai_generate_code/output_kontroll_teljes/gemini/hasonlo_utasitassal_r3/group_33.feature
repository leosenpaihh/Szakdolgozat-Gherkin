# Csoport: 33
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-89_Manual_Breaks_-_Page_break.html
# Teszt: AOOTest-51_Manual_Breaks_-_Line_break.html

Feature: Manual breaks in AOO Writer

  Background:
    Given AOO Writer is started successfully

  Scenario Outline: Insert and delete manual breaks
    When I input text with a "<break_type>"
    And I move the cursor to the end of the content
    And I press Delete to delete the "<break_type>"
    Then the "<break_type>" is deleted and the next line content moves up
    And I save the document as "ODT" and verify "<break_type>" persistence
    And I save the document as "DOC" and verify "<break_type>" persistence
    And I close AOO

    Examples:
      | break_type |
      | page break |
      | line break |
