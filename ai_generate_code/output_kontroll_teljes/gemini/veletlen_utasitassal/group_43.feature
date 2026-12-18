# Csoport: 43
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-272_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_Properties_SC.html
# Teszt: AOOTest-1997_Animation-Extrance-Flip_Effect.html
# Teszt: AOOTest-1851_Animation-Emphasis-Basic-Lighten_Effect.html
# Teszt: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html

Feature: Usability and Compatibility Enhancements

  Background:
    Given Asian languages support is enabled

  Scenario Outline: Verify height of pull-down lists in Format Cells and Sidebar
    Given I have input some text
    And I open the <location>
    When I access the <tab>
    Then the pull-down list height for <element> should be 7 rows

    Examples:
      | location              | tab          | element                                     |
      | Format Cells dialog   | Font         | Font pull down lists                        |
      | Format Cells dialog   | Font         | Size pull down lists                        |
      | Format Cells dialog   | Font         | Language pull down lists                    |
      | Format Cells dialog   | Font Effects | Underlining pull down list                  |
      | Text properties sidebar | Font       | Font pull down lists                        |
      | Text properties sidebar | Font       | Size pull down lists                        |
      | Text properties sidebar | Font       | Language pull down lists                    |
      | Text properties sidebar | Font Effects | Underlining pull down list                  |

  Scenario Outline: Verify OOXML animation compatibility
    Given I have the sample document <file_name>
    When I open the document in AOO Impress
    And I play the animation using the main menu
    Then the animation display should be identical to MS PowerPoint 2007

    Examples:
      | file_name                         |
      | FFCMS2007FFCSD_Animation_Flip0010.pptx |
      | FFCMS2007FFCSD_Animation_Lighten0010.pptx |

  Scenario: Verify Built-in TOC styles compatibility with MS Word 2003
    Given I have the TOC sample document
    When I check the TOC in the first page
    Then the TOC appearance should match MS Word 2003
    And Ctrl+Click on a TOC entry should navigate to the corresponding content
    When I update the TOC
    Then the TOC should remain consistent with its previous state
