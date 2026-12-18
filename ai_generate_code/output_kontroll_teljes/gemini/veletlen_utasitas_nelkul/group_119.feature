# Csoport: 119
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-674_Apply_Bullets_from_toolbar.html
# Teszt: AOOTest-1953_Animation-Extrance-Checkerboard_Across_Direction_Effect.html

Feature: Apply Bullets from toolbar

Scenario: Apply and remove bullets on single and multiple paragraphs
Given I have a new text document
And I have input some paragraphs and the Context Sensitive bar is shown
When I move the cursor into a paragraph
And I click the Bullets icon from the toolbar
Then the default Bullets style is applied to the paragraph
When I click the Bullets icon from the toolbar again
Then the Bullets style is removed
When I select multiple paragraphs
And I click the Bullets icon from the toolbar
Then the default Bullets style is applied to the paragraphs
When I click the Bullets icon from the toolbar again
Then the Bullets styles are removed

Feature: Animation Entrance Checkerboard Across Direction Effect

Scenario: Verify OOXML Checkerboard Across Direction Entrance Animation Effect compatibility
Given I have the sample document FFCMS2007FFCSD_Animation_Checkerboard0010.pptx
And I play the document in MS PowerPoint 2007 to observe the animation effect
When I open the document in AOO
Then it can be opened successfully
When I play the document in AOO Impress using the main menu or F5
Then it displays the same effect as seen in MS PowerPoint
