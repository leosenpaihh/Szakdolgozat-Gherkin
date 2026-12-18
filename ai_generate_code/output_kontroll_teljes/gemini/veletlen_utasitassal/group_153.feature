# Csoport: 153
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1838_Animation-Emphasis-Basic-Pluse_Effect.html
# Teszt: AOOTest-1776_Text_Direction.html
# Teszt: AOOTest-169_PureText-Hyperlink.html

Feature: OOXML and Document Compatibility Testing

  Scenario Outline: Verify OOXML animation and formatting support in AOO
    Given I have access to the sample document at <url>
    When I open the document in <application>
    And I play the presentation or check the styling
    Then it should display the same as in MS PowerPoint or MS Excel

    Examples:
      | url | application |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis/FFCMS2007FFCSD_Animation_FlashBulb0010.pptx | AOO Impress |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/MS2007FFCSC_CellStyle_TextDirection.xlsx | AOO Calc |

  Scenario: Test pure text hyperlink persistence in AOO Writer
    Given I open AOO
    When I create a new writer document
    And I set text as an object hyperlink
    And I save the document as ODT, close, and reopen it
    Then the pure text hyperlink should be preserved
    When I save the document as DOC, close, and reopen it
    Then the pure text hyperlink should be preserved
    And I close AOO
