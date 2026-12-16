# Cluster: 33
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Manual Breaks in Writer

  Scenario Outline: Insert and delete page breaks with save and reopen
    Given AOO Writer is started successfully
    When I input text with page breaks such as "Page1" followed by a page break
    Then the document has multiple pages with content "Page[N]" on each page
    When I move the cursor to the end of the page content and press Delete to remove the page break
    Then the page break is deleted and the next page content moves to the end of the previous page
    When I save the document as <format> file, close and reopen it
    Then page breaks can be inserted and deleted successfully

    Examples:
      | format |
      | ODT    |
      | DOC    |

  Scenario Outline: Insert and delete line breaks with save and reopen
    Given AOO Writer is started successfully
    When I input text with line breaks such as "Line1" followed by a line break
    Then the document displays the text with line breaks correctly
    When I move the cursor to the end of a line and press Delete to remove the line break
    Then the line break is deleted and the next line content moves to the end of the previous line
    When I save the document as <format> file, close and reopen it
    Then line breaks can be inserted and deleted successfully

    Examples:
      | format |
      | ODT    |
      | DOC    |