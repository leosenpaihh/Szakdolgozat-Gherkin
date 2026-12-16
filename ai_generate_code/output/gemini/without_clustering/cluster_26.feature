# Cluster: 26
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-660_TOC_-_Background_-_Color.html
Feature: TOC Background Color

  Scenario: Change TOC background color
    Given a new text document
    And input 3 paragraphs
    And apply Heading 1, Heading 2, and Heading 3 styles to the paragraphs
    When I select menu Insert Indexes and Tables Indexes and Tables
    And I navigate to the Background tab
    And I select a color
    And I click OK
    Then the TOC is inserted with the selected background color
    When I edit the TOC
    And I select the Background tab
    And I select another color
    And I click OK
    Then the TOC background color is successfully updated

# Source: AOOTest-665_TOC_-_Entries_Structures.html
Feature: TOC Entries Structures

  Scenario: Verify TOC structure and fill character settings
    Given a new text document is created
    When I input 3 paragraphs and apply Heading 1, Heading 2, and Heading 3 styles respectively
    And I select Insert, Indexes and Tables, Indexes and Tables from the menu
    And I navigate to the Entries tab and select Level 1
    Then the Indexes and Tables dialog should appear
    When I click the T button in the Structure section
    And I change the Fill character to _
    And I click OK
    Then the TOC should be inserted with the tab stop set to _
    When I edit the TOC
    And I navigate to the Entries tab
    And I apply a different style to the structure buttons
    And I click OK
    Then the TOC entries should be updated successfully

# Source: AOOTest-661_TOC_-_Background_-_Graphic.html
Feature: Table of Contents Background Graphic

  Background:
    Given a new text document
    And input 3 paragraphs
    And apply Heading 1 style to the first paragraph
    And apply Heading 2 style to the second paragraph
    And apply Heading 3 style to the third paragraph

  Scenario: Verify Table of Contents background graphic functionality
    When I select menu Insert then Indexes and Tables then Indexes and Tables
    And I go to the Background tab
    And I select Graphic from Background type
    Then a TOC is inserted
    When I edit the TOC
    And I go to the Background tab
    And I select the Area option
    And I click OK
    Then the background is covered by the stretched graphic
    When I edit the TOC
    And I go to the Background tab
    And I select the Position option
    And I click the Left position
    And I click OK
    Then the TOC background position is updated successfully

