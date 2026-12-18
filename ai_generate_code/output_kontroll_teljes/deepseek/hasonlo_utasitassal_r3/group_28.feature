# Csoport: 28
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-673_Apply_Bullets_from_menu.html
# Teszt: AOOTest-678_Apply_Outline_to_paragraph.html
# Teszt: AOOTest-675_Apply_Graphic_to_paragraph.html
# Teszt: AOOTest-674_Apply_Bullets_from_toolbar.html
# Teszt: AOOTest-676_Apply_Numbering_from_menu.html

Feature: Apply bullets, numbering, graphics, and outline styles to paragraphs

  Background:
    Given a new text document is created
    And some paragraphs are input

  Scenario: Apply bullets from menu
    When the cursor is placed in one paragraph and Bullets is selected from Format - Bullets and Numbering - Bullets tab
    Then the Bullets style is applied to the paragraph
    When the Bullets and Numbering dialog is reopened, another style is selected, and OK is clicked
    Then the new Bullets style is applied to the paragraph
    When multiple paragraphs are selected and Bullets is applied
    Then the Bullets style is applied to the paragraphs
    When different Bullets are applied to other paragraphs
    Then the Bullets styles are applied to the paragraphs

  Scenario: Apply bullets from toolbar
    Given the Context Sensitive bar is shown
    When the cursor is placed in one paragraph and the Bullets icon is clicked from the toolbar
    Then the default Bullets style is applied to the paragraph
    When the Bullets icon is clicked from the toolbar again
    Then the Bullets style is removed
    When multiple paragraphs are selected and the Bullets icon is clicked from the toolbar
    Then the default Bullets style is applied to the paragraphs
    When the Bullets icon is clicked from the toolbar again
    Then the default Bullets styles are removed

  Scenario: Apply numbering from menu
    When the cursor is placed in one paragraph and Numbering is selected from Format - Bullets and Numbering - Numbering type tab
    Then the Numbering style is applied to the paragraph
    When the Bullets and Numbering dialog is reopened, another style is selected, and OK is clicked
    Then the new Numbering style is applied to the paragraph
    When multiple paragraphs are selected and Numbering is applied
    Then the Numbering style is applied to the paragraphs
    When different Numbering is applied to other paragraphs
    Then the Numbering styles are applied to the paragraphs

  Scenario: Apply graphic style from menu
    When the cursor is placed in one paragraph and Graphics is selected from Format - Bullets and Numbering - Graphics tab
    Then the Graphic style is applied to the paragraph
    When the Bullets and Numbering dialog is reopened, another Graphic style is selected, and OK is clicked
    Then the new Graphic style is applied to the paragraph
    When multiple paragraphs are selected and Graphic style is applied
    Then the Graphic style is applied to the paragraphs
    When different Graphic styles are applied to other paragraphs
    Then the Graphic styles are applied to the paragraphs

  Scenario: Apply outline style to paragraph
    When the cursor is placed in one paragraph and Outline is selected from Format - Bullets and Numbering - Outline tab
    Then the Outline style is applied to the paragraph
    When the cursor is moved to the end of the paragraph, Enter is pressed, and Tab is pressed
    Then Level 2 is created
    When some text is input, Enter is pressed, and Tab is pressed
    Then Level 3 is created
    When the previous step is repeated several times
    Then the sub levels are created
    When all levels are selected and another Outline is applied
    Then the Outline style is applied to the paragraphs
