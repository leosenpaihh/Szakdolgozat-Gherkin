# Cluster: 81
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-2023_User_Variable_Input_Field-Edit_content_input_Fields.html
Feature: User variable input field modification

  Background:
    Given the user has opened AOO Writer successfully
    And the user has accessed the Fields dialog by navigating to Menu - Insert - Fields - Others
    And the user has switched to the Variables Tab and selected User Field Variables in the Type list area

  Scenario: Modify content of an input field
    Given the user is inside an input field in the document's text area
    When the user performs edit operations such as inserting or deleting text
    Then only text content shall be inserted into input fields

  Scenario: Apply formatting to the input field text
    Given the user is inside an input field in the document's text area
    When the user applies formatting
    Then the formatting shall be applied to the text content

  Scenario: Insert a new paragraph in the input field
    Given the user is inside an input field in the document's text area
    When the user inserts a 'New Paragraph' character or presses the ENTER key
    Then a line break shall be inserted

  Scenario: Perform undo/redo in the input field
    Given the user has modified the content of the input field
    When the user undoes and redoes several times
    Then the undo/redo operations shall be successful

  Scenario: Save and load documents containing input fields
    Given the user has saved a document containing input fields
    When the user loads the document
    Then the document containing input fields shall load successfully

# Source: AOOTest-2016_Text_Input_Field-Edit_content_input_Fields.html
Feature: Edit content in Input Fields

  Background:
    Given the application is open

  Scenario: Modify content of an Input Field
    When I start AOO Writer
    Then it should start successfully
    When I open the Fields dialog by selecting Menu - Insert - Fields - Others on the Functions pane
    Then it should open successfully
    When I type the text that I want to display as a help tip and click the "Insert" button
    Then the reference should be inserted in the Frame successfully
    When I perform edit operations inside the Input Field in the document's text area
    Then only text content shall be inserted into Input Fields
    When I apply formatting while the cursor is inside an Input Field
    Then applying formatting to text content should be successful
    When I insert a 'New Paragraph' character or press the ENTER key inside an Input Field
    Then it shall result in an insertion of a line break
    When I perform undo/redo several times inside the Input Field
    Then it should undo/redo successfully
    When I save and load documents containing Input Fields
    Then it should save and load documents containing Input Fields successfully

