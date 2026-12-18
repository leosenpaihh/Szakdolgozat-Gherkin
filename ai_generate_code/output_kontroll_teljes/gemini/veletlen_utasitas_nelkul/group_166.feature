# Csoport: 166
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1803_Character_position.html
# Teszt: AOOTest-1875_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Full_Spin_Amount_Effect.html
# Teszt: AOOTest-105_PureText-Bakground_color.html
# Teszt: AOOTest-250_Graphic_Bullet-Export-Indent.html

Feature: OOXML Character Position Support
  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Verify character position rendering in AOO
    Given I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx in MS Word 2007
    When I open the document in AOO
    Then it can be opened successfully
    And the character styles display the same between MS Word and AOO Writer

Feature: OOXML Animation Emphasis Support
  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Verify spin clockwise animation effect
    Given I open the sample document FFCMS2007FFCSD_Animation_Spin0030.pptx in MS PowerPoint 2007
    And I play the animation effect
    When I open it in AOO
    Then it can be opened successfully
    And playing it in AOO displays the same effect as in MS PowerPoint

Feature: Character background color persistence
  Background:
    Given AOO is open

  Scenario: Set and check character background color
    Given I have a new writer document
    And I insert some text and set the background color
    When I save to odt, close and reopen
    Then the text background color is the same as the original
    When I save to doc, close and reopen
    Then the text background color is the same as the original
    And I close AOO

Feature: Graphic bullet export to MS Word 2003
  Scenario: Verify graphic bullet export and indent functionality
    Given I open the symphony document containing graphic bullets
    Then I can open it and all bullets display well
    When I go to page 6 and insert text with 22 indentations
    Then a bullet is added automatically
    When I modify a graphic bullet format after 2 indentations
    Then I can modify it successfully
    When I delete a graphic bullet after 1 indentation
    Then I can delete it successfully
    And I undo all steps and redo all steps
    Then the undo and redo actions are successful
    When I save the file as doc and reopen with symphony
    Then I can reopen it and all graphic bullets display well
    When I open the file with MS Word 2003
    Then I can reopen it and all graphic bullets display well
