# Csoport: 81
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-2023_User_Variable_Input_Field-Edit_content_input_Fields.html
# Teszt: AOOTest-2016_Text_Input_Field-Edit_content_input_Fields.html

Feature: Input Field Editing Functionality

  Background:
    Given Open AOO

  Scenario Outline: Edit content in Input Fields
    When <action>
    Then <result>

  Examples:
    | action                                                                                  | result                                            |
    | Start AOO Writer                                                                       | Start Successfully.                              |
    | Open the Fields dialog by (Menu - Insert - Fields - Others) on pane Functions         | Open Successfully                                |
    | Switch to Variables Tab, Select User Field Variables in the Type list area            | The reference was inserted successfully          |
    | Switch to Function Tab, Type help tip text and click "Insert" button                  | The reference was inserted in Frame successfully  |
    | While the cursor is inside an Input Field inside the document's text area, edit       | Only text content shall be inserted into Input Fields. |
    | Apply formatting while the cursor is inside an Input Field                              | Applying formatting to text content.              |
    | The insertion of a 'New Paragraph' character or ENTER-Key inside an Input Field        | Shall result into an insertion of a line break    |
    | Undo/Redo several times inside input field                                             | Undo/Redo successfully                             |
    | Save and Load of documents containing Input Fields                                     | Save and Load of documents containing Input Fields successfully |
