# Csoport: 0
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-733_Chart_ContextMenu_Legend.html
# Teszt: AOOTest-2012_Footnotes_Endnotes_table.html

Feature: Chart and Document Interoperability Testing

Scenario: Verify chart legend context menu functionality
Given a new spreadsheet document with data and a created chart
And all chart elements including title, grid, and data series are enabled
When I select the chart Legend
And I right-click on the selected Legend
Then the context menu should display
When I select Format Legend
Then the Legend dialog should appear
When I apply settings in the Legend dialog and click OK
Then the settings should be applied to the Legend correctly
When I select the chart Legend
And I right-click on the selected Legend
When I select Position and Size
Then the Position and Size dialog should appear
When I make changes in the dialog and click OK
Then the changes should be applied correctly

Scenario Outline: Check OOXML Footnotes and Endnotes support
Given I have a sample document "<filename>" from the specified repository
When I open the document in AOO
Then it should be opened successfully
And the bookmark as cross reference should display identically to its display in MS Word 2007

Examples:
| filename                                    |
| MS2007FFCSW_CrossReference_Bookmark0000.docx |
