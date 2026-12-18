# Csoport: 61
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-200_List_Style-Level_1-add_Paragraph_style.html
# Teszt: AOOTest-1779_Animation-Emphasis-Basic-Change_Font_Style_Effect.html

Feature: Apache OpenOffice Functionality Testing

Scenario: Verify list style modification and persistence
  Given I launch Apache OpenOffice and create a new writer document
  When I enable the Styles and Formatting dialog and select List style
  And I select Numbering list 1 style
  And I modify the numbering style to a different format
  And I apply the modified Numbering 1 style to selected text
  Then the modified numbering style is applied to the text successfully
  And the numbering persists correctly after saving and reopening the document

Scenario Outline: Verify OOXML animation support
  Given I have the sample document <document>
  When I open the document in Apache OpenOffice
  Then the document opens successfully
  And playing the animation displays the same effect as in MS PowerPoint

  Examples:
    | document                                    |
    | FFCMS2007FFCSD_Animation_25.pptx            |
