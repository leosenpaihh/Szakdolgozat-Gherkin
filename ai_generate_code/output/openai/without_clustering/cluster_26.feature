# Cluster: 26
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-660_TOC_-_Background_-_Color.html
Feature: Table of Contents Background Color

  Background:
    Given a new text document with 3 paragraphs
    And the Heading 1 style is applied to the first paragraph
    And the Heading 2 style is applied to the second paragraph
    And the Heading 3 style is applied to the third paragraph

  Scenario: Insert and change background color of Table of Contents
    When the user selects the menu Insert -> Indexes and Tables -> Indexes and Tables
    Then the Indexes and Tables dialog pops up
    When the user selects a color and clicks OK
    Then the Table of Contents is inserted
    When the user edits the Table of Contents and selects the Background tab
    And the user selects a different color and clicks OK
    Then the background color change is successful

# Source: AOOTest-665_TOC_-_Entries_Structures.html
Feature: Table of Contents Functionality in Document

  Background: 
    Given a new text document is created

  Scenario: Inserting Table of Contents
    When I input 3 paragraphs and apply Heading styles 1 to 3 to each paragraph
    And I select the menu Insert -> Indexes and Tables -> Indexes and Tables in the Entries tab
    Then the Indexes and Tables dialog should pop up
    When I click the T button in Structure and change the Fill character to _
    Then the Table of Contents should be inserted and the tab stop should become _
    When I edit the Table of Contents and select the Entries tab
    And I apply a different style to the buttons of structures
    Then the changes should be successfully applied

# Source: AOOTest-661_TOC_-_Background_-_Graphic.html
Feature: Graphic Background in Table of Contents

  Background:
    Given I have a new text document
    And I input 3 paragraphs
    And I apply Heading 1-3 style to each paragraph

  Scenario: Insert and Edit Graphic Background in TOC
    When I select menu Insert -> Indexes and Tables -> Indexes and Tables -> Background tab
    Then the Indexes and Tables dialog pops up
    When I select Graphic from Background type
    Then TOC is inserted
    When I edit the TOC, select Background tab, select Area option and click OK
    Then the background is covered by the stretched graphic
    When I edit the TOC, select Background tab, select Position option and click a position such as Left and click OK
    Then it is successful

