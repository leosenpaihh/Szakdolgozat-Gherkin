# Csoport: 48
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1898_Comments_table.html
# Teszt: AOOTest-202_List_Style-Level_3-add_Paragraph_style.html

Feature: OOXML Comments table support and List Style paragraph integration

Scenario: Check OOXML(MS Word) support with feature Comments (table) in AOO
Given I have an apache.org account to access the sample document
When I open the sample document FFCMS2007FFCSW_Comment_fortable0000.docx in MS Word 2007
And I open the same document in AOO
Then the document should open successfully
And the comments for the table should display the same in AOO Writer as they do in MS Word 2007

Scenario: The list style of added paragraph style can be imported and exported successfully in AOO
Given I launch Apache OpenOffice and create a new writer document
When I input some text and enable the styles list dialog using F11
And I select Numbering style in the style type list box
And I select Bullet 2 style
And I click the Modify button to open the Numbering style dialog
And I select Heading 1 as the paragraph style and click OK
And I switch to the paragraph style in the style type box and apply Heading 1 to the text
And I save the document to an ODT file and reopen it with AOO
Then the text in the document should show the same effect as it did after applying the style
