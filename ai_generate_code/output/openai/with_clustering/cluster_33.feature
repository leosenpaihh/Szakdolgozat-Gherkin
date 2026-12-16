# Cluster: 33
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Document Breaks Management

  Background: 
    Given the user has opened AOO Writer

  Scenario Outline: Test page breaks behavior
    When the user inputs some text with page break such as "<text>"
    Then the input is successful, and the document has many pages with content "Page[N]"
    When the user deletes the page break
    Then the page break is deleted, and the string in the next page comes to the end of the page ahead of it
    When the user saves the document as "<format>"
    Then the page break can be inserted and deleted successfully

    Examples:
      | text                     | format |
      | Page1 + [page break]    | ODT    |
      | Page1 + [page break]    | DOC    |

  Scenario Outline: Test line breaks behavior
    When the user inputs some text with line break such as "<text>"
    Then the input is successful, and the document will look like:
    When the user deletes the line break
    Then the line break is deleted, and the string in the next line comes to the end of the line ahead of it
    When the user saves the document as "<format>"
    Then the line break can be inserted and deleted successfully

    Examples:
      | text                | format |
      | Line1 + [line break] | ODT    |
      | Line1 + [line break] | DOC    |