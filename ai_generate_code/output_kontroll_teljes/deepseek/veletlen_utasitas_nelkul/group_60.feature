# Csoport: 60
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1999_Animation-Extrance-Fly_In_From_Bottom_Effect.html
# Teszt: AOOTest-1946_Cross_reference_figure.html

Feature: OOXML Support in AOO

  Scenario: AOOTest-1999 Animation Entrance Fly In From Bottom Effect
    Given an apache.org account to get the sample document
    When the sample document FFCMS2007FFCSD_Animation_Fly0010.pptx is opened in MS PowerPoint 2007 and played by main menu or pressing F5
    And the animation effect is observed
    When the same document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1946 Cross reference figure
    Given an apache.org account to get the sample document
    When the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
    And the screenshot MS2007FFCSW_CrossReference_Bookmark0000.jpg is observed
    When the same document is opened in AOO
    Then it can be opened successfully
    When the bookmark as cross reference is checked in both steps
    Then it displays the same between MS Word and AOO Writer
