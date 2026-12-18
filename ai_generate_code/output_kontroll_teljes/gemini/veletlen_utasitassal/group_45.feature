# Csoport: 45
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1839_Animation-Emphasis-Basic-Color_Pluse_Effect.html
# Teszt: AOOTest-1961_Footnotes_Endnotes_chart.html
# Teszt: AOOTest-167_PureText-FontName.html
# Teszt: AOOTest-96_Table-RepeatHeading.html

Feature: OOXML and Document Formatting Compatibility

Scenario Outline: Check OOXML support for advanced features in AOO
Given I have access to the sample document at <svn_path>
When I open the document in <source_app>
Then I observe the expected behavior or visual state
When I open the document in AOO
Then it opens successfully
And it displays the same effect as in <source_app>

Examples:
| svn_path | source_app |
| https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis/FFCMS2007FFCSD_Animation_Flicker0010.pptx | MS PowerPoint 2007 |
| https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/MS2007FFCSW_CrossReference_Bookmark0000.docx | MS Word 2007 |

Scenario: Verify font name consistency across file formats
Given I open AOO
When I create a new text document
And I set the text font to Times New Roman
And I set 18 different fonts for selected text: Arial Black, Aharoni, Agency FB, Algerian, Andalus, Bodoni MT Black, BatangChe, Britannic Bold, Cooper Black, DaunPenh, Estrangelo Edessa, Wingdings, Rage Italic, Symbol, Tw Cen MT Condensed Extra Bold, Vivaldi, SimSun, Lucida Bright
And I save the document as ODT, close and reopen it
Then the font names match the settings
And I save the document as DOC, close and reopen it
Then the font names match the settings
And I close AOO

Scenario: Verify table repeat heading functionality
Given I open AOO
When I create a new writer document
And I insert a table and set the first row as a repeating heading
And I save the document as ODT, close and reopen it
Then the first row remains a repeating heading
And I close AOO
