# Csoport: 33
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-89_Manual_Breaks_-_Page_break.html
# Teszt: AOOTest-51_Manual_Breaks_-_Line_break.html

Feature: Manual Breaks in AOO Writer

  Background:
    Given AOO is started

  Scenario Outline: Insert and delete page breaks
    When I input some text with a page break followed, such as "<text>" + [page break]
    Then the document should have multiple pages, each page containing "Page[N]"
    When I move the cursor to the end of the page content and press Delete to delete the page break
    Then the page break should be deleted and the string from the next page should move to the end of the preceding page
    When I save the document as "<format>"
    Then the page break should be insertable and deletable successfully in the saved file

    Examples:
      | text  | format |
      | Page1 | ODT    |
      | Page1 | DOC    |

  Scenario Outline: Insert and delete line breaks
    When I input some text with a line break followed, such as "<text>" + [line break]
    Then the document should display the text with a line break
    When I move the cursor to the end of a line and press Delete to delete the line break
    Then the line break should be deleted and the string from the next line should move to the end of the preceding line
    When I save the document as "<format>"
    Then the line break should be insertable and deletable successfully in the saved file

    Examples:
      | text  | format |
      | Line1 | ODT    |
      | Line1 | DOC    |
