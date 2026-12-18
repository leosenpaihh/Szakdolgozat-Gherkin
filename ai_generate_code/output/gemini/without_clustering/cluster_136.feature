# Cluster: 136
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-659_Default_jumping_TOC--Save_and_open_for_TOC.html
Feature: Default jumping TOC functionality

  Scenario: Save and open document to verify TOC navigation
    Given a new text document with two pages
    And I input two paragraphs in page 1 and two paragraphs in page 2
    And I assign the first paragraph to Heading 1 and the second paragraph to Heading 2 on both pages
    When I click Insert, Indexes and Tables, Indexes and Tables
    And I click the OK button to insert a default Index and Table
    And I save the document
    And I reopen the document
    And I move the mouse to the third TOC item
    And I press the Ctrl key and click the third TOC item
    Then it should jump to the first paragraph of page 2

# Source: AOOTest-654_Default_jumping_TOC--CtrlClick_will_do_jumping_in_multi-pages.html
Feature: Default jumping TOC

Background:
Given a new text document with two pages
And input two paragraphs in page 1
And input two paragraphs in page 2
And assign the first paragraph to Heading 1 style
And assign the second paragraph to Heading 2 style
And assign the third paragraph to Heading 1 style
And assign the fourth paragraph to Heading 2 style
And insert a default Index and Table

Scenario: Verify Ctrl+Click behavior on TOC items
When I move the mouse on the third TOC item
And I press the Ctrl key and click the third TOC item
Then the application jumps to the first paragraph of page 2
When I move the mouse on the fourth TOC item
And I click the fourth TOC item without pressing the Ctrl key
Then no jumping happens
When I press the Ctrl key and click the fourth TOC item
Then the application jumps to the second paragraph of page 2

