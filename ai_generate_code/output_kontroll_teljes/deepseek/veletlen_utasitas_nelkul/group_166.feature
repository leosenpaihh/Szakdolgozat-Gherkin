# Csoport: 166
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1803_Character_position.html
# Teszt: AOOTest-1875_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Full_Spin_Amount_Effect.html
# Teszt: AOOTest-105_PureText-Bakground_color.html
# Teszt: AOOTest-250_Graphic_Bullet-Export-Indent.html

Feature: AOOTest-1803 Character position OOXML support
  Scenario: Check OOXML support with Character position feature
    Given apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx from svn in MS Word 2007
    And Open it in AOO
    Then It can be opened successfully
    And Check the following character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
    And It displays same between MS Word and AOO Writer

Feature: AOOTest-1875 Animation Emphasis Basic Spin Clockwise Direction Full Spin Amount Effect
  Scenario: Check OOXML support with Spin Clockwise Direction Full Spin Amount Basic Emphasis Animation Effect
    Given apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_Spin0030.pptx from svn in MS PowerPoint 2007 Play it by main menu or press F5 and See animation effect
    And Open it in AOO
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

Feature: AOOTest-105 PureText Background color
  Scenario: Set character background color and verify save reopen
    When new a writer document
    Then new successfully
    When insert some text and set background color
    Then setting successfully
    When save to odt close and reopen to check the text background color
    Then same with step 2
    When save to doc close and reopen to check the text background color
    Then same with step 2
    When close AOO
    Then close successfully

Feature: AOOTest-250 Graphic Bullet Export Indent
  Scenario: Symphony document containing graphic bullets can be exported into MS word 2003 correctly
    When open the sample file with symphony
    Then can open it and all bullets display well
    When go to page 6 insert some text between two line text with increase indent 22 times
    Then bullet will be added automatically beyond this text
    When select some graphic bullet with increase indent 2 times and modify it to other format graphic bullet
    Then can modify it successfully
    When select some graphic bullet with increase indent 1 time and delete it
    Then can delete successfully
    When undo all previous steps then redo all previous steps
    Then undo redo ok
    When save the sample file in doc type then reopen it with symphony
    Then can reopen it and all graphic bullet display well
    When close the sample file and reopen it with MS word 2003
    Then can reopen it and all graphic bullet display well
