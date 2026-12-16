# Cluster: 37
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
Feature: Default jumping TOC - Modify the TOC

Scenario: Modify the TOC and verify the update
Given a new text document
And I input two paragraphs
And I assign the first paragraph to Heading 1 style
And I assign the second paragraph to Heading 2 style
When I click Insert, Index and Tables, Indexes and Tables
And I click OK button
Then a default Index and Table is inserted correctly
When I change the second paragraph style to Heading 3
And I right click on the TOC and select Update menu item
Then the TOC updates correctly
And the Heading 2 changes to Heading 3 in the TOC item

# Source: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html
Feature: Insert Table of Contents with default settings

  Scenario: Default jumping TOC
    Given a new text document is open
    And I input two paragraphs
    And I assign the first paragraph to Heading 1 style
    And I assign the second paragraph to Heading 2 style
    When I click Insert Index and Tables Indexes and Tables
    Then the Index and Table dialog pops up
    When I click the OK button
    Then a default Index and Table is inserted correctly

