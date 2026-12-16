# Cluster: 37
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Table of Contents management

  Background:
    Given a new text document is open
    And I have input two paragraphs
    And I have assigned the first paragraph to "Heading 1" style
    And I have assigned the second paragraph to "Heading 2" style
    And I open the Insert Index and Tables dialog
    And I click the OK button to insert a default Index and Table

  Scenario: Insert TOC with default settings
    Then a default Index and Table is inserted correctly

  Scenario: Modify the TOC
    When I change the second paragraph style to "Heading 3"
    And I right click on the TOC and select the Update menu item
    Then the TOC updates correctly
    And the Heading 2 item is updated to Heading 3 in the TOC