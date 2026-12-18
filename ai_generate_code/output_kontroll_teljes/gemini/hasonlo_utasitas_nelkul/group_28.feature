# Csoport: 28
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-673_Apply_Bullets_from_menu.html
# Teszt: AOOTest-678_Apply_Outline_to_paragraph.html
# Teszt: AOOTest-675_Apply_Graphic_to_paragraph.html
# Teszt: AOOTest-674_Apply_Bullets_from_toolbar.html
# Teszt: AOOTest-676_Apply_Numbering_from_menu.html

Feature: Bullets and Numbering Formatting

Background:
  Given a new Text Document is open
  And some paragraphs are input

Scenario: Apply Bullets from menu
  When I move the cursor to a paragraph
  And I select menu Format then Bullets and Numbering then Bullets tab
  Then the Bullets style is applied to the paragraph
  When I reopen Bullets and Numbering dialog
  And I select another style and click OK
  Then the new Bullets style is applied to the paragraph
  When I select multi paragraphs
  And I apply Bullets
  Then the Bullets style is applied to the paragraphs
  When I apply different Bullets to other paragraphs
  Then the Bullets styles are applied to the paragraphs

Scenario: Apply Outline to paragraph
  When I move the cursor to a paragraph
  And I select menu Format then Bullets and Numbering in Outline tab
  Then the Outline style is applied to the paragraph
  When I move the cursor to the end of the paragraph
  And I press Enter and press Tab key
  Then Level 2 is created
  When I input some text and press Enter and press Tab key
  Then Level 3 is created
  When I perform the level creation steps several times
  Then the sub levels are created
  When I select all levels
  And I apply another Outline
  Then the Outline style is applied to the paragraphs

Scenario: Apply Graphic to paragraph
  When I move the cursor to a paragraph
  And I select menu Format then Bullets and Numbering in Graphics tab
  Then the Graphic style is applied to the paragraph
  When I reopen Bullets and Numbering dialog
  And I select another Graphic style and click OK
  Then the new Graphic style is applied to the paragraph
  When I select multi paragraphs
  And I apply Graphic style
  Then the Graphic style is applied to the paragraphs
  When I apply different Graphic to other paragraphs
  Then the Graphic styles are applied to the paragraphs

Scenario: Apply Bullets from toolbar
  Given the Context Sensitive bar is shown
  When I move the cursor to a paragraph
  And I click Bullets icon from toolbar
  Then the default Bullets style is applied to the paragraph
  When I click Bullets icon from toolbar again
  Then the Bullets style is removed
  When I select multi paragraphs
  And I click Bullets icon from toolbar
  Then the default Bullets style is applied to the paragraphs
  When I click Bullets icon from toolbar again
  Then the default Bullets styles are removed

Scenario: Apply Numbering from menu
  When I move the cursor to a paragraph
  And I select menu Format then Bullets and Numbering in Numbering type tab
  Then the Numbering style is applied to the paragraph
  When I reopen Bullets and Numbering dialog
  And I select another style and click OK
  Then the new Numbering style is applied to the paragraph
  When I select multi paragraphs
  And I apply Numbering
  Then the Numbering style is applied to the paragraphs
  When I apply different Numbering to other paragraphs
  Then the Numbering styles are applied to the paragraphs
