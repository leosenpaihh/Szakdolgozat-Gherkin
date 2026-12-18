# Cluster: 127
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-2041_Text_Input_Field-Edit_of_input_fields_in_read-only_mode.html
Feature: In-place editing of Input Fields in read-only mode

  Background:
    Given the user has started AOO Writer successfully
    And the user has created a new input field with help tip text and inserted it into the document
    And the document is saved as a .odt file and its properties are set to read-only

  Scenario: Editing input fields in read-only mode
    Given the document is opened in read-only mode
    When the user attempts to edit the input fields
    Then the user should be able to edit the input fields in read-only mode
    And the field shadings for input fields should be visible in read-only mode

# Source: AOOTest-2046_User_Variable_Input_Field-Edit_of_input_fields_in_read-only_mode.html
Feature: In-place editing of Input Fields in read-only mode

  Background:
    Given the user opens AOO Writer
    Then the application starts successfully
    And the user creates a new field by "Create->Field->Others..."
    Then the reference is inserted in Frame successfully
    And the user saves the document as .odt file and changes the file property to read-only

  Scenario: Edit input fields in read-only mode
    Given the document is opened in read-only mode
    When the user attempts to edit the input fields
    Then the user is enabled to edit the Input Fields in read-only mode
    And the field shadings for Input Fields are visible in read-only mode

