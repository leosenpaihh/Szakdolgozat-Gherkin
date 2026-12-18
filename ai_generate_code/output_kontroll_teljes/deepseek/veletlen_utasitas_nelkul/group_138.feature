# Csoport: 138
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1939_Animation-Extrance-Boomerang_Effect.html
# Teszt: AOOTest-82_TOCSettings-CommentOnTOC.html

Feature: Animation Entrance Boomerang Effect and TOC Settings Comment

Scenario: Check OOXML MS PowerPoint support with Boomerang Effect Entrance Animation Effect in AOO
Given an apache.org account is available to get the sample document
When the sample document FFCMS2007FFCSD_Animation_Boomerang0010.pptx is opened from svn in MS PowerPoint 2007 and played by main menu or pressing F5
Then the animation effect is observed as in the attached FFCMS2007FFCSD_Animation_Boomerang0010.avi
When the sample document is opened in AOO
Then it can be opened successfully
When it is played by main menu or pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

Scenario: Add comment against TOC and verify the comment can be shown well when opened in AOO
Given the sample file is downloaded locally
When AOO is started and the sample file is opened
Then the sample file was opened successfully
When the TOC in the first page is checked and compared with that in MS Word 2003
Then the TOC in AOO is same as that in MS Word 2003
When it is saved as DOC format
Then save as successfully
When the new saved DOC file is closed and step 1 and 2 are repeated for the new saved DOC file in AOO
Then same result as corresponding steps
When the new saved DOC file is reopened in MS Word 2003
Then the TOC displays well, same as the original doc file in MS Word 2003
When the original sample file is opened in AOO writer
Then the sample file was opened successfully
When it is saved as ODT format, closed and reopened in AOO
Then the TOC in AOO is same as that in MS Word 2003
