# Csoport: 52
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-2013_Form_CheckBoxFormField.html
# Teszt: AOOTest-1937_Animation-Extrance-Blinds_Horizontal_Direction_Effect.html
# Teszt: AOOTest-76_TOCSettings-MaxOutlineLevels.html

Feature: OOXML and TOC support in AOO

Scenario: Check OOXML Form CheckBoxFormField support in AOO
Given an apache.org account is available to get the sample document
When the sample document FFCMS2007FFCSW_Comments_Macro.docx is opened in MS Word 2007
And the sample document is opened in AOO
Then it can be opened successfully
And the comments for macro display and act the same between MS Word and AOO Writer

Scenario: Check OOXML Blinds Horizontal Direction Effect Entrance Animation support in AOO
Given an apache.org account is available to get the sample document
When the sample document FFCMS2007FFCSD_Animation_Blinds0010.pptx is opened in MS PowerPoint 2007 and played by main menu or F5 to see the animation effect
And the sample document is opened in AOO
Then it can be opened successfully
And when played by main menu or F5 it displays the same between MS PowerPoint and AOO Impress

Scenario: Verify TOC with max outline levels can be loaded, exported to DOC and exported to ODT
Given the sample file is downloaded locally
When AOO is started and the sample file is opened
Then the sample file was opened successfully
And the TOC in the first page is the same as that in MS Word 2003
When it is saved as DOC format
Then save as is successful
When the new saved DOC file is closed and steps 1 and 2 are repeated for the new saved DOC file in AOO
Then the same result as corresponding steps
When the new saved DOC file is reopened in MS Word 2003
Then the TOC displays well and is the same as the original doc file in MS Word 2003
When the original sample file is opened in AOO Writer
Then the sample file was opened successfully
When it is saved as ODT format, closed and the new saved ODT file is reopened in AOO
Then the TOC in AOO is the same as that in MS Word 2003
