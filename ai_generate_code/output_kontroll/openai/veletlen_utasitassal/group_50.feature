# Csoport: 50
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1806_Character_space.html
# Teszt: AOOTest-1807_Font_color.html
# Teszt: AOOTest-649_Writer_Chart_Title_Format_DLG_Font.html

Feature: OOXML Support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check OOXML support for character features
    Given I open the sample document <document> in MS Word 2007
    When I check the character styles in step 1 and step 2
    Then it displays the same between MS Word and AOO Writer

    Examples:
      | document                                                       |
      | FFCMS2007FFCSW_CharacterStyle_CharacterSpacing0000.docx     |
      | FFCMS2007FFCSW_CharacterStyle_Font0000.docx                  |

  Scenario: Format Chart Title in Writer
    Given I create a new text document
    When I create a chart of any type in the new document
    And I choose "Titles..." from the Main Menu
    Then the dialog 'Titles' should show up correctly
    And I input 'This case' in the input field 'X axis'
    And I press the 'OK' button
    Then the dialog should close correctly
    And I right click on the new title
    Then the context menu should show up correctly
    And I choose "Format Title..."
    Then the dialog 'X Axis Title' should show up correctly
    And I switch to the 'Font' tab
    And I choose 'Candara' in the 'Font' list box
    And I choose 'Bold Italic' in the 'Style' list box
    And I choose '15' in the 'Size' list box
    And I press the 'Reset' button
    Then all changes in previous steps should be discarded
    And I repeat the font selection steps
    And I press the 'OK' button
    Then the dialog 'X Axis Title' should close correctly
    And I choose "Format Selection..." from the Main Menu
    Then the dialog 'X Axis Title' should show up correctly
    And I press the 'Cancel' button
    Then the dialog 'X Axis Title' should close correctly
