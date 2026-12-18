# Csoport: 91
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-200_List_Style-Level_1-add_Paragraph_style.html
# Teszt: AOOTest-206_List_Style-Level_7-add_Paragraph_style.html
# Teszt: AOOTest-208_List_Style-Level_9-add_Paragraph_style.html
# Teszt: AOOTest-210_List_Style-defined_list-add_Paragraph_style.html

Feature: List Style and Paragraph Style Management

  Background:
    Given I launch Apache OpenOffice
    And I create a new writer document

  Scenario Outline: Modify and apply existing list styles
    Given I enable "Styles and Formatting" dialog by pressing "F11"
    And I select "List style" from the toolbar
    When I select the "<style_name>" style
    And I modify the "Numbering style" by selecting a different numbering format
    And I apply the "<style_name>" style to the selected text
    And I promote the paragraphs to level <level> by clicking the promote button <times> times
    Then the modified numbering is applied successfully
    And I save the document as an ODT file
    And I reopen the document
    And the numbering effect is preserved

    Examples:
      | style_name       | level | times |
      | Numbering list 1 | 1     | 0     |
      | List 4           | 7     | 6     |
      | List 5           | 9     | 8     |

  Scenario: Create and apply a new paragraph style with list formatting
    Given I enable "Styles and Formatting" dialog by pressing "F11"
    When I create a new paragraph style named "NEW_Paragraph"
    And I modify "NEW_Paragraph" in the "Outline & Numbering" tab
    And I select "Level 1" from "Outline level"
    And I select "Numbering 1" from "Number Style"
    And I apply "NEW_Paragraph" to selected paragraphs
    Then the paragraphs display the default numbering
    And I save the document as an ODT file
    And I reopen the document
    And the numbering effect is preserved
