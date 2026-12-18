# Csoport: 11
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-249_Graphic_bullet-Export-default.html
# Teszt: AOOTest-204_List_Style-Level_5-add_Paragraph_style.html
# Teszt: AOOTest-205_List_Style-Level_6-add_Paragraph_style.html
# Teszt: AOOTest-243_Graphic_Bullet-customized.html
# Teszt: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
# Teszt: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html
# Teszt: AOOTest-1771_Animation-Emphasis-Basic-Change_Font_Size_Effect.html

Feature: Graphic Bullet Export to MS Word 2003

  Scenario: Export graphic bullets document to MS Word 2003 format
    Given a new writer document with several paragraphs having bullets applied from the toolbar
    And the paragraphs are set at different levels using promote
    When I change default bullets to different graphic bullets from right-click Numbering/Bullets graphic tab
    Then different graphic bullets are correctly applied to paragraphs at different level
    When I insert text between two paragraphs with graphic bullets
    Then graphic bullet is added automatically beyond this text
    When I modify a default graphic bullet to another format
    Then the graphic bullet is modified successfully
    When I delete a default graphic bullet
    Then the graphic bullet is deleted successfully
    When I undo all previous steps and redo all previous steps
    Then undo and redo work correctly
    When I save the file to odt format, reload, save to doc format, and reload again
    Then both formats can be opened and all graphic bullets display well
    When I close the file and reopen it with MS Word 2003
    Then the file can be reopened and all graphic bullets display well

Feature: List Style Level 5 Add Paragraph Style

  Scenario: Import and export list style with added paragraph style
    Given I launch Apache OpenOffice and create a new writer document
    When I input some text and enable the styles list dialog by F11
    And I select Numbering style in the style type list box
    Then many styles are shown in the style box
    When I select Bullet 3 style
    And I click Modify button and the Numbering style dialog pops up
    Then the paragraph styles become enabled
    When I select Heading 1 as paragraph style and click OK
    Then Heading 1 is set successfully
    When I switch to paragraph style and apply Heading 1 to text
    Then it is applied successfully
    When I save to odt file, reopen it with AOO, and check the paragraph style
    Then the text shows the same effect as after applying Heading 1

Feature: List Style Level 6 Add Paragraph Style

  Scenario: Import and export list style with added paragraph style at level 6
    Given I launch Apache OpenOffice and create a new writer document
    When I input some text and enable the styles list dialog by F11
    And I select Numbering style in the style type list box
    Then many styles are shown in the style box
    When I select Bullet 3 style
    And I click Modify button and the Numbering style dialog pops up
    Then the paragraph styles become enabled
    When I select Heading 1 as paragraph style and click OK
    Then Heading 1 is set successfully
    When I switch to paragraph style and apply Heading 1 to text
    Then it is applied successfully
    When I save to odt file, reopen it with AOO, and check the paragraph style
    Then it is the same as the setting in the previous step

Feature: Graphic Bullet Customized Import from MS Word 2003

  Scenario: Import customized graphic bullets from MS Word 2003 document
    Given I launch AOO and open the sample file
    Then the sample file can be opened
    When I go to page 4 and check the customized graphic bullet
    Then it should be the same as in MS Word 2003
    When I select a customized graphic bullet and modify it to another format
    Then the bullet is modified correctly
    When I select a customized graphic bullet and delete it
    Then it is deleted successfully
    When I insert text between two lines of text with customized graphic bullets
    Then the bullet is added automatically beyond this text
    When I select customized graphic bullets and increase indent many times then decrease indent many times
    Then indent can be increased and decreased correctly
    When I undo all previous steps and redo all previous steps
    Then redo and undo work correctly
    When I save the sample file in odt type and reopen it with AOO
    Then it can be opened and all graphic bullets are shown correctly
    When I save the sample file in doc type and reopen it with MS Word 2003
    Then it can be opened and all graphic bullets are shown correctly

Feature: Nested Table Copy Column to Other Column

  Scenario: Copy and paste columns in nested table
    Given I create a new Text Document
    And I create a table with another table in a cell, input data in inner table, and format the table
    When I select columns in inner table and copy
    And I put cursor in the last cell in another row of inner table and paste
    Then the data is pasted from the cell, data beyond the column are lost, inner table does not add column for them, and the table adds rows for copied data
    When I undo and redo
    Then undo and redo work successfully
    When I put cursor in the first cell in the last row of inner table and paste
    Then these columns are pasted successfully
    When I undo and redo
    Then undo and redo work successfully

Feature: Support 1024 Columns Sort Criteria Sort First By

  Scenario: Sort data by first sort criteria ascending and descending
    Given I launch the application and create a sc document
    When I input some data and click Data-Sort in the main menu
    Then the Sort dialog pops up
    When I select an item in Sort by list, choose Ascending, and click OK
    Then the data is sorted by the selected item ascending
    When I undo and redo for several times
    Then it works correctly
    When I save and close the document
    And I reopen the document, select the data, and click Data-Sort again
    And I change another item in Sort by list, choose Descending, and click OK
    Then the data is sorted by the selected item descending

Feature: Animation Emphasis Basic Change Font Size Effect

  Scenario: Verify Change Font Size Basic Emphasis Animation Effect in OOXML
    Given I open the sample document FFCMS2007FFCSD_Animation_20.pptx from svn in MS PowerPoint 2007 and play it by F5 to see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress
