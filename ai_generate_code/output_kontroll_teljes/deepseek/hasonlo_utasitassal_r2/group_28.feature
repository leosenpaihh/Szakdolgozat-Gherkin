# Csoport: 28
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-673_Apply_Bullets_from_menu.html
# Teszt: AOOTest-678_Apply_Outline_to_paragraph.html
# Teszt: AOOTest-675_Apply_Graphic_to_paragraph.html
# Teszt: AOOTest-674_Apply_Bullets_from_toolbar.html
# Teszt: AOOTest-676_Apply_Numbering_from_menu.html

Feature: Apply Bullets, Numbering, Outline, and Graphic Styles to Paragraphs

Background:
Given a new Text Document is created
And some paragraphs are entered

Scenario: Apply Bullets style from menu
When the cursor is placed in one paragraph and Format > Bullets and Numbering > Bullets tab is selected
Then the Bullets style is applied to the paragraph
When the Bullets and Numbering dialog is reopened, another style is selected, and OK is clicked
Then the new Bullets style is applied to the paragraph
When multiple paragraphs are selected and Bullets is applied
Then the Bullets style is applied to the paragraphs
When different Bullets styles are applied to other paragraphs
Then the Bullets styles are applied to the paragraphs

Scenario: Apply Outline style to paragraph
When the cursor is placed in one paragraph and Format > Bullets and Numbering > Outline tab is selected
Then the Outline style is applied to the paragraph
When the cursor is moved to the end of the paragraph, Enter is pressed, and Tab is pressed
Then Level 2 is created
When some text is entered, Enter is pressed, and Tab is pressed
Then Level 3 is created
When the previous step is repeated several times
Then the sub levels are created
When all levels are selected and another Outline style is applied
Then the Outline style is applied to the paragraphs

Scenario: Apply Graphic style to paragraph
When the cursor is placed in one paragraph and Format > Bullets and Numbering > Graphics tab is selected
Then the Graphic style is applied to the paragraph
When the Bullets and Numbering dialog is reopened, another Graphic style is selected, and OK is clicked
Then the new Graphic style is applied to the paragraph
When multiple paragraphs are selected and Graphic style is applied
Then the Graphic style is applied to the paragraphs
When different Graphic styles are applied to other paragraphs
Then the Graphic styles are applied to the paragraphs

Scenario: Apply Bullets from toolbar
Given the Context Sensitive bar is shown
When the cursor is placed in one paragraph and the Bullets icon is clicked from the toolbar
Then the default Bullets style is applied to the paragraph
When the Bullets icon is clicked from the toolbar again
Then the Bullets style is removed
When multiple paragraphs are selected and the Bullets icon is clicked from the toolbar
Then the default Bullets style is applied to the paragraphs
When the Bullets icon is clicked from the toolbar again
Then the default Bullets styles are removed

Scenario: Apply Numbering from menu
When the cursor is placed in one paragraph and Format > Bullets and Numbering > Numbering type tab is selected
Then the Numbering style is applied to the paragraph
When the Bullets and Numbering dialog is reopened, another style is selected, and OK is clicked
Then the new Numbering style is applied to the paragraph
When multiple paragraphs are selected and Numbering is applied
Then the Numbering style is applied to the paragraphs
When different Numbering styles are applied to other paragraphs
Then the Numbering styles are applied to the paragraphs
