# Csoport: 119
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-674_Apply_Bullets_from_toolbar.html
# Teszt: AOOTest-1953_Animation-Extrance-Checkerboard_Across_Direction_Effect.html

Feature: Text Document Bullets and Animation Effect Support

Scenario: Apply and remove bullets from toolbar in text document
  Given a new Text Document is created
  When some paragraphs are input and the Context Sensitive bar is shown
  And the cursor is moved in one paragraph
  And the Bullets icon is clicked from the toolbar
  Then the default Bullets style is applied to the paragraph
  When the Bullets icon is clicked from the toolbar again
  Then the Bullets style is removed
  When multiple paragraphs are selected
  And the Bullets icon is clicked from the toolbar
  Then the default Bullets style is applied to the paragraphs
  When the Bullets icon is clicked from the toolbar again
  Then the default Bullets styles are removed

Scenario: Verify Checkerboard Across Direction Entrance Animation Effect in OOXML
  Given the sample document FFCMS2007FFCSD_Animation_Checkerboard0010.pptx is opened in MS PowerPoint 2007
  And the animation effect is observed by playing the slideshow
  When the sample document is opened in AOO
  Then it can be opened successfully
  When the slideshow is played by main menu or by pressing F5
  Then it displays the same between MS PowerPoint and AOO Impress
