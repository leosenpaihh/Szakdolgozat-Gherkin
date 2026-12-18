# Cluster: 119
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Text Input Field in Microsoft Word

  Background:
    Given To enable the user to enter respectively leave an Input Field special hidden characters are inserted for the cursor traveling
    And Open AOO

  Scenario Outline: Validate input field handling in Microsoft Word
    When <Action1>
    Then <Result1>
    When <Action2>
    Then <Result2>
    When <Action3>
    Then <Result3>

  Examples:
    | Action1                                                                                                 | Result1                                                |
    | Start AOO Writer                                                                                       | Start Successfully.                                   |
    | Create a new field by "Create->Field->Others...",                                                    | The reference was inserted in Frame successfully      |
    
    | Action2                                                                                                 | Result2                                                |
    | Save as .doc file, open and check input field in MS Office                                          | In general Input Fields will be exported as Microsoft Word FORMTEXT fields.  |
    
    | Action3                                                                                                 | Result3                                                |
    | When imported Microsoft Word FILLIN fields, save as .doc file, open and check input field in MS Office | these will be exported as Microsoft Word FILLIN fields unless the Input Field's help text or tooltip text is filled. |