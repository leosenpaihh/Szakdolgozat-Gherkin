# Csoport: 11
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-249_Graphic_bullet-Export-default.html
# Teszt: AOOTest-204_List_Style-Level_5-add_Paragraph_style.html
# Teszt: AOOTest-205_List_Style-Level_6-add_Paragraph_style.html
# Teszt: AOOTest-243_Graphic_Bullet-customized.html
# Teszt: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
# Teszt: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html
# Teszt: AOOTest-1771_Animation-Emphasis-Basic-Change_Font_Size_Effect.html

Feature: Apache OpenOffice Document and Feature Verification

  Scenario: Exporting documents with graphic bullets to MS Word 2003
    Given a new writer document
    When I create paragraphs and apply graphic bullets at different levels
    And I insert text between paragraphs with graphic bullets
    And I modify the graphic bullet format
    And I delete a graphic bullet
    And I perform undo and redo actions
    And I save the file to ODT format and reload it
    And I save the file to DOC format and reload it
    Then the graphic bullets should be displayed correctly in all formats

  Scenario Outline: Assigning list styles to paragraph styles
    Given a new writer document
    When I open the styles list and select Numbering style
    And I select <bullet_style>
    And I modify the style to set paragraph style as Heading 1
    And I apply Heading 1 to the text
    And I save the file to ODT format and reopen it
    Then the text should maintain the correct paragraph style effect

    Examples:
      | bullet_style |
      | Bullet 3     |

  Scenario Outline: Importing and manipulating customized graphic bullets
    Given I open a sample document containing customized graphic bullets
    When I check the customized graphic bullet on page 4
    And I modify the bullet format
    And I delete the bullet
    And I insert text between two lines with graphic bullets
    And I increase and decrease indentation
    And I perform undo and redo actions
    And I save the file to <format> and reopen it
    Then the graphic bullet should be shown correctly

    Examples:
      | format |
      | odt    |
      | doc    |

  Scenario: Copying columns within nested tables
    Given a new text document
    When I create a table with an inner table and input data
    And I select columns in the inner table and copy
    And I paste the data in the last cell of another row
    And I perform undo and redo actions
    And I paste the data in the first cell of the last row
    Then the data should be pasted successfully and undo/redo should work

  Scenario: Sorting data with criteria
    Given a new spreadsheet document
    When I input data and open the Sort dialog
    And I sort by an item in Ascending order
    And I perform undo and redo actions
    And I save and close the document
    And I reopen the document and sort by an item in Descending order
    Then the data should be sorted accordingly

  Scenario: Verifying Basic Change Font Size Emphasis Animation
    Given an animation sample document FFCMS2007FFCSD_Animation_ 20.pptx
    When I open the document in AOO Impress
    And I play the animation
    Then it should display the same effect as in MS PowerPoint 2007
