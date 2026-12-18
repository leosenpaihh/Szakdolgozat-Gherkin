# Csoport: 113
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-2001_Animation-Extrance-Fly_In_From_Right_Effect.html
# Teszt: AOOTest-1988_Input_Data_In_Table.html
# Teszt: AOOTest-1867_Comments_bullet.html

Feature: OOXML support in Apache OpenOffice

  Scenario: Fly In From Right Effect Entrance Animation
    Given an apache.org account to access the sample document
    When the sample document FFCMS2007FFCSD_Animation_Fly0030.pptx is opened in MS PowerPoint 2007 and played by main menu or F5
    Then the animation effect is observed
    When the same document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Input Data In Table
    When the sample document FFCMS2007FFCSD_Animation_Diamond0010.pptx is opened in MS PowerPoint 2007 and played by main menu or F5
    Then the animation effect is observed
    When the same document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Comments with Bullet
    Given an apache.org account to access the sample document
    When the sample document FFCMS2007FFCSW_Comment_bullets0000.docx is opened in MS Word 2007
    Then the bullet text in comment is observed
    When the same document is opened in AOO
    Then it can be opened successfully
    When the bullet text in comment is checked in AOO Writer
    Then it displays the same between MS Word and AOO Writer
