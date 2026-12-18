# Cluster: 81
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-2023_User_Variable_Input_Field-Edit_content_input_Fields.html
Feature: Edit content of User Variable Input Fields

Background:
Given I have started AOO Writer
And I have opened the Fields dialog by selecting Menu - Insert - Fields - Others on pane Functions
And I have switched to the Variables Tab
And I have selected User Field Variables in the Type list area

Scenario: Modify input field content via direct document editing
Given a user variable input field is inserted in the document
When I perform edit operations such as inserting or deleting text while the cursor is inside the input field
Then only text content shall be inserted into the input field

Scenario: Format text within an input field
Given a user variable input field is inserted in the document
When I apply formatting while the cursor is inside the input field
Then the text content within the input field shall be formatted

Scenario: Handle Enter key inside an input field
Given a user variable input field is inserted in the document
When I press the ENTER key while the cursor is inside the input field
Then a line break shall be inserted into the input field

Scenario: Verify Undo and Redo operations within an input field
Given a user variable input field is inserted in the document
When I perform several edit operations inside the input field
And I perform Undo and Redo actions
Then the Undo and Redo operations should complete successfully

Scenario: Save and load documents with input fields
Given a document containing user variable input fields
When I save the document
And I load the document
Then the document should contain the input fields successfully

# Source: AOOTest-2016_Text_Input_Field-Edit_content_input_Fields.html
Feature: Edit content in Input Fields

Background:
Given Open AOO
And Start AOO Writer

Scenario: Modify and edit content in Input Fields
Given Open the Fields dialog by (Menu - Insert - Fields - Others) on pane Functions and Switch to Function Tab
When Type the text that you want to display as a help tip when you rest the mouse pointer over the field and click Insert button
Then The reference was inserted in Frame successfully
When While the cursor is inside an Input Field inside the document's text area, perform edit operations such as insert or delete texts
Then Only text content shall be inserted into Input Fields
When Apply a formatting while the cursor is inside an Input Field
Then Applying formatting to text content
When The insertion of a New Paragraph character or the key input of the ENTER-Key inside an Input Field
Then Shall result into an insertion of a line break
When Undo/Redo several times inside input field
Then Undo/Redo successfully
When Save and Load of documents containing Input Fields
Then Save and Load of documents containing Input Fields successfully

