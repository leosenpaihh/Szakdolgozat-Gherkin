# Cluster: 33
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-89_Manual_Breaks_-_Page_break.html
Feature: AOOTest-89 Manual Breaks - Page break

Scenario Outline: Verify page break insertion and deletion across different formats
Given AOO Writer is started successfully
When I input text "Page1" followed by a page break
And I move the cursor to the end of the page content
And I press Delete to delete the page break
Then the page break is deleted and the text from the next page moves to the previous page
When I save the document as a "<format>" file
And I close and reopen the document
Then the page break can be inserted and deleted successfully

Examples:
| format |
| ODT    |
| DOC    |

# Source: AOOTest-51_Manual_Breaks_-_Line_break.html
Feature: Manual line breaks management in AOO Writer

  Scenario Outline: Insert and delete line breaks in AOO Writer
    Given AOO Writer is started successfully
    When I input "Line1" followed by a line break
    And I move the cursor to the end of the line
    And I press Delete to delete the line break
    Then the string in the next line moves to the end of the line ahead of it
    And the document is saved as <format>
    And the line break is handled successfully

    Examples:
      | format |
      | ODT    |
      | DOC    |

