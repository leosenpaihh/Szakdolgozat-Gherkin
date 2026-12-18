# Csoport: 52
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-2013_Form_CheckBoxFormField.html
# Teszt: AOOTest-1937_Animation-Extrance-Blinds_Horizontal_Direction_Effect.html
# Teszt: AOOTest-76_TOCSettings-MaxOutlineLevels.html

Feature: OOXML and Document Compatibility Testing

Scenario Outline: Verify document feature support in AOO
Given I have an apache.org account for document access
When I open the sample document <sample_file> from <repository_path> in <ms_application>
And I play or check the document features
And I open the same document in AOO
Then the document opens successfully
And the feature displays and acts the same in AOO as in <ms_application>

Examples:
| sample_file | repository_path | ms_application |
| FFCMS2007FFCSW_Comments_Macro.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ | MS Word 2007 |
| FFCMS2007FFCSD_Animation_Blinds0010.pptx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis | MS PowerPoint 2007 |

Scenario: Verify TOC with max outline levels across formats
Given I have downloaded the sample TOC file locally
When I open the sample file in AOO
Then the TOC in AOO matches the TOC in MS Word 2003
When I save the file as DOC format and reopen it in AOO
Then the TOC displays correctly as it did in the original file
When I open the saved DOC file in MS Word 2003
Then the TOC display is the same as the original doc file
When I open the original sample file in AOO
And I save it as ODT format
And I close and reopen the new ODT file in AOO
Then the TOC in AOO remains the same as that in MS Word 2003
