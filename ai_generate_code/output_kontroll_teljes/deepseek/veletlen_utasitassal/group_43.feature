# Csoport: 43
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-272_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_Properties_SC.html
# Teszt: AOOTest-1997_Animation-Extrance-Flip_Effect.html
# Teszt: AOOTest-1851_Animation-Emphasis-Basic-Lighten_Effect.html
# Teszt: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html

Feature: Pull down list height and text properties

Scenario: Verify pull down list height in Format Cells dialog and Text properties sidebar
  Given a new spreadsheet document
  And enabled Asian languages support
  When I input some texts and open the Format Cells dialog
  And I switch to the Font tab page
  Then the height of the 2 Font pull down lists is 7 rows
  And the height of the 2 Size pull down lists is 7 rows
  And the height of the 2 Language pull down lists is 7 rows
  When I switch to the Font Effects tab page
  Then the height of the Underlining pull down list is 7 rows
  When I repeat these checks with the Text properties sidebar
  Then all pull down lists height and scroll bar are correct

Feature: OOXML animation effects support in Impress

Scenario Outline: Verify <effect> animation effect displays same as MS PowerPoint
  Given the sample document <document> from the OOXML animation test data
  When I open the sample document in MS PowerPoint 2007 and play it
  And I open the sample document in AOO
  Then it can be opened successfully
  When I play it by main menu in AOO Impress
  Then it displays same between MS PowerPoint and AOO Impress

  Examples:
    | effect                  | document                                              |
    | Flip Effect             | FFCMS2007FFCSD_Animation_Flip0010.pptx                |
    | Lighten Basic Emphasis  | FFCMS2007FFCSD_Animation_Lighten0010.pptx             |

Feature: TOC settings built-in format from template

Scenario: Verify built-in TOC style matches MS Word 2003 from template
  Given the sample document with a built-in TOC style from template
  When I check the TOC in the first page and compare with MS Word 2003
  Then the TOC in AOO is same as that in MS Word 2003
  And Ctrl+Click on a TOC entry jumps to the corresponding main content
  When I update the TOC
  Then the TOC after update is same as before update
