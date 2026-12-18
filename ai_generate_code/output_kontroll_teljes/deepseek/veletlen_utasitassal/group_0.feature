# Csoport: 0
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-733_Chart_ContextMenu_Legend.html
# Teszt: AOOTest-2012_Footnotes_Endnotes_table.html

Feature: Chart Context Menu Legend and Footnotes Endnotes Table

Scenario: Test context menu can work well when select Legend
Given a new spreadsheet document with some data and a created chart
And chart title, grid, and data series are added with all chart elements enabled
When the Legend is selected
Then the chart area is selected correctly
When the mouse is right-clicked
Then the context menu is displayed
When Format Legend is selected
Then the Legend dialog is displayed
When some settings are made on the dialog and OK is clicked
Then the settings are applied to the Legend correctly
When the Legend is selected and the mouse is right-clicked again
And Position and Size is selected
Then the Position and Size dialog is displayed
When some changes are made on the dialog and OK is clicked
Then the settings are applied correctly

Scenario: Check OOXML MS Word support with Footnotes and Endnotes in a table in AOO
Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
When the document is opened in AOO
Then it can be opened successfully
When the bookmark as cross reference is checked in both MS Word and AOO Writer
Then it displays the same between MS Word and AOO Writer
