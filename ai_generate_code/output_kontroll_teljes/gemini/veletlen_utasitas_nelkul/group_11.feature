# Csoport: 11
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-249_Graphic_bullet-Export-default.html
# Teszt: AOOTest-204_List_Style-Level_5-add_Paragraph_style.html
# Teszt: AOOTest-205_List_Style-Level_6-add_Paragraph_style.html
# Teszt: AOOTest-243_Graphic_Bullet-customized.html
# Teszt: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
# Teszt: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html
# Teszt: AOOTest-1771_Animation-Emphasis-Basic-Change_Font_Size_Effect.html

Feature: Graphic Bullet Export to MS Word 2003
  Scenario: Exporting document with graphic bullets to MS Word 2003
    Given a new writer document with paragraphs and promoted levels
    When I apply graphic bullets to paragraphs at different levels
    And I insert text between two graphic bullet paragraphs
    And I modify a graphic bullet format
    And I delete a graphic bullet
    And I perform undo and redo operations on all steps
    And I save the file to ODT format and reload
    And I save the file to DOC format
    Then the document can be opened in MS Word 2003 with graphic bullets displayed correctly

Feature: List Style and Paragraph Style Integration
  Scenario Outline: Importing and exporting list styles with added paragraph styles
    Given I launch Apache OpenOffice and create a new writer document
    When I open the styles list and select a "<style_name>" numbering style
    And I modify the numbering style to enable paragraph styles
    And I select "<paragraph_style>" and click OK
    And I apply "<paragraph_style>" to the text
    And I save the file to ODT and reopen it
    Then the text should maintain the applied style settings

    Examples:
      | style_name | paragraph_style |
      | Bullet 3   | Heading 1       |
      | Bullet 3   | Heading 1       |

Feature: Customized Graphic Bullet Import
  Scenario: Importing and manipulating customized graphic bullets from MS Word
    Given I launch AOO and open the sample file
    When I navigate to page 4 to check the customized graphic bullet
    And I modify a customized graphic bullet
    And I delete a customized graphic bullet
    And I insert text between two lines with customized graphic bullets
    And I increase and decrease indentation of customized graphic bullets
    And I perform undo and redo operations
    And I save the file in ODT format and reopen it
    And I save the file in DOC format and open in MS Word 2003
    Then the graphic bullets should be shown correctly in both environments

Feature: Nested Table Operations
  Scenario: Copying columns within a nested table
    Given I have a new Text Document with a table containing an inner table
    When I select columns in the inner table and copy them
    And I paste the data into the last cell of another row in the inner table
    And I perform Undo and Redo
    And I paste the data into the first cell of the last row
    And I perform Undo and Redo
    Then the operations should complete successfully

Feature: Spreadsheet Column Sorting
  Scenario: Sorting spreadsheet data with multiple criteria
    Given I have a spreadsheet document with input data
    When I select Data then Sort from the main menu
    And I select an item in Sort by list and choose Ascending and click OK
    And I perform Undo and Redo multiple times
    And I save and close the document
    And I re-open the document and select the data
    And I choose another item in Sort by list and choose Descending and click OK
    Then the data should be sorted correctly based on the selected criteria

Feature: Animation Emphasis Effect Support
  Scenario: Checking Change Font Size Basic Emphasis Animation Effect
    Given I have the sample document FFCMS2007FFCSD_Animation_20.pptx
    When I play the animation in MS PowerPoint 2007
    And I open the document in AOO
    And I play the animation in AOO Impress
    Then the animation effect should be displayed consistently between MS PowerPoint and AOO Impress
