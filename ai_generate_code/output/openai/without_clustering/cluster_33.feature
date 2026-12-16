# Cluster: 33
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-89_Manual_Breaks_-_Page_break.html
Feature: Page Break Functionality in AOO Writer

  Background:
    Given Open AOO

  Scenario: Insert and delete page breaks in ODT file
    When I start AOO Writer
    Then I should see "Start Successfully."
    When I input some text with page break followed, such as "Page1" + [page break]
    Then I should see "Input successfully, the document will has many pages, every page has content 'Page[N]'."
    When I move the cursor on the end page content and press Delete to delete the page break
    Then I should see "Page break was deleted, string in next page come to the end of the page ahead of it."
    When I save it as ODT file
    Then I should see "page break can be inserted and deleted successfully."

  Scenario: Insert and delete page breaks in DOC file
    When I start AOO Writer
    Then I should see "Start Successfully."
    When I input some text with page break followed, such as "Page1" + [page break]
    Then I should see "Input successfully, the document will has many pages, every page has content 'Page[N]'."
    When I move the cursor on the end page content and press Delete to delete the page break
    Then I should see "Page break was deleted, string in next page come to the end of the page ahead of it."
    When I save it as DOC file
    Then I should see "page break can be inserted and deleted successfully."

# Source: AOOTest-51_Manual_Breaks_-_Line_break.html
Feature: Line Break Management in AOO Writer

  Background:
    Given the user has started AOO Writer successfully

  Scenario: Inserting and deleting line breaks
    When the user inputs some text with a line break followed, such as "Line1" + [line break]
    Then the input should be successful and the document should look as expected
    When the user moves the cursor to the end of a line and presses Delete to delete the line break
    Then the line break should be deleted and the string in the next line should come to the end of the line ahead of it
    When the user saves the document as an ODT file
    Then the line break should be confirmed to have been inserted and deleted successfully
    When the user saves the document as a DOC file
    Then the line break should be confirmed to have been inserted and deleted successfully

