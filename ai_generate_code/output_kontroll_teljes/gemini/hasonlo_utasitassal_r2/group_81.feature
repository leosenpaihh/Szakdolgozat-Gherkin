# Csoport: 81
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-2023_User_Variable_Input_Field-Edit_content_input_Fields.html
# Teszt: AOOTest-2016_Text_Input_Field-Edit_content_input_Fields.html

Feature: Edit content in input fields

Background:
Given AOO Writer is started

Scenario Outline: Modify content of an Input Field directly in the document text area
Given the Fields dialog is opened via Menu Insert Fields Others
And the <Tab> tab is selected
And <Type> is selected in the list area
When I insert the field into the document
And I perform <EditOperation> inside the Input Field
Then the content should be updated accordingly
And formatting can be applied to the text content
And pressing the ENTER key should result in a line break
And Undo/Redo operations should work successfully
And the document should be saved and loaded successfully

Examples:
| Tab | Type | EditOperation |
| Functions | User Field Variables | insert or delete text |
| Function | Text Input Field | insert or delete text |
