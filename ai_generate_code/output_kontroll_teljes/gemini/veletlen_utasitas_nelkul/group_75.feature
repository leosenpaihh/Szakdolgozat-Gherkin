# Csoport: 75
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-404_FunctionUse_mouse_pick_up_date_area_00091.html
# Teszt: AOOTest-1962_Footnotes_Endnotes_column.html

Feature: Mouse interaction with validity cell range selection

Scenario: Verify mouse pick up date area functionality
Given the application is launched
And a new SC document is created
When I navigate to Data then Validity
And I switch to the Criteria tab
And I select Cell range from Allow
And I put mouse focus into the Value field
Then the Validity-Reference Dialog should be presented as a modeless dialog
When I click and drag across the cell range "$A.$C$12:$E$15"
Then a red solid line hover indicator should be shown
When I release the mouse button
Then a blue solid line hover indicator should be shown
When I click and drag across the cell range "$A.$H$8:$I$11"
Then a red solid line hover indicator should be shown
When I release the mouse button
Then a blue solid line hover indicator should be shown

Feature: OOXML Footnotes and Endnotes support

Scenario: Check OOXML MS Word support with Footnotes and Endnotes column
Given I have the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx
When I open the document in MS Word 2007
And I open the same document in AOO Writer
Then the document should open successfully
And the bookmark as cross reference should display the same in AOO Writer as it does in MS Word 2007
