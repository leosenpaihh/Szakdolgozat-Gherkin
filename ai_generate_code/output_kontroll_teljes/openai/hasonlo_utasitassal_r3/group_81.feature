# Csoport: 81
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-2023_User_Variable_Input_Field-Edit_content_input_Fields.html
# Teszt: AOOTest-2016_Text_Input_Field-Edit_content_input_Fields.html

Feature: Edit content in Input Fields

  Background:
    Given the user opens AOO

  Scenario Outline: Editing content in input fields
    When <action>
    Then <result>

  Examples:
    | action                                                                                                      | result                                                       |
    | Start AOO Writer                                                                                           | Start Successfully.                                         |
    | Open the Fields dialog by (Menu - Insert - Fields - Others) on pane Functions                            | Open Successfully                                           |
    | Switch to Variables Tab, Select User Field Variables in the Type list area                               | The reference was inserted successfully                      |
    | Type the text that you want to display as a help tip when you rest the mouse pointer over the field, and click "Insert" button | The reference was inserted in Frame successfully             |
    | While the cursor is inside an Input Field inside the document's text area, perform edit operations       | Only text content shall be inserted into Input Fields.      |
    | Apply a formatting while the cursor is inside an Input Field                                              | Applying formatting to text content.                         |
    | The insertion of a 'New Paragraph' character or the key input of the ENTER-Key inside an Input Field      | Shall result in an insertion of a line break               |
    | Undo/Redo several times inside the input field                                                            | Undo/Redo successfully                                      |
    | Save and Load of documents containing Input Fields                                                         | Save and Load of documents containing Input Fields successfully |
