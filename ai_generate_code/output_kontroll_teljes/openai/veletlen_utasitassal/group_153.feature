# Csoport: 153
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1838_Animation-Emphasis-Basic-Pluse_Effect.html
# Teszt: AOOTest-1776_Text_Direction.html
# Teszt: AOOTest-169_PureText-Hyperlink.html

Feature: Animation and Text Direction Support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check OOXML support for specific features in AOO
    When I open the sample document "<document>" in "<application>"
    Then it can be opened successfully
    When I play it in "<application>" by main menu (or press F5)
    Then it displays the same between "<application>" and AOO Impress

    Examples:
      | document                                                | application          |
      | FFCMS2007FFCSD_Animation_FlashBulb0010.pptx           | MS PowerPoint 2007   |
      | MS2007FFCSC_CellStyle_TextDirection.xlsx               | MS Excel 2007       |

  Scenario: Test setting text as object hyperlink
    Given I open AOO
    When I create a new writer document
    Then it is created successfully
    When I save to odt, close, and reopen to check the pure text hyperlink
    Then the default language is "en"
    When I save to doc, close, and reopen to check the pure text hyperlink
    Then the default language is "en"
    When I close AOO
