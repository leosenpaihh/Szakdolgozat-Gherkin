# Csoport: 34
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-654_Default_jumping_TOC--CtrlClick_will_do_jumping_in_multi-pages.html
# Teszt: AOOTest-265_Extend_Cell_Cell_Comments_CopyPaste.html
# Teszt: AOOTest-1897_Comments_picture.html
# Teszt: AOOTest-1814_Text_direction.html

Feature: Default jumping TOC CtrlClick will do jumping in multi-pages

Scenario: CtrlClick on TOC items jumps to correct paragraphs in multi-page document
  Given New Text Document and new two pages
  And Input two paragraphs in page 1 and then two pages in page 2
  And Assign the first paragraph to Heading 1 style and the second Heading 2 style for page 1 and page 2
  When Click 'Insert-)Indexes and Table-)Indexes and Tables...'
  Then Insert Index/Table dialog pop up
  When Click OK button
  Then A default Index and Table was inserted correctly
  When Move Mouse on the third TOC item
  And Press Ctrl key and then click any part of the third item
  Then It will jumping to the first paragraph of page 2
  When Move Mouse on the fourth TOC item
  And Click any part of the item
  Then There no jumping happened
  When Press Ctrl key and then click any part of the fourth item
  Then It will jumping to the second paragraph of page 2

Feature: Extend Cell Cell Comments CopyPaste

Scenario: Verify that cell comments can be created/modified/hid/shown/deleted properly - copy and paste cell comment
  Given New a spreadsheet
  Then New spreadsheet is created
  When Create cell comment for one cell
  Then Cell comment should be created and hid properly
  When Select the cell and copy it
  And Focus on another cell then paste
  Then Cell comment should be pasted properly
  When Repeat steps 2 to 4 several times
  Then Ditto
  When Undo several times, then redo several times
  Then Undo and redo should perform properly
  When Save and close file
  And Re-open the file
  Then File should be saved properly

Feature: Comments picture

Scenario: Check OOXML MS Word support with feature Comments picture in AOO
  Given Need apache.org account to get sample document
  When Open the sample document FFCMS2007FFCSW_Comment_forPicture0000.docx from svn in MS Word 2007
  And Open it in AOO
  Then It can be opened successfully
  When Check the comments for picture in step 1 and step 2, to see display in step 2 is the same with display in step 1
  Then It displays same between MS Word and AOO Writer

Feature: Text direction

Scenario: Check OOXML MS Word support with feature Text direction in AOO
  Given Need apache.org account to get sample document
  When Open the follow sample documents from svn in MS Word 2007
  And Open it in AOO
  Then It can be opened successfully
  When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
  Then It displays same between MS Word and AOO Writer
