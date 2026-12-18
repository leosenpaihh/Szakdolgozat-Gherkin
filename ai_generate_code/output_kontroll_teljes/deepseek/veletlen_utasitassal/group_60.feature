# Csoport: 60
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1999_Animation-Extrance-Fly_In_From_Bottom_Effect.html
# Teszt: AOOTest-1946_Cross_reference_figure.html

Feature: OOXML Animation and Cross Reference Support in AOO

  Scenario: Check OOXML MS PowerPoint support with Fly In From Bottom Effect Entrance Animation Effect in AOO
    Given the sample document FFCMS2007FFCSD_Animation_Fly0010.pptx is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or by pressing F5
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Check OOXML MS Word support with Cross Reference figure feature in AOO
    Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
    And the bookmark as cross reference is checked
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the bookmark as cross reference is checked in AOO Writer
    Then it displays the same between MS Word and AOO Writer
