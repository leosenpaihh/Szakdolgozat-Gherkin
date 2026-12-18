# Csoport: 166
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1803_Character_position.html
# Teszt: AOOTest-1875_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Full_Spin_Amount_Effect.html
# Teszt: AOOTest-105_PureText-Bakground_color.html
# Teszt: AOOTest-250_Graphic_Bullet-Export-Indent.html

Feature: OOXML and document feature support in AOO

  Scenario: Check OOXML MS Word support with Character position feature
    Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx is opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the character styles displayed in AOO Writer are the same as in MS Word

  Scenario: Check OOXML MS PowerPoint support with Basic Spin Clockwise Direction Full Spin Amount Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0030.pptx is opened in MS PowerPoint 2007 and played
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played in AOO Impress it displays the same as in MS PowerPoint

  Scenario Outline: Set character background color for pure text and verify after save and reopen
    Given AOO is opened
    When a new writer document is created
    And some text is inserted and background color is set
    Then setting is successful
    And after saving to <format>, closing and reopening, the text background color is the same as before
    Examples:
      | format |
      | odt    |
      | doc    |

  Scenario: Export symphony document containing graphic bullets into MS Word 2003
    Given the sample file with symphony is opened
    Then it can be opened and all bullets display well
    When on page 6 some text is inserted between two lines and indent is increased 22 times
    Then bullets are added automatically beyond this text
    When some graphic bullet is selected, indent is increased 2 times and it is modified to another format graphic bullet
    Then it can be modified successfully
    When some graphic bullet is selected, indent is increased 1 time and it is deleted
    Then it can be deleted successfully
    When all previous steps are undone and then redone
    Then undo and redo work correctly
    When the sample file is saved in doc type and reopened with symphony
    Then it can be reopened and all graphic bullets display well
    When the sample file is closed and reopened with MS Word 2003
    Then it can be reopened and all graphic bullets display well
