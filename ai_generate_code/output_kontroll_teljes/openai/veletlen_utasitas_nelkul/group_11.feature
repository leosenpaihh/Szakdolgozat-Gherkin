# Csoport: 11
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-249_Graphic_bullet-Export-default.html
# Teszt: AOOTest-204_List_Style-Level_5-add_Paragraph_style.html
# Teszt: AOOTest-205_List_Style-Level_6-add_Paragraph_style.html
# Teszt: AOOTest-243_Graphic_Bullet-customized.html
# Teszt: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
# Teszt: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html
# Teszt: AOOTest-1771_Animation-Emphasis-Basic-Change_Font_Size_Effect.html

Feature: Document Manipulation and Formatting

  Background:
    Given I am using Apache OpenOffice

  Scenario: Export Symphony document with graphic bullets to MS Word 2003 format
    Given I create a new writer document
    And I create several paragraphs and apply bullets from toolbar "Bullets On/Off"
    When I use promote from toolbar to set these paragraphs at different levels
    Then the document, paragraphs, bullets can be successfully created
    When I select paragraphs at different levels and change their default bullets to different graphic bullets from right-click -> Numbering/Bullets... and switch to graphic tab
    Then different graphic bullets are correctly applied to paragraphs at different levels
    When I insert some text between two paragraphs which have graphic bullets
    Then a graphic bullet will be added automatically beyond this text
    When I select some default graphic bullet and modify it to another format graphic bullet
    Then I can modify it successfully
    When I select some default graphic bullet and delete it
    Then I can delete successfully
    When I undo all previous steps and then redo all previous steps
    Then undo/redo is okay
    When I save the sample file to *.odt format and then reload it and save to *.doc format, then reload again
    Then both the two formats can be opened and all graphic bullets display well
    When I close the sample file and reopen it with MS Word 2003
    Then I can reopen it and all graphic bullets display well

  Scenario: Import and export list style of added paragraph style
    Given I launch Apache OpenOffice and create a new writer document
    When I input some text and enable "styles list" dialog by "F11" and select "Numbering style" in style type list box
    Then many styles will be shown in the style box
    When I select "Bullet 3" style
    And I click "modify..." button in the style box
    Then the "Numbering style" dialog pops up and the "paragraph styles" become enabled
    When I select one paragraph style as "Heading 1" and click "OK" button to close the dialog
    Then the "heading 1" is set successfully
    When I switch to paragraph style in the style type box and apply "heading 1" to the text
    Then it applies successfully
    When I save to odt file and reopen it with AOO and check the paragraph style
    Then the text in the document shows the same effect as in the previous step

  Scenario: Import and export list style of added paragraph style Level 6
    Given I launch Apache OpenOffice and create a new writer document
    When I input some text and enable "styles list" dialog by "F11" and select "Numbering style" in style type list box
    Then many styles will be shown in the style box
    When I select "Bullet 3" style
    And I click "Modify..." button in the style box
    Then the "Numbering style" dialog pops up and the "paragraph styles" become enabled
    When I select one paragraph style as "Heading 1" and click "OK" button to close the dialog
    Then the "heading 1" is set successfully
    When I switch to paragraph style in the style type box and apply "heading 1" to the text
    Then it applies successfully
    When I save to odt file and reopen it with AOO and check the paragraph style
    Then it is the same as the setting in the previous step

  Scenario: Import MS Word 2003 document containing graphic bullets
    Given I launch AOO and open the sample file
    Then I can open the sample file
    When I go to page 4 and check the customized graphic bullet
    Then it should be the same as in MS 2003 office
    When I select some customized graphic bullet and modify it to another format graphic bullet
    Then the bullet will be modified correctly
    When I select one customized graphic bullet and delete it
    Then I can delete successfully
    When I insert some text between two lines of text which have customized graphic bullets
    Then the bullet will be added automatically beyond this text
    When I select some customized graphic bullets and increase indent many times and then decrease indent many times
    Then I can increase/decrease indent correctly
    When I undo all previous steps and then redo all previous steps
    Then redo/undo is correct
    When I save the sample file in *.odt type and then reopen it with AOO
    Then I can open it and all graphic bullets are shown correctly
    When I save the sample file in *.doc type and reopen it with MS Word 2003
    Then I can open it and all graphic bullets are shown correctly

  Scenario: Copy column from nested table
    Given I create a new text document
    When I create a table and create another table in a cell, input some data in the inner table, and format the table
    Then the inner table is created successfully
    When I select column(s) in the inner table and copy
    When I put the cursor in the last cell in another row of the inner table and paste
    Then the data is pasted from the cell, and the data beyond the column are lost, and the inner table does not add column for them
    And the table adds rows for copied data
    When I undo/redo
    Then it is successful
    When I put the cursor in the first cell in the last row of the inner table and paste
    Then these columns are pasted successfully
    When I undo/redo
    Then it is successful

  Scenario: Sort criteria in spreadsheet
    Given I launch the application and create a spreadsheet document
    When I input some data and click Data -> Sort in the main menu
    Then the sort dialog pops up
    When I select an item in 'Sort by' list and choose 'Ascending' and then click OK
    Then I verify the data is sorted by the selected item ascending
    When I undo and redo for several times
    Then it works correctly
    When I save and close the document
    When I reopen the document and select the data and click Data -> Sort again
    Then the sort dialog is available
    When I change another item in 'Sort by' list to 'Descending' and click OK
    Then I verify the data is sorted by the selected item descending

  Scenario: Check OOXML support for change font size basic emphasis animation effect
    Given I open the sample document FFCMS2007FFCSD_Animation_20.pptx from SVN
    When I play it by the main menu or press F5
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by the main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress
