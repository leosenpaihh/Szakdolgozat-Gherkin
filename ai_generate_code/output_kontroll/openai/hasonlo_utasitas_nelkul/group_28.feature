# Csoport: 28
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-673_Apply_Bullets_from_menu.html
# Teszt: AOOTest-678_Apply_Outline_to_paragraph.html
# Teszt: AOOTest-675_Apply_Graphic_to_paragraph.html
# Teszt: AOOTest-674_Apply_Bullets_from_toolbar.html
# Teszt: AOOTest-676_Apply_Numbering_from_menu.html

Feature: Apply Formatting Styles to Paragraphs

  Background:
    Given a new text document
    And input some paragraphs

  Scenario: Apply Bullets from menu
    When I move the cursor in one paragraph, select menu Format -> Bullets and Numbering -> Bullets tab
    Then the Bullets style is applied to the paragraph
    When I reopen Bullets and Numbering dialog, select another style, OK
    Then the new Bullets style is applied to the paragraph
    When I select multiple paragraphs, apply Bullets
    Then the Bullets style is applied to the paragraphs
    When I apply different Bullets to other paragraphs
    Then the Bullets styles are applied to the paragraphs

  Scenario: Apply Outline to paragraph
    When I move the cursor in one paragraph, select menu Format -> Bullets and Numbering in Outline tab
    Then the Outline style is applied to the paragraph
    When I move the cursor to the end of the paragraph, Enter, press Tab key
    Then Level 2 is created
    When I input some text, Enter, press Tab key
    Then Level 3 is created
    When I do step 4 several times
    Then the sub levels are created
    When I select all levels, apply another Outline
    Then the Outline style is applied to the paragraphs

  Scenario: Apply Graphic to paragraph
    When I move the cursor in one paragraph, select menu Format -> Bullets and Numbering in Graphics tab
    Then the Graphic style is applied to the paragraph
    When I reopen Bullets and Numbering dialog, select another Graphic style, OK
    Then the new Graphic style is applied to the paragraph
    When I select multiple paragraphs, apply Graphic style
    Then the Graphic style is applied to the paragraphs
    When I apply different Graphic to other paragraphs
    Then the Graphic styles are applied to the paragraphs

  Scenario: Apply Bullets from toolbar
    When I input some paragraphs, make sure Context Sensitive bar is shown
    When I move the cursor in one paragraph, click Bullets icon from toolbar
    Then the default Bullets style is applied to the paragraph
    When I click Bullets icon from toolbar again
    Then the Bullets style is removed
    When I select multiple paragraphs, click Bullets icon from toolbar
    Then the default Bullets style is applied to the paragraphs
    When I click Bullets icon from toolbar again
    Then the default Bullets styles are removed

  Scenario: Apply Numbering from menu
    When I move the cursor in one paragraph, select menu Format -> Bullets and Numbering in Numbering type tab
    Then the Numbering style is applied to the paragraph
    When I reopen Bullets and Numbering dialog, select another style, OK
    Then the new Numbering style is applied to the paragraph
    When I select multiple paragraphs, apply Numbering
    Then the Numbering style is applied to the paragraphs
    When I apply different Numbering to other paragraphs
    Then the Numbering styles are applied to the paragraphs
