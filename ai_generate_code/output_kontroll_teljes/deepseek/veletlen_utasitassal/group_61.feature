# Csoport: 61
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-200_List_Style-Level_1-add_Paragraph_style.html
# Teszt: AOOTest-1779_Animation-Emphasis-Basic-Change_Font_Style_Effect.html

Feature: List Style and Animation Import Export

  Scenario: AOOTest-200 List Style Level 1 add Paragraph style
    Given I launch Apache OpenOffice and create a new writer document
    Then the new document is created successfully
    When I input some text and enable "Styles and Formatting" dialog by "F11"
    And I select "List style" from the toolbar at the top of the dialog
    Then many styles are shown in the style box
    When I select "Numbering list 1" style
    And I click "modify..." from the context menu
    Then the "Numbering style" dialog pops up
    When I select a different numbering style from the default one from the 'Numbering' list box
    And I click "OK" button to close the dialog
    And I select some text and double click style 'Numbering 1' in the 'Styles and Formatting' dialog to apply the style
    Then the modified numbering is applied to the text successfully
    When I save to an odt file and reopen it with AOO
    And I check the numbering
    Then the text in the document shows the same effect as after applying the style

  Scenario: AOOTest-1779 Animation Emphasis Basic Change Font Style Effect
    Given I have an apache.org account to access the sample document
    When I open the sample document FFCMS2007FFCSD_Animation_25.pptx from svn in MS PowerPoint 2007
    And I play it by main menu or press F5
    Then the animation effect is displayed
    When I open the same document in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress
