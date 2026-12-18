# Csoport: 28
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-673_Apply_Bullets_from_menu.html
# Teszt: AOOTest-678_Apply_Outline_to_paragraph.html
# Teszt: AOOTest-675_Apply_Graphic_to_paragraph.html
# Teszt: AOOTest-674_Apply_Bullets_from_toolbar.html
# Teszt: AOOTest-676_Apply_Numbering_from_menu.html

Feature: Apply Bullets, Numbering, Outline, and Graphics to paragraphs

Scenario: AOOTest-673 Apply Bullets from menu
  Given a new Text Document
  And some paragraphs are input
  When the cursor is moved into one paragraph and menu Format-Bullets and Numbering-Bullets tab is selected
  Then the Bullets style is applied to the paragraph
  When the Bullets and Numbering dialog is reopened and another style is selected and OK is clicked
  Then the new Bullets style is applied to the paragraph
  When multi paragraphs are selected and Bullets is applied
  Then the Bullets style is applied to the paragraphs
  When different Bullets are applied to other paragraphs
  Then the Bullets styles are applied to the paragraphs

Scenario: AOOTest-678 Apply Outline to paragraph
  Given a new Text Document
  And some paragraphs are input
  When the cursor is moved into one paragraph and menu Format-Bullets and Numbering in Outline tab is selected
  Then the Outline style is applied to the paragraph
  When the cursor is moved to the end of the paragraph, Enter is pressed, and Tab key is pressed
  Then Level 2 is created
  When some text is input, Enter is pressed, and Tab key is pressed
  Then Level 3 is created
  When step 4 is done several times
  Then the sub levels are created
  When all levels are selected and another Outline is applied
  Then the Outline style is applied to the paragraphs

Scenario: AOOTest-675 Apply Graphic to paragraph
  Given a new Text Document
  And some paragraphs are input
  When the cursor is moved into one paragraph and menu Format-Bullets and Numbering in Graphics tab is selected
  Then the Graphic style is applied to the paragraph
  When the Bullets and Numbering dialog is reopened and another Graphic style is selected and OK is clicked
  Then the new Graphic style is applied to the paragraph
  When multi paragraphs are selected and Graphic style is applied
  Then the Graphic style is applied to the paragraphs
  When different Graphic is applied to other paragraphs
  Then the Graphic styles are applied to the paragraphs

Scenario: AOOTest-674 Apply Bullets from toolbar
  Given a new Text Document
  And some paragraphs are input and the Context Sensitive bar is shown
  When the cursor is moved into one paragraph and the Bullets icon is clicked from the toolbar
  Then the default Bullets style is applied to the paragraph
  When the Bullets icon is clicked from the toolbar again
  Then the Bullets style is removed
  When multi paragraphs are selected and the Bullets icon is clicked from the toolbar
  Then the default Bullets style is applied to the paragraphs
  When the Bullets icon is clicked from the toolbar again
  Then the default Bullets styles are removed

Scenario: AOOTest-676 Apply Numbering from menu
  Given a new Text Document
  And some paragraphs are input
  When the cursor is moved into one paragraph and menu Format-Bullets and Numbering in Numbering type tab is selected
  Then the Numbering style is applied to the paragraph
  When the Bullets and Numbering dialog is reopened and another style is selected and OK is clicked
  Then the new Numbering style is applied to the paragraph
  When multi paragraphs are selected and Numbering is applied
  Then the Numbering style is applied to the paragraphs
  When different Numbering is applied to other paragraphs
  Then the Numbering styles are applied to the paragraphs
