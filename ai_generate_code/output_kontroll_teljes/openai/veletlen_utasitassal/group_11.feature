# Csoport: 11
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-249_Graphic_bullet-Export-default.html
# Teszt: AOOTest-204_List_Style-Level_5-add_Paragraph_style.html
# Teszt: AOOTest-205_List_Style-Level_6-add_Paragraph_style.html
# Teszt: AOOTest-243_Graphic_Bullet-customized.html
# Teszt: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
# Teszt: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html
# Teszt: AOOTest-1771_Animation-Emphasis-Basic-Change_Font_Size_Effect.html

Feature: Document Export and Import Functionality

  Background:
    Given the application Apache OpenOffice is launched

  Scenario Outline: Export and import functionality for graphic bullets
    Given a new writer document is created
    When several paragraphs are created and bullets are applied from the toolbar
    And paragraphs are set at different levels using promote from the toolbar
    Then the document, paragraphs, and bullets can be successfully created

    When paragraphs are selected at different levels
    And their default bullets are changed to different graphic bullets 
    from the right-click menu
    Then different graphic bullets are correctly applied to paragraphs at different levels

    When text is inserted between two paragraphs with graphic bullets
    Then a graphic bullet is automatically added beyond this text

    When a default graphic bullet is selected and modified to another format
    Then it can be modified successfully

    When a default graphic bullet is selected and deleted
    Then it can be deleted successfully

    When all previous steps are undone and then redone
    Then undo/redo works correctly

    When the sample file is saved to *.odt format and reloaded, then saved to *.doc format and reloaded again
    Then both formats can be opened and all graphic bullets display well

    When the sample file is closed and reopened with MS Word 2003
    Then it can be reopened and all graphic bullets display well

  Examples:
    | Test Case                                 |
    | AOOTest-249_Graphic_bullet-Export-default |
    | AOOTest-243_Graphic_Bullet-customized     |

  Scenario Outline: Importing and exporting paragraph styles
    Given a new writer document is created
    When text is input and the "styles list" dialog is enabled
    And "Numbering style" is selected in the style type list box
    Then many styles will be shown in the style box

    When "Bullet 3" style is selected
    And the "modify..." button is clicked in the style box
    Then the "Numbering style" dialog pops up

    When one paragraph style is selected as "Heading 1" and the dialog is closed
    Then the "heading 1" is set successfully

    When "heading 1" is applied to text in the style type box
    Then it is applied successfully

    When the document is saved to odt format and reopened
    Then the text in the document shows the same effect as before

  Examples:
    | Test Case                                 |
    | AOOTest-204_List_Style-Level_5-add_Paragraph_style |
    | AOOTest-205_List_Style-Level_6-add_Paragraph_style |

  Scenario Outline: Copying columns in nested tables
    Given a new text document is created
    When a table is created within a cell and data is input
    Then the inner table is formatted correctly

    When column(s) in the inner table are selected and copied
    And pasted into the last cell of another row
    Then data is pasted, and data beyond the column is lost

    When undo/redo is performed
    Then it is successful

    When the cursor is placed in the first cell of the last row and data is pasted
    Then these columns are pasted successfully

  Examples:
    | Test Case                                 |
    | AOOTest-704_Nested_Table_-_Copy_column_to_other_column |

  Scenario Outline: Sorting data in a spreadsheet
    Given the application is launched and a spreadsheet document is created
    When data is input and the Data menu is accessed
    Then the sort dialog pops up

    When an item in the 'Sort by' list is selected and 'Ascending' is chosen
    Then data is sorted by the selected item in ascending order

    When undo/redo is performed several times
    Then it works correctly

    When the document is saved and closed
    When the document is reopened and the data is selected for sorting again
    Then the sort dialog can be accessed
    
    When a different item in the 'Sort by' list is selected with 'Descending'
    Then data is sorted by the selected item in descending order

  Examples:
    | Test Case                                   |
    | AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by |

  Scenario: Check OOXML support with change font size basic emphasis animation effect
    Given the sample document is opened in MS PowerPoint 2007
    When the document is played
    Then the animation effect is visible

    When the document is opened in Apache OpenOffice
    Then it opens successfully

    When the document is played again
    Then it displays the same animation effect as in MS PowerPoint

  Examples:
    | Test Case                                 |
    | AOOTest-1771_Animation-Emphasis-Basic-Change_Font_Size_Effect |
