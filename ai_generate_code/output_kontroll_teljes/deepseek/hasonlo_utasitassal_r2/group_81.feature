# Csoport: 81
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-2023_User_Variable_Input_Field-Edit_content_input_Fields.html
# Teszt: AOOTest-2016_Text_Input_Field-Edit_content_input_Fields.html

Feature: Edit content of Input Fields

  Scenario: Edit User Variable Input Field content
    Given AOO Writer is started successfully
    And the Fields dialog is opened on the Functions pane
    And the Variables tab is selected with User Field Variables in the Type list
    And an Input Field reference is inserted successfully
    When the cursor is inside an Input Field in the document text area and edit operations such as insert texts and delete texts are performed
    Then only text content shall be inserted into Input Fields
    When formatting is applied while the cursor is inside an Input Field
    Then formatting is applied to text content
    When a New Paragraph character or the ENTER key is input inside an Input Field
    Then a line break shall be inserted
    When Undo/Redo is performed several times inside the Input Field
    Then Undo/Redo succeeds
    When the document containing Input Fields is saved and loaded
    Then the document containing Input Fields is saved and loaded successfully

  Scenario: Edit Function Input Field content
    Given AOO Writer is started successfully
    And the Fields dialog is opened on the Functions pane with the Function tab selected
    And the help tip text is typed and the Insert button is clicked
    And an Input Field reference is inserted in Frame successfully
    When the cursor is inside an Input Field in the document text area and edit operations such as insert texts and delete texts are performed
    Then only text content shall be inserted into Input Fields
    When formatting is applied while the cursor is inside an Input Field
    Then formatting is applied to text content
    When a New Paragraph character or the ENTER key is input inside an Input Field
    Then a line break shall be inserted
    When Undo/Redo is performed several times inside the Input Field
    Then Undo/Redo succeeds
    When the document containing Input Fields is saved and loaded
    Then the document containing Input Fields is saved and loaded successfully
