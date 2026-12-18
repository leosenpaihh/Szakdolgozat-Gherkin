# Csoport: 138
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1939_Animation-Extrance-Boomerang_Effect.html
# Teszt: AOOTest-82_TOCSettings-CommentOnTOC.html

Feature: Check OOXML support and TOC settings in AOO

Background: 
  Given I have an apache.org account
  And I have downloaded the sample file locally

Scenario: Verify Boomerang Effect Extrance Animation in AOO
  Given I open the sample document FFCMS2007FFCSD_Animation_Boomerang0010.pptx in MS PowerPoint 2007
  When I play it by main menu or press F5
  Then I see the animation effect
  And I open it in AOO
  Then it can be opened successfully
  When I play it by main menu or press F5
  Then it displays the same between MS PowerPoint and AOO Impress

Scenario: Add comment against TOC and verify in AOO
  Given I start AOO and open the sample file
  Then the sample file was opened successfully
  When I check the TOC on the first page
  Then TOC in AOO is the same as that in MS Word 2003
  When I save it as DOC format
  Then it saves successfully
  When I close the new saved DOC file and repeat the steps for the new saved DOC file in AOO
  Then the result is the same as corresponding steps
  When I reopen the new saved DOC file in MS Word 2003
  Then TOC displays well, the same as the original doc file in MS Word 2003
  Given I open the original sample file in AOO writer
  Then the sample file was opened successfully
  When I save it as ODT format
  And I close and reopen the new saved ODT file in AOO
  Then TOC in AOO is the same as that in MS Word 2003
