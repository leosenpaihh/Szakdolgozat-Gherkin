# Csoport: 166
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1803_Character_position.html
# Teszt: AOOTest-1875_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Full_Spin_Amount_Effect.html
# Teszt: AOOTest-105_PureText-Bakground_color.html
# Teszt: AOOTest-250_Graphic_Bullet-Export-Indent.html

Feature: OOXML Support and Document Handling

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check OOXML support with different document types
    When I open the sample document "<document>" in "<application>"
    Then it can be opened successfully
    And I check the feature "<feature>"
    Then it displays the same between "<application>" and AOO

    Examples:
      | document                                                     | application         | feature                                                    |
      | FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx   | MS Word 2007       | Character position                                         |
      | FFCMS2007FFCSD_Animation_Spin0030.pptx                       | MS PowerPoint 2007 | Spin Clockwise Direction Full Spin Amount Basic Emphasis Animation Effect |

  Scenario: Set character background color and check after saving
    Given I open AOO
    When I create a new writer document
    Then the document is created successfully
    And I insert some text and set background color
    Then the background color is set successfully
    When I save the document as ODT and close it
    Then the text background color remains the same after reopening
    When I save the document as DOC and close it
    Then the text background color remains the same after reopening
    And I close AOO successfully

  Scenario: Export graphic bullets and verify in MS Word
    When I open the sample file with Symphony
    Then I can open it and all bullets display well
    When I go to page 6 and insert some text between two lines increasing indent 22 times
    Then a bullet will beadded automatically beyond this text
    When I select some graphic bullets with increased indent 2 times and modify them to another format
    Then I can modify them successfully
    When I select some graphic bullets with increased indent 1 time and delete them
    Then I can delete them successfully
    When I undo all previous steps and then redo all previous steps
    Then the undo/redo is successful
    When I save the sample file in *.doc type and then reopen it with Symphony
    Then I can reopen it and all graphic bullets display well
    When I close the sample file and reopen it with MS Word 2003
    Then I can reopen it and all graphic bullets display well
