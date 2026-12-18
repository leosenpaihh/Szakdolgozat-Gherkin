# Cluster: 81
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-2023_User_Variable_Input_Field-Edit_content_input_Fields.html
Feature: User Variable Input Field Edit Content

  Scenario: Edit content input fields
    Given Start AOO Writer
    Then Start Successfully.
    When Open the Fields dialog by (Menu - Insert - Fields - Others) on pane Functions
    Then Open Successfully
    When Switch to Variables Tab,Select User Field Variables in the Type list area
    Then The reference was inserted successfully
    When While the cursor is inside an Input Field inside the document's text area ,edit operation (such as insert texts , delete texts ....)
    Then Only text content shall be inserted into Input Fields.
    When Apply a formatting while the cursor is inside an Input Field
    Then Applying formatting to text content.
    When The insertion of a 'New Paragraph' character or the key input of the ENTER-Key inside an Input Field.
    Then Shall result into an insertion of a line break
    When Undo/Redo several times inside input field
    Then Undo/Redo successfully
    When Save and Load of documents containing Input Fields.
    Then Save and Load of documents containing Input Fields successfully

# Source: AOOTest-2016_Text_Input_Field-Edit_content_input_Fields.html
Feature: Text Input Field Edit Content Input Fields

  Scenario: Modify and provide content of an Input Field through direct edit operations in the document text area
    Given Start AOO Writer
    Then Start Successfully
    When Open the Fields dialog by (Menu - Insert - Fields - Others) on pane Functions, Switch to Function Tab
    Then Open Successfully
    When Type the text that you want to display as a help tip when you rest the mouse pointer over the field, and click "Insert" button
    Then The reference was inserted in Frame successfully
    When While the cursor is inside an Input Field inside the document's text area, edit operation (such as insert texts, delete texts ....)
    Then Only text content shall be inserted into Input Fields
    When Apply a formatting while the cursor is inside an Input Field
    Then Applying formatting to text content
    When The insertion of a 'New Paragraph' character or the key input of the ENTER-Key inside an Input Field
    Then Shall result into an insertion of a line break
    When Undo/Redo several times inside input field
    Then Undo/Redo successfully
    When Save and Load of documents containing Input Fields
    Then Save and Load of documents containing Input Fields successfully

