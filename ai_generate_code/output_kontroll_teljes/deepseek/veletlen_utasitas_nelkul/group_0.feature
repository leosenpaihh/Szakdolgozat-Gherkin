# Csoport: 0
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-733_Chart_ContextMenu_Legend.html
# Teszt: AOOTest-2012_Footnotes_Endnotes_table.html

Feature: Chart Context Menu and Footnotes Endnotes Table

Scenario: Test context menu can work well when select Legend
  Given New a sc document, input some data and create a chart
  And Add chart title, grid, data series etc (All chart element should be enable)
  When Select Legend
  Then Chart area is select correctly. Like below picture
  When Right click mouse
  Then Pop up context menu Like below picture. (If chart is not 3D type, 3D view will not display)
  When Select Format Legend
  Then Legend dialog is pop up
  When Make some setting on this dialog and click ok
  Then Setting applied to Legend correctly.
  When Repeat step 3 and step 4
  And Select Position and Size
  Then Pop up Position and Size dialog
  When Make some changes on this dialog and click ok
  Then Setting applied correctly

Scenario: Check OOXML(MS Word) support with feature Footnotes&Endnotes (table), in AOO
  Given Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/) in MS Word 2007 (see attached screenshot: MS2007FFCSW_CrossReference_Bookmark0000.jpg)
  When Open it in AOO
  Then It can be opened successfully
  When Check the bookmark as cross reference in step 1 and step 2, to see display in step 2 is the same with display in step 1
  Then It displays same between MS Word and AOO Writer
