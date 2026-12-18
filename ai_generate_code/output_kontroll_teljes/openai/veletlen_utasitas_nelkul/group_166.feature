# Csoport: 166
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1803_Character_position.html
# Teszt: AOOTest-1875_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Full_Spin_Amount_Effect.html
# Teszt: AOOTest-105_PureText-Bakground_color.html
# Teszt: AOOTest-250_Graphic_Bullet-Export-Indent.html

Feature: Check OOXML support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Check Character position in MS Word support in AOO
    Given I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_position/" in MS Word 2007
    When I open it in AOO
    Then it can be opened successfully
    And the following character styles in step 1 and step 2 display the same in step 2 as in step 1
    And it displays same between MS Word and AOO Writer

  Scenario: Check Spin Clockwise Direction Full Spin Amount Animation in AOO
    Given I open the sample document "FFCMS2007FFCSD_Animation_Spin0030.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    When I play it by main menu (or press F5)
    Then I see the animation effect
    And I open it in AOO
    And it can be opened successfully
    And I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: Set and check character background color for pure text
    Given I open AOO
    When I create a new writer document
    Then it is created successfully
    And I insert some text and set background color
    Then the setting is successful
    When I save to odt, close, and reopen to check the text background color
    Then it is the same as in step 2
    When I save to doc, close, and reopen to check the text background color
    Then it is the same as in step 2
    When I close AOO
    Then it closes successfully

  Scenario: Export symphony document containing graphic bullets to MS Word 2003
    Given I open the sample file with Symphony
    Then I can open it and all bullets display well
    When I go to page 6, insert some text between two lines with an increase indent of 22 times
    Then a bullet will be added automatically beyond this text
    When I select some graphic bullet with an increase indent of 2 times and modify it to another format graphic bullet
    Then I can modify it successfully
    When I select some graphic bullet with an increase indent of 1 time and delete it
    Then I can delete it successfully
    When I undo all previous steps and then redo all previous steps
    Then the undo/redo is okay
    When I save the sample file in *.doc type and reopen it with Symphony
    Then I can reopen it and all graphic bullets display well
    When I close the sample file and reopen it with MS Word 2003
    Then I can reopen it and all graphic bullets display well
