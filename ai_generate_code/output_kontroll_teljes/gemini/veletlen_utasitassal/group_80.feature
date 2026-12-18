# Csoport: 80
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1952_Animation-Extrance-Center_Revolve_Effect.html
# Teszt: AOOTest-1810_Font_size.html

Feature: OOXML Document Support Verification

Background:
Given I have an Apache OpenOffice account
And I have access to the SVN test data repository

Scenario Outline: Verify OOXML feature support in Apache OpenOffice
Given I have the sample document "<filename>" from "<path>"
When I open the document in "<application>"
And I play or inspect the document content
Then the document should open successfully
And the display in Apache OpenOffice should match the display in "<application>"

Examples:
| filename | path | application |
| FFCMS2007FFCSD_Animation_CenterRevolve0010.pptx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | MS PowerPoint 2007 |
| FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_size/ | MS Word 2007 |
