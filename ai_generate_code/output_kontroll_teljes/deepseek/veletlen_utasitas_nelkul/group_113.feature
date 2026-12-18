# Csoport: 113
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-2001_Animation-Extrance-Fly_In_From_Right_Effect.html
# Teszt: AOOTest-1988_Input_Data_In_Table.html
# Teszt: AOOTest-1867_Comments_bullet.html

Feature: OOXML Animation and Comment Support in AOO

  Scenario: AOOTest-2001 Animation Entrance Fly In From Right Effect
    Given the sample document FFCMS2007FFCSD_Animation_Fly0030.pptx is opened in MS PowerPoint 2007
    When the animation is played by main menu or pressing F5
    Then the animation effect is observed in MS PowerPoint 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1988 Input Data In Table with Diamond Animation
    Given the sample document FFCMS2007FFCSD_Animation_Diamond0010.pptx is opened in MS PowerPoint 2007
    When the animation is played by main menu or pressing F5
    Then the animation effect is observed in MS PowerPoint 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1867 Comments Bullet in MS Word
    Given the sample document FFCMS2007FFCSW_Comment_bullets0000.docx is opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the bullet text in comment is checked in both MS Word and AOO Writer
    Then it displays the same between MS Word and AOO Writer
