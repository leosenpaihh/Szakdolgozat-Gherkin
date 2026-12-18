# Csoport: 56
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-101_Table-TableBorderSpacingtoContent.html
# Teszt: AOOTest-1976_Animation-Extrance-Crawl_From_Right_Direction_Effect.html

Feature: Table border spacing to content settings

Scenario: Verify table border spacing to content in ODT and DOC formats
  Given I have a new writer document
  When I insert a table and set all table cell border spacing to content
  And I save to odt, close and reopen to check the table cell border spacing to content
  And I save to doc, close and reopen to check the table cell spacing to content
  Then the table settings should be preserved as per initial configuration
  And I close AOO

Feature: OOXML PowerPoint animation support

Scenario: Check Crawl From Right Direction Entrance Animation Effect in AOO
  Given I have the sample document FFCMS2007FFCSD_Animation_Crawl0030.pptx from svn
  When I open the document in AOO
  And I play the animation by main menu
  Then the animation effect should be displayed consistently between MS PowerPoint and AOO Impress
