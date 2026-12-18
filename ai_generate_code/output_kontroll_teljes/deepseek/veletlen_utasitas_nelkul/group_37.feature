# Csoport: 37
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1933_Animation-Extrance-Random_Effect.html
# Teszt: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html

Feature: OOXML Animation and TOC Settings

Scenario: AOOTest-1933 Animation Entrance Random Effect
Given the sample document FFCMS2007FFCSD_Animation_90.pptx is available from svn
When I open the sample document in MS PowerPoint 2007 and play it by main menu or press F5
Then the animation effect is displayed as expected
When I open the sample document in AOO
Then it can be opened successfully
When I play it by main menu or press F5 in AOO Impress
Then it displays the same between MS PowerPoint and AOO Impress

Scenario: AOOTest-68 TOC Settings Built-In Format Formal
Given the sample file for TOC Formal style is available
When I check the TOC in the first page and compare it with that in MS Word 2003
Then the TOC in AOO is the same as that in MS Word 2003
And the jump function works well so that Ctrl+Click on a TOC entry can jump to the corresponding main content
When I update the TOC
Then the TOC after update is the same as before update
