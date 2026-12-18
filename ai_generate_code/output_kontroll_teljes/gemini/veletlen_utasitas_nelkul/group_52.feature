# Csoport: 52
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-2013_Form_CheckBoxFormField.html
# Teszt: AOOTest-1937_Animation-Extrance-Blinds_Horizontal_Direction_Effect.html
# Teszt: AOOTest-76_TOCSettings-MaxOutlineLevels.html

Feature: OOXML Support and TOC Functionality Verification

Scenario: Check OOXML MS Word CheckBoxFormField support
Given I have an apache.org account to access the sample document FFCMS2007FFCSW_Comments_Macro.docx
When I open the document in MS Word 2007
And I open the document in AOO
Then the document should be opened successfully
And the comments for macro should display and act the same between MS Word and AOO Writer

Scenario: Check OOXML MS PowerPoint Blinds Horizontal Direction Effect support
Given I have an apache.org account to access the sample document FFCMS2007FFCSD_Animation_Blinds0010.pptx
When I open the document in MS PowerPoint 2007
And I play the animation
And I open the document in AOO
Then the document should be opened successfully
And the animation effect should display the same between MS PowerPoint and AOO Impress

Scenario: Verify TOC with max outline levels
Given I have downloaded the sample file locally
When I start AOO and open the sample file
Then the sample file should be opened successfully
And the TOC should be the same as that in MS Word 2003
When I save it as DOC format
Then it should be saved successfully
When I close and reopen the new saved DOC file in AOO
Then the result should be the same as the original
And the TOC should display correctly in MS Word 2003
When I open the original sample file in AOO writer
And I save it as ODT format
And I close and reopen the new saved ODT file in AOO
Then the TOC in AOO should be the same as that in MS Word 2003
