# Csoport: 75
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-404_FunctionUse_mouse_pick_up_date_area_00091.html
# Teszt: AOOTest-1962_Footnotes_Endnotes_column.html

Feature: Application functionality validation

Background:
Given the application is launched
And a new SC document is created

Scenario: Mouse pick up date area selection
Given the 'Validity' dialog is open
And the 'Criteria' tab is selected with 'Cell range' in the 'Allow' field
And the mouse focus is in the 'Value' field
When I click and drag across the cell range "<range_1>" outside the dialog
Then the hover indicator shows a red solid line
When I release the mouse button
Then the hover indicator shows a blue solid line
When I click and drag across the cell range "<range_2>" outside the dialog
Then the hover indicator shows a red solid line
When I release the mouse button
Then the hover indicator shows a blue solid line

Examples:
| range_1 | range_2 |
| $A.$C$12:$E$15 | $A.$H$8:$I$11 |

Scenario Outline: Check Footnotes and Endnotes OOXML support
Given a sample document is opened in MS Word 2007
When I open the document in AOO
Then the document opens successfully
And the bookmark cross reference display matches between MS Word and AOO Writer

Examples:
| document |
| MS2007FFCSW_CrossReference_Bookmark0000.docx |
