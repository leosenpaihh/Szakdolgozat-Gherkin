# Csoport: 45
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1839_Animation-Emphasis-Basic-Color_Pluse_Effect.html
# Teszt: AOOTest-1961_Footnotes_Endnotes_chart.html
# Teszt: AOOTest-167_PureText-FontName.html
# Teszt: AOOTest-96_Table-RepeatHeading.html

Feature: AOO Document Animation and Formatting Support

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check OOXML support in AOO
    Given I open the sample document <document> in <application>
    When I play the document
    Then I should see the animation effect is the same in both <application> and AOO

    Examples:
      | document                                                | application          |
      | FFCMS2007FFCSD_Animation_Flicker0010.pptx              | MS PowerPoint 2007   |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx          | MS Word 2007        |

  Scenario Outline: Check font name consistency in AOO
    Given I open AOO
    When I create a new text document
    And I input some text and set the font name to <fontname>
    Then I should save to <format> and check the font name
    And it should match the setting

    Examples:
      | fontname       | format |
      | Times New Roman| odt    |
      | Arial Black    | odt    |
      | Aharoni       | odt    |
      | Agency FB      | odt    |
      | Algerian       | odt    |
      | Andalus        | odt    |
      | Bodoni MT Black| odt    |
      | BatangChe      | odt    |
      | Britannic Bold | odt    |
      | Cooper Black    | odt    |
      | DaunPenh      | odt    |
      | Estrangelo Edessa| odt |
      | Wingdings      | odt    |
      | Rage Italic    | odt    |
      | Symbol         | odt    |
      | Tw Cen MT      | odt    |
      | Vivaldi        | odt    |
      | SimSun         | odt    |
      | Lucida Bright  | odt    |

  Scenario: Test repeat heading in table
    Given I open AOO
    When I create a new writer document
    And I insert a table and set the first row as repeating heading
    Then I should save to odt and check the table heading
    And the first row should be recognized as a repeating heading
    And I should close AOO
