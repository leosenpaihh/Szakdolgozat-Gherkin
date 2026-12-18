# Csoport: 11
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-249_Graphic_bullet-Export-default.html
# Teszt: AOOTest-204_List_Style-Level_5-add_Paragraph_style.html
# Teszt: AOOTest-205_List_Style-Level_6-add_Paragraph_style.html
# Teszt: AOOTest-243_Graphic_Bullet-customized.html
# Teszt: AOOTest-704_Nested_Table_-_Copy_column_to_other_column.html
# Teszt: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html
# Teszt: AOOTest-1771_Animation-Emphasis-Basic-Change_Font_Size_Effect.html

Feature: Graphic bullets export to MS Word 2003 format
  Scenario: Export symphony document containing graphic bullets to MS Word 2003 format
    Given Create a new writer document, and create several paragraphs, apply bullets from toolbar "Bullets On/Off" for these paragraphs. Then use promote from toolbar to set these paragraphs at different level.
    Then The document, paragraphs, bullets can be successfully created
    When Select paragraphs at different level, change their default bullets to different graphic bullets from right-click->Numbering/Bullets... and switch to graphic tab.
    Then Different graphic bullets are correctly applied to paragraphs at different level
    When Insert some text between two paragraphs which have graphic bullets.
    Then Graphic bullet will be added automatically beyond this text
    When Select some default graphic bullet and modify it to other format graphic bullet
    Then can modify it successfully
    When select some default graphic bullet and delete it
    Then can delete successfully
    When undo all previous steps.then redo all previous steps
    Then undo\redo ok
    When save the sample file to *.odt format then reload then save to *.doc format, then reload again
    Then Both the two formats can be opened and all graphic bullet display well.
    When close the sample file and reopen it with MS word 2003
    Then can reopen it and all graphic bullet display well.

Feature: List style of added paragraph style can be imported and exported
  Scenario: List Style Level 5 add Paragraph style
    Given launch Apache OpenOffice,new a writer document
    Then new successfully
    When input some text,enable "styles list" dialog by "F11",and select "Numbering style" in style type list box
    Then many styles will be shown in the style box
    When select "Bullet 3" style
    And click "modify..." button in the style box,and the "Numbering style" dialog pop up,
    Then the "paragraph styles" become enabled
    When selelct one paragraph style as "Heading 1" and click "OK" button to close the dialog
    Then the "heading 1 " is setting sucessfully.
    When switch to paragraph style in the style type box, and apply "heading 1" to text
    Then apply successfully
    When save to odt file and reopen it with AOO,and check the paragraph style
    Then the text in the document shown same effect with step 6
    And Manual
    And Importance:

Feature: List style of added paragraph style can be imported and exported
  Scenario: List Style Level 6 add Paragraph style
    Given launch Apache OpenOffice,new a writer document
    Then new successfully
    When input some text,enable "styles list" dialog by "F11",and select "Numbering style" in style type list box
    Then many styles will be shown in the style box
    When select "Bullet 3" style
    And click "Modify..."button in the style box,and the "Numbering style" dialog pop up,
    Then the "paragraph styles" become enabled
    When selelct one paragraph style as "Heading 1" and click "OK" button to close the dialog
    Then the "heading 1 " is setting sucessfully.
    When switch to paragraph style in the style type box, and apply "heading 1" to text
    Then apply successfully
    When save to odt file and reopen it with AOO,and check the paragraph style
    Then same with setting in step 5
    And Manual
    And Importance:

Feature: MS Word 2003 Document containing graphic bullets can be imported into Symphony correctly
  Scenario: Graphic Bullet customized
    Given launch AOO,open the sample file
    Then can open the sample file
    When Go to page4, check the customized graphic bullet
    Then it should be same with MS 2003 office.
    When select some customized graphic bullet and modify to other format graphic bullet.
    Then bullet will be modified correctly.
    When select one customized graphic bullet, and delete it.
    Then can delete successfully.
    When insert some text between two line text which have customized graphic bullets.
    Then bullet will be added automatically beyond this text
    When select some customized graphic bullets and increase indent many times,and then decrease indent many times.
    Then can increase\decrease indent correctly
    When undo all previous steps,then redo all previous steps
    Then redo\undo correctly
    When save the sample file in *.odt type,and then reopen it with AOO
    Then can open it,and all graphic bullet is shown correctly.
    When save the sample file in *.doc type,and reopen it with MS word 2003
    Then can open it,and all graphic bullet is shown correctly.

Feature: Nested Table Copy column to other column
  Scenario: Copy column to other column in nested table
    Given New a Text Document
    And Create a table, create another table in a cell, input some data in inner table, and format the table
    When Select column(s) in inner table, copy
    And For inner table, put cursor in the last cell in another row, paste
    Then The data is pasted from the cell, the data beyond the column are lost, and the inner table does not add column for them. The table add rows for copied data
    When Undo/Redo
    Then Successfully
    When For inner table, put cursor in the first cell in the last row, paste
    Then These columns are pasted successfully
    When Undo/Redo
    Then Successfully
    And Manual
    And Importance:

Feature: Support 1024ColumnsSort Criteria Sort first by
  Scenario: Sort first by
    Given Launch application then create a sc document.
    When Input some data then click Data-)Sort in main menu.
    Then Sort dialog pops up.
    When Select an item in 'Sort by' list and choose 'Ascending' then click OK.
    Then Verify data is sorted by the selected item ascending.
    When Undo * Redo for several times.
    Then Work correctly.
    When Save and close document.
    And Re-open document and select the data and click Data-)Sort again.
    When In Sort dialog, change another item in 'Sort by' list and choose 'Descending' and click OK.
    Then Verify data is sorted by the selected item descending.

Feature: Animation Emphasis Basic Change Font Size Effect
  Scenario: Change Font Size Basic Emphasis Animation Effect
    Given Open the sample document FFCMS2007FFCSD_Animation_ 20.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007 ,Play it by main menu (or press F5) and See animation effect (see attached screenshot: FFCMS2007FFCSD_Animation_ 20.jpg)
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress
    And Manual
    And Importance:
