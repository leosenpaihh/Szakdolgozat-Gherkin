# Csoport: 61
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-200_List_Style-Level_1-add_Paragraph_style.html
# Teszt: AOOTest-1779_Animation-Emphasis-Basic-Change_Font_Style_Effect.html

Feature: List Style Level 1 Paragraph Style

  Scenario: Add and import paragraph list style in Apache OpenOffice
    Given I launch Apache OpenOffice
    And I create a new writer document
    When I input some text
    And I enable the "Styles and Formatting" dialog by pressing "F11"
    And I select "List style" from the toolbar at the top of the dialog
    Then many styles will be shown in the style box
    When I select "Numbering list 1" style
    And I click "modify..." from the context menu
    And the "Numbering style" dialog pops up
    And I select a different numbering style from the default one in the "Numbering" list box
    And I click "OK" button to close the dialog
    And I select some text
    And I double click style "Numbering 1" in the "Styles and Formatting" dialog to apply the style
    Then the modified numbering is applied to the text successfully
    When I save to an odt file and reopen it with AOO
    Then the text in the document shows the same effect as the applied style

Feature: OOXML PowerPoint Animation Support

  Scenario: Check Change Font Style Basic Emphasis Animation Effect
    Given I have the sample document "FFCMS2007FFCSD_Animation_25.pptx"
    When I open it in MS PowerPoint 2007
    And I play the animation effect
    And I open the document in Apache OpenOffice
    Then it can be opened successfully
    When I play the presentation in AOO Impress
    Then it displays the same animation effect as MS PowerPoint
