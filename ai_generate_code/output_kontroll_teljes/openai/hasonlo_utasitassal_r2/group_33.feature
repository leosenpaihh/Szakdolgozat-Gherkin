# Csoport: 33
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-89_Manual_Breaks_-_Page_break.html
# Teszt: AOOTest-51_Manual_Breaks_-_Line_break.html

Feature: Page and Line Breaks in AOO Writer

  Background:
    Given I open AOO

  Scenario Outline: Insert and delete breaks
    When I "<action>" 
    Then I can "<expectation>"

    Examples:
      | action                                         | expectation                                         |
      | start AOO Writer                              | Start Successfully.                                 |
      | input some text with "<break_type>", such as "Page1" + [<break_type>] | Input successfully, the document will have many pages, every page has content "Page[N]". |
      | move cursor on the end page content, press Delete to delete the <break_type> | <break_type> was deleted, string in next page comes to the end of the page ahead of it. |
      | save it as ODT file.                          | page <break_type> can be inserted and deleted successfully. |
      | save it as DOC file                           | page <break_type> can be inserted and deleted successfully. |

    Examples:
      | break_type   |
      | page break   |
      | line break   |

  Scenario: Close AOO
    When I close AOO
