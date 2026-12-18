# Csoport: 48
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1898_Comments_table.html
# Teszt: AOOTest-202_List_Style-Level_3-add_Paragraph_style.html

Feature: OpenOffice Document Compatibility and Styling

Scenario: Check OOXML MS Word support with Comments in a table
Given I have an Apache account to access the sample document FFCMS2007FFCSW_Comment_fortable0000.docx
When I open the document in MS Word 2007
And I open the same document in Apache OpenOffice
Then the table comments should display identically between MS Word and AOO Writer

Scenario: Add and persist paragraph style to list style level
Given I have launched Apache OpenOffice and created a new writer document
When I input text and enable the Styles list dialog by pressing F11
And I select Numbering style in the style type list box
And I select the Bullet 2 style
And I click Modify to open the Numbering style dialog
And I set the paragraph style to Heading 1 and click OK
And I switch to the paragraph style type and apply Heading 1 to the text
And I save the document as an ODT file and reopen it
Then the text in the document should retain the same effect applied in the previous step
