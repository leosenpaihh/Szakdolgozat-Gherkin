# Csoport: 61
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-200_List_Style-Level_1-add_Paragraph_style.html
# Teszt: AOOTest-1779_Animation-Emphasis-Basic-Change_Font_Style_Effect.html

Feature: List Style and Animation Effects in Apache OpenOffice

  Background: 
    Given the user has Apache OpenOffice installed
    
  Scenario Outline: Verify list style of added paragraph style can be imported and exported successfully 
    When <action1>
    And <action2>
    And select "Numbering list 1" style
    And click "modify..." from context menu
    And select a different numbering style from the 'Numbering' list box
    And click "OK" button to close the dialog
    And select some text and double click style 'Numbering 1'
    Then the modified numbering is applied to the text successfully
    And <action3>

    Examples: 
      | action1                                                       | action2                                                 | action3                                   |
      | launch Apache OpenOffice, new a writer document             | input some text, enable "Styles and Formatting" dialog | Save to odt file and reopen it with AOO  |
    
  Scenario: Check OOXML support with Change Font Style Basic Emphasis Animation Effect in AOO
    When Open the sample document FFCMS2007FFCSD_Animation_25.pptx in MS PowerPoint 2007
    And Play it by main menu (or press F5)
    Then it displays the animation effect
    When Open it in AOO
    Then it can be opened successfully
    When Play it by main menu (or press F5)
    Then it displays the same animation effect as in MS PowerPoint
