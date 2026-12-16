# Cluster: 28
# AI: GEMINI
# Tesztesetek száma: 5

# Source: AOOTest-673_Apply_Bullets_from_menu.html
Feature: Apply Bullets from menu

  Background:
    Given a new text document is opened
    And some paragraphs are input

  Scenario: Apply and change bullet styles
    When I move the cursor in one paragraph
    And I select menu Format then Bullets and Numbering then Bullets tab
    Then the Bullets style is applied to the paragraph
    When I reopen the Bullets and Numbering dialog
    And I select another style
    And I click OK
    Then the new Bullets style is applied to the paragraph
    When I select multiple paragraphs
    And I apply Bullets
    Then the Bullets style is applied to the paragraphs
    When I apply different Bullets to other paragraphs
    Then the Bullets styles are applied to the paragraphs

# Source: AOOTest-678_Apply_Outline_to_paragraph.html
Feature: Apply Outline to paragraph

  Scenario: Apply and modify Outline levels for a paragraph
    Given a new text document is opened
    And some paragraphs are inputted
    When I move the cursor into a paragraph
    And I select menu Format then Bullets and Numbering in Outline tab
    Then the Outline style is applied to the paragraph
    When I move the cursor to the end of the paragraph
    And I press Enter
    And I press the Tab key
    Then a level 2 is created
    When I input some text
    And I press Enter
    And I press the Tab key
    Then a level 3 is created
    When I press Enter and Tab key several times
    Then the sub levels are created
    When I select all levels
    And I apply another Outline
    Then the Outline style is applied to the paragraphs

# Source: AOOTest-675_Apply_Graphic_to_paragraph.html
Feature: Apply Graphic to paragraph

Background:
Given a new Text Document
And the document contains some paragraphs

Scenario: Apply and update graphic style to paragraphs
When I move the cursor into a paragraph
And I select the Format menu
And I select Bullets and Numbering
And I navigate to the Graphics tab
And I select a Graphic style
And I click OK
Then the Graphic style is applied to the paragraph
When I reopen the Bullets and Numbering dialog
And I select another Graphic style
And I click OK
Then the new Graphic style is applied to the paragraph

Scenario: Apply graphic styles to multiple paragraphs
When I select multiple paragraphs
And I apply a Graphic style via the Bullets and Numbering dialog
Then the Graphic style is applied to the paragraphs
When I apply different Graphic styles to other paragraphs
Then the Graphic styles are applied to the paragraphs

# Source: AOOTest-674_Apply_Bullets_from_toolbar.html
Feature: Apply Bullets from toolbar

  Background:
    Given a new text document is created

  Scenario: Apply and remove bullets for a single paragraph
    Given some paragraphs are input and the context sensitive bar is shown
    When the cursor is moved into a paragraph
    And the Bullets icon is clicked from the toolbar
    Then the default Bullets style is applied to the paragraph
    When the Bullets icon is clicked from the toolbar again
    Then the Bullets style is removed

  Scenario: Apply and remove bullets for multiple paragraphs
    Given some paragraphs are input and the context sensitive bar is shown
    When multiple paragraphs are selected
    And the Bullets icon is clicked from the toolbar
    Then the default Bullets style is applied to the paragraphs
    When the Bullets icon is clicked from the toolbar again
    Then the default Bullets styles are removed

# Source: AOOTest-676_Apply_Numbering_from_menu.html
Feature: Apply Numbering from menu

Scenario: Apply and change numbering styles to paragraphs
Given a new text document
And some paragraphs are input
When I move the cursor into a paragraph
And I select Format from the menu
And I select Bullets and Numbering
And I select a numbering style in the Numbering type tab
Then the numbering style is applied to the paragraph
When I reopen the Bullets and Numbering dialog
And I select another numbering style
And I click OK
Then the new numbering style is applied to the paragraph
When I select multiple paragraphs
And I apply numbering
Then the numbering style is applied to the selected paragraphs
When I apply different numbering to other paragraphs
Then the numbering styles are applied to the paragraphs

