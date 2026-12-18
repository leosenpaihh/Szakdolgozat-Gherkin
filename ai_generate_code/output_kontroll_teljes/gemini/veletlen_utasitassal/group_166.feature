# Csoport: 166
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1803_Character_position.html
# Teszt: AOOTest-1875_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Full_Spin_Amount_Effect.html
# Teszt: AOOTest-105_PureText-Bakground_color.html
# Teszt: AOOTest-250_Graphic_Bullet-Export-Indent.html

Feature: Apache OpenOffice OOXML and Document Compatibility Tests

Background:
Given AOO is available for testing

Scenario Outline: Verify OOXML document support in AOO
Given the sample document <document> from <url>
When I open the document in MS Office
And I open the document in AOO
Then the document opens successfully
And the content displays the same in AOO as in MS Office

Examples:
| document                                        | url                                                                                                    |
| FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_position/ |
| FFCMS2007FFCSD_Animation_Spin0030.pptx          | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis/ |

Scenario: Set and verify character background color
Given I have a new writer document
When I insert text and set the background color
And I save the document as ODT, close and reopen it
Then the text background color remains the same
And I save the document as DOC, close and reopen it
Then the text background color remains the same
And I close AOO

Scenario: Verify graphic bullet export and indent functionality
Given I have a symphony document containing graphic bullets
When I open the sample file
And I insert text with increased indent on page 6
And I modify the graphic bullet format
And I delete a graphic bullet
And I perform undo and redo operations
And I save the file as a DOC document
Then the graphic bullets display correctly when reopened in symphony
And the graphic bullets display correctly when reopened in MS Word 2003
