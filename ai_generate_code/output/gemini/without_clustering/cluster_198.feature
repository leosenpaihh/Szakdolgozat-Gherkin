# Cluster: 198
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-2017_Text_Input_Field-Enter_Leaving_Input_Fields.html
Feature: Enter and Leave Input Fields

Scenario: Verify cursor traveling and interaction with input fields in AOO Writer
Given Start AOO
And Start AOO Writer successfully
When I create a new field by navigating to "Create->Field->Others..."
And I switch to the "Functions" tab
And I select "Input field" in the Type list area
And I type the help tip text for the field
And I click the "Insert" button
And I click the "OK" button
Then the reference is inserted in the frame successfully
And I enter text into the text area
And cursor traveling is possible at the beginning of the Input Field
And I place the cursor right behind the Input Field
And I insert text behind the Input Field
And similar cursor traveling is possible at the end of the Input Field
When the cursor is inside the Input Field
Then entering and leaving an Input Field is indicated to the user by drawing a bounding rectangle around the Input Field

# Source: AOOTest-2043_User_Variable_Input_Field-Enter_Leaving_Input_Fields.html
Feature: User Variable Input Field Cursor Traveling

  Background:
    Given AOO Writer is started successfully

  Scenario: Verify cursor traveling and interaction with input fields
    Given a new field is created via "Create->Field->Others..."
    And the reference is inserted in the frame successfully
    When text is entered in the text area
    Then cursor traveling is possible at the beginning of the Input Field
    And the cursor can be placed right behind the Input Field
    And text can be inserted behind the Input Field
    And similar cursor traveling is possible at the end of the Input Field
    When the cursor is inside the Input Field
    Then entering and leaving the Input Field is indicated by a bounding rectangle around the Input Field

