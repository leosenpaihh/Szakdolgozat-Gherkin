# Cluster: 127
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Editing Input Fields in Read-Only Mode

  Background:
    Given the AOO application is open

  Scenario Outline: In-place editing of Input Fields is allowed when the document is in read-only mode
    When I "<action>"
    Then "<expected_result>"

    Examples:
      | action                                                                                                    | expected_result                                               |
      | Start AOO Writer                                                                                         | Start Successfully.                                          |
      | Create a new field by "Create->Field->Others...", Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field. Click Insert button. Click OK button. | The reference was inserted in Frame successfully           |
      | Save as .odt file and change file property to read-only                                                  |                                                             |
      | Open the document in read-only mode, Edit input fields                                                  | Enable to edit of Input Fields in read-only mode           |
      | Check the field shadings for Input Fields                                                                 | Also the field shadings for Input Fields are visible in read-only mode. |