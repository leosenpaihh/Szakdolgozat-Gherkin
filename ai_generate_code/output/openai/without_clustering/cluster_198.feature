# Cluster: 198
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-2017_Text_Input_Field-Enter_Leaving_Input_Fields.html
Feature: Input Field Behavior

  Background:
    Given the user has opened AOO Writer

  Scenario: Entering and Leaving an Input Field
    When the user creates a new field by navigating to "Create -> Field -> Others..."
    And the user switches to the Functions Tab
    And the user selects "Input field" in the Type list area
    And the user types the text that they want to display as a help tip
    And the user clicks the Insert button
    And the user clicks the OK button
    Then the reference should be inserted in Frame successfully
    
    When the user enters the text in the text area
    Then cursor traveling should be possible at the beginning of the Input Field
    
    When the user places the cursor right behind the Input Field
    And the user inserts text behind the Input Field
    Then similar cursor traveling should be possible at the end of the Input Field
    
    When the cursor is inside the Input Field
    Then entering and leaving the Input Field will be indicated to the user by drawing a bounding rectangle around the Input Field

# Source: AOOTest-2043_User_Variable_Input_Field-Enter_Leaving_Input_Fields.html
Feature: User Variable Input Field

  Background:
    Given the user has opened AOO Writer

  Scenario: Entering and leaving an Input Field
    When the user creates a new field by "Create->Field->Others..."
    Then the reference is inserted in Frame successfully
    When the user enters the text in the text area
    Then cursor traveling is possible at the beginning of the Input Field
    When the cursor is placed right behind an Input Field
    Then text can be inserted behind the Input Field
    And similar cursor traveling is possible at the end of the Input Field
    When the cursor is inside the Input Field
    Then entering and leaving an Input Field will be indicated to the user by drawing a bounding rectangle around the Input Field

