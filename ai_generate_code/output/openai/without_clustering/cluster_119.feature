# Cluster: 119
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-2047_Text_Input_Field-Microsoft_Word_binary_filter_2.html
Feature: AOO Text Input Field Functionality in Microsoft Word

  Background:
    Given the user has opened AOO Writer

  Scenario: Inserting special hidden characters in Input Field
    When the user creates a new field by selecting "Create->Field->Others..."
    Then the reference should be inserted in the frame successfully

  Scenario: Exporting Input Fields as Microsoft Word FORMTEXT fields
    When the user saves the document as a .doc file
    And opens the file in MS Office
    Then the input fields should be exported as Microsoft Word FORMTEXT fields

  Scenario: Importing Microsoft Word FILLIN fields
    Given the user has imported Microsoft Word FILLIN fields
    When the user saves the document as a .doc file
    And opens the file in MS Office
    Then the input fields should be exported as Microsoft Word FILLIN fields unless the Input Field's help text or tooltip text is filled

# Source: AOOTest-2040_Text_Input_Field-Microsoft_Word_binary_filter.html
Feature: Input Field in AOO Writer

  Background:
    Given the user has AOO Writer installed

  Scenario: Inserting and checking input field in Microsoft Word
    When the user opens AOO Writer
    Then it should start successfully
    When the user creates a new field by navigating to "Create->Field->Others..."
    And switches to the Functions Tab
    And selects "Input field" in the Type list area
    And types the text that they want to display as a help tip when the mouse pointer is over the field
    And clicks the Insert button
    And clicks the OK button
    Then the reference should be inserted in the frame successfully
    When the user saves the document as a .doc file
    And opens the file in MS Office
    Then the input field should be exported as a Microsoft Word FORMTEXT field
    When the user imports a Microsoft Word FILLIN field and saves it as a .doc file
    And opens the file in MS Office
    Then it should be exported as a Microsoft Word FILLIN field unless the Input Field's help text or tooltip text is filled

