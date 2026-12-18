# Csoport: 31
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-671_TOC_-_Type_-_User-Defined.html
# Teszt: AOOTest-1971_Footnotes_Endnotes_shape.html

Feature: User-Defined Tables and OOXML Footnote/Endnote Compatibility

Scenario: Insert User-Defined Table
Given a new text document
When I insert paragraphs, graphics, tables, objects, and shapes
And I select Create, Reference, Indexes and Tables from the menu
And I input a title and select User-Defined from the Type combo box
And I check options from the Create from section
And I confirm with OK
Then a User-Defined table is inserted
When I repeat the process to insert another User-Defined table
Then both User-Defined tables should be displayed correctly

Scenario: Check OOXML MS Word support with Footnotes and Endnotes shape
Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx exists in the svn repository
When I open the document in MS Word 2007
And I open the same document in AOO
Then the document should open successfully in AOO
And the bookmark cross reference display in AOO should match the display in MS Word 2007
