# Cluster: 81
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 81

# Source: AOOTest-2023_User_Variable_Input_Field-Edit_content_input_Fields.html
    Scenario: AOOTest-2023 User Variable Input Field-Edit content input Fields
        Given Start AOO Writer
        When Open the Fields dialog by (Menu - Insert - Fields - Others) on pane Functions
        When Switch to Variables Tab,Select User Field Variables in the Type list area
        When While the cursor is inside an Input Field inside the document's text area ,edit operation (such as insert texts , delete texts ....)
        When Apply a formatting while the cursor is inside an Input Field
        When The insertion of a 'New Paragraph' character or the key input of the ENTER-Key inside an Input Field.
        When Undo/Redo several times inside input field
        When Save and Load of documents containing Input Fields.
        Then Save and Load of documents containing Input Fields successfully

# Source: AOOTest-2016_Text_Input_Field-Edit_content_input_Fields.html
    Scenario: AOOTest-2016 Text Input Field-Edit content input Fields
        Given Start AOO Writer
        When Open the Fields dialog by (Menu - Insert - Fields - Others) on pane Functionsï¼Switch to Function Tab
        When Type the text that you want to display as a help tip when you rest the mouse pointer over the field., and click "Insert" button
        When While the cursor is inside an Input Field inside the document's text area ,edit operation (such as insert texts , delete texts ....)
        When Apply a formatting while the cursor is inside an Input Field
        When The insertion of a 'New Paragraph' character or the key input of the ENTER-Key inside an Input Field.
        When Undo/Redo several times inside input field
        When Save and Load of documents containing Input Fields.
        Then Save and Load of documents containing Input Fields successfully
