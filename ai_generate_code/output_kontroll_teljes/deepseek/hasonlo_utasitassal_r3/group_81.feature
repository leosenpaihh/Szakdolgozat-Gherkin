# Csoport: 81
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-2023_User_Variable_Input_Field-Edit_content_input_Fields.html
# Teszt: AOOTest-2016_Text_Input_Field-Edit_content_input_Fields.html

Feature: Edit content of Input Fields

  Scenario Outline: Edit operations inside the document text area
    Given AOO Writer is started
    And the Fields dialog is opened via Menu Insert Fields Others on pane Functions
    And the Variables tab is selected with User Field Variables in the Type list
    When the cursor is inside an Input Field in the document text area
    And an edit operation such as inserting or deleting text is performed
    Then only text content shall be inserted into Input Fields
    And applying formatting to text content is allowed
    And inserting a New Paragraph character or pressing ENTER results in a line break
    And Undo and Redo operations work inside the input field
    And Save and Load of documents containing Input Fields works successfully

  Scenario Outline: Insert a text input field with help tip
    Given AOO Writer is started
    When the Fields dialog is opened via Menu Insert Fields Others on pane Functions and Function tab is selected
    And the text for the help tip is typed and the Insert button is clicked
    Then the reference is inserted in Frame successfully
    When the cursor is inside an Input Field in the document text area
    And an edit operation such as inserting or deleting text is performed
    Then only text content shall be inserted into Input Fields
    And applying formatting to text content is allowed
    And inserting a New Paragraph character or pressing ENTER results in a line break
    And Undo and Redo operations work inside the input field
    And Save and Load of documents containing Input Fields works successfully
