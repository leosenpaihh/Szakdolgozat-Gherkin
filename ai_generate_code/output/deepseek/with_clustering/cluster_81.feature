# Cluster: 81
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Edit content of input fields

  Scenario Outline: Edit content of input fields
    Given Start AOO Writer
    When Open the Fields dialog by Menu - Insert - Fields - Others on pane <pane>
    And Switch to <tab> Tab and <selection>
    And While the cursor is inside an Input Field inside the document's text area, perform edit operation such as insert texts or delete texts
    Then Only text content shall be inserted into Input Fields
    When Apply a formatting while the cursor is inside an Input Field
    Then Applying formatting to text content
    When The insertion of a 'New Paragraph' character or the key input of the ENTER-Key inside an Input Field
    Then Shall result into an insertion of a line break
    When Undo/Redo several times inside input field
    Then Undo/Redo successfully
    When Save and Load of documents containing Input Fields
    Then Save and Load of documents containing Input Fields successfully

    Examples:
      | pane   | tab        | selection                                      |
      | Functions | Variables  | Select User Field Variables in the Type list area |
      | Function | Function   | Type the text that you want to display as a help tip when you rest the mouse pointer over the field, and click "Insert" button |