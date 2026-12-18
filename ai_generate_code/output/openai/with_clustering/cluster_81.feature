# Cluster: 81
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Edit content of Input Fields

  Background:
    Given I have opened AOO

  Scenario Outline: Modify/provide content of an Input Field
    When <action>
    Then <result>

  Examples:
    | action                                                                                 | result                                           |
    | Start AOO Writer                                                                      | Start Successfully.                             |
    | Open the Fields dialog by (Menu - Insert - Fields - Others) on pane Functions        | Open Successfully                               |
    | Switch to Variables Tab, Select User Field Variables in the Type list area           | The reference was inserted successfully         |
    | Type the text that you want to display as a help tip and click "Insert" button       | The reference was inserted in Frame successfully |
    | While the cursor is inside an Input Field, perform edit operations                   | Only text content shall be inserted into Input Fields. |
    | Apply formatting while the cursor is inside an Input Field                            | Applying formatting to text content.            |
    | Insert a 'New Paragraph' character or press the ENTER key inside an Input Field       | Shall result in an insertion of a line break    |
    | Undo/Redo several times inside input field                                            | Undo/Redo successfully                          |
    | Save and Load of documents containing Input Fields                                    | Save and Load of documents containing Input Fields successfully |