# Csoport: 0
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-733_Chart_ContextMenu_Legend.html
# Teszt: AOOTest-2012_Footnotes_Endnotes_table.html

Feature: Chart Context Menu and OOXML Support

Scenario: Test context menu can work well when selecting Legend
Given a new spreadsheet document
And I input some data and create a chart
And I enable all chart elements including title, grid, and data series
When I select the Legend
Then the chart area is selected correctly
When I right click the mouse
Then a context menu is displayed
When I select Format Legend
Then the Legend dialog pops up
When I make settings on the dialog and click ok
Then the settings are applied to the Legend correctly
When I select Position and Size
Then the Position and Size dialog pops up
When I make changes on this dialog and click ok
Then the settings are applied correctly

Scenario: Check OOXML support with feature Footnotes and Endnotes in table
Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx
When I open the document in AOO
Then it is opened successfully
And the bookmark as cross reference displays the same as it does in MS Word 2007
