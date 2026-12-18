# Csoport: 45
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1839_Animation-Emphasis-Basic-Color_Pluse_Effect.html
# Teszt: AOOTest-1961_Footnotes_Endnotes_chart.html
# Teszt: AOOTest-167_PureText-FontName.html
# Teszt: AOOTest-96_Table-RepeatHeading.html

Feature: OOXML and document feature support in AOO

  Scenario: AOOTest-1839 Animation Emphasis Basic Color Pluse Effect
    Given a sample document "FFCMS2007FFCSD_Animation_Flicker0010.pptx" from the OOXML MS PowerPoint 2007 animation emphasis test data
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the presentation is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1961 Footnotes and Endnotes chart cross reference
    Given a sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from the OOXML MS Word 2007 cross reference test data
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the bookmark cross reference is checked
    Then it displays the same between MS Word and AOO Writer

  Scenario: AOOTest-167 PureText FontName
    Given AOO is open
    When a new text document is created
    Then it is created successfully
    When some text is input and selected and the font name is set to "Times New Roman"
    Then the font name is set successfully
    When the font name setting is repeated 18 times with "Arial Black", "Aharoni", "Agency FB", "Algerian", "Andalus", "Bodoni MT Black", "BatangChe", "Britannic Bold", "Cooper Black", "DaunPenh", "Estrangelo Edessa", "Wingdings", "Rage Italic", "Symbol", "Tw Cen MT Condensed Extra Bold", "Vivaldi", "SimSun", "Lucida Bright"
    Then the font names are set successfully
    When the document is saved to odt, closed, and reopened
    Then the font name of the text is the same as set in the previous steps
    When the document is saved to doc, closed, and reopened
    Then the font name is the same as set in the previous steps
    When AOO is closed
    Then it is closed successfully

  Scenario: AOOTest-96 Table RepeatHeading
    Given AOO is open
    When a new writer document is created
    Then it is created successfully
    When a table is inserted and the first row is set as repeating heading
    Then it is set successfully
    When the document is saved to odt, closed, and reopened
    Then the table first row is a repeating heading as in the previous step
    When AOO is closed
    Then it is closed successfully
