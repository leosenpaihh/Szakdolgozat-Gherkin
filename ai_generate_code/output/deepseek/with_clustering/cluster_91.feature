# Cluster: 91
# AI: DEEPSEEK
# Tesztesetek száma: 4

Feature: List Style Level and Paragraph Style Import Export

  Scenario Outline: Import and export list style with paragraph style at specified level
    Given I launch Apache OpenOffice and create a new writer document
    And I input some text and enable "Styles and Formatting" dialog by pressing F11
    And I select "<list_style_category>" from the toolbar at the top of the dialog
    When I select "<style_name>" style
    And I click "modify..." from the context menu and the "Numbering style" dialog pops up
    And I select a different numbering style from the "Numbering" list box and click "OK" to close the dialog
    And I select some paragraphs and double click style "<style_name>" from "Styles and Formatting" dialog to apply the style
    And I promote the selected paragraphs to level <level> by clicking the promote button from the toolbar <promote_times> times
    Then the modified numbering is applied to the text successfully
    When I save to an odt file and reopen it with Apache OpenOffice and check the numbering
    Then the text in the document shows the same effect as in the previous step

    Examples:
      | list_style_category | style_name      | level | promote_times |
      | List style          | Numbering list 1 | 1     | 0             |
      | List style          | List 4          | 7     | 6             |
      | List style          | List 5          | 9     | 8             |

  Scenario: Import and export defined list with added paragraph style
    Given I launch Apache OpenOffice and create a new writer document
    And I input some text and enable "Styles and Formatting" dialog by pressing F11
    When I click any style and from the context menu select "New" to create a new paragraph style
    And I input "NEW_Paragraph" in the name edit box in the "Organizer" tab and click "OK" to close the dialog
    Then a new paragraph style named "NEW_Paragraph" is successfully created in the paragraph style list
    When I select "NEW_Paragraph" style in the paragraph style list of "Styles and Formatting" dialog
    And I click "Modify" from the context menu and switch to the "Outline & Numbering" tab
    And I select "Level 1" from the "Outline level" list box
    And I select "Numbering 1" from the "Number Style" list box and click "OK" to close the dialog
    And I select some paragraphs and double click style "NEW_Paragraph" from "Styles and Formatting" dialog to apply the style
    Then the selected paragraphs are set to default numbering
    When I save to an odt file and reopen it with Apache OpenOffice and check the numbering
    Then the text in the document shows the same effect as in the previous step