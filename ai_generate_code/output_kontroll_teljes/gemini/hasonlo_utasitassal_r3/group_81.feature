# Csoport: 81
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-2023_User_Variable_Input_Field-Edit_content_input_Fields.html
# Teszt: AOOTest-2016_Text_Input_Field-Edit_content_input_Fields.html

Feature: Edit content of input fields in AOO Writer

Background:
Given AOO Writer is started

Scenario Outline: Modify input field content
Given the Fields dialog is opened via "Insert - Fields - Others"
And the user selects the "<tab>" tab
And the user selects "<type>" in the list area
When the user performs edit operations inside the input field
Then the content is updated successfully
And formatting can be applied to the text content
And pressing ENTER results in a line break
And undo and redo operations work successfully
And the document saves and loads successfully

Examples:
| tab | type |
| Functions | User Field Variables |
| Function | Help Tip |
