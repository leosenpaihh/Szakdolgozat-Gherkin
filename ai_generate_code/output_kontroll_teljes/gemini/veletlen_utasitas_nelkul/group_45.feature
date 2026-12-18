# Csoport: 45
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1839_Animation-Emphasis-Basic-Color_Pluse_Effect.html
# Teszt: AOOTest-1961_Footnotes_Endnotes_chart.html
# Teszt: AOOTest-167_PureText-FontName.html
# Teszt: AOOTest-96_Table-RepeatHeading.html

Feature: OOXML and ODF compatibility and feature verification

  Scenario: AOOTest-1839 Check OOXML PowerPoint support with Color Pulse Basic Emphasis Animation Effect
    Given the user has an apache.org account
    And the user has the sample document FFCMS2007FFCSD_Animation_Flicker0010.pptx
    When the user opens the document in MS PowerPoint 2007 and plays the animation
    And the user opens the document in AOO
    And the user plays the animation in AOO Impress
    Then the animation effect displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1961 Check OOXML Word support with Footnotes and Endnotes in chart
    Given the user has an apache.org account
    And the user has the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx
    When the user opens the document in MS Word 2007
    And the user opens the document in AOO
    Then the bookmark as cross reference displays the same between MS Word and AOO Writer

  Scenario Outline: AOOTest-167 Test setting different font names
    Given AOO is open
    When the user creates a new text document
    And the user sets text font name as <font_name>
    And the user saves the document to <format>
    And the user closes and reopens the document
    Then the font name should be the same as the setting
    And the user closes AOO

    Examples:
      | font_name | format |
      | Times New Roman | odt |
      | Arial Black | odt |
      | Aharoni | odt |
      | Agency FB | odt |
      | Algerian | odt |
      | Andalus | odt |
      | Bodoni MT Black | odt |
      | BatangChe | odt |
      | Britannic Bold | odt |
      | Cooper Black | odt |
      | DaunPenh | odt |
      | Estrangelo Edessa | odt |
      | Wingdings | odt |
      | Rage Italic | odt |
      | Symbol | odt |
      | Tw Cen MT Condensed Extra Bold | odt |
      | Vivaldi | odt |
      | SimSun | odt |
      | Lucida Bright | odt |
      | Times New Roman | doc |

  Scenario: AOOTest-96 Test set table first row as repeat heading
    Given AOO is open
    When the user creates a new writer document
    And the user inserts a table and sets the first row as a repeating heading
    And the user saves the document to odt
    And the user closes and reopens the document
    Then the table first row is a repeating heading
    And the user closes AOO
