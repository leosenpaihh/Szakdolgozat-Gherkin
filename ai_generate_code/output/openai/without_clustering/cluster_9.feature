# Cluster: 9
# AI: OPENAI
# Tesztesetek száma: 8

# Source: AOOTest-106_PureText-Blink.html
Feature: Test Blink Effect in Text Documents

  Background:
    Given Open AOO

  Scenario: Verify blink effect in text after saving and reopening
    When I create a new writer document
    Then the document should be created successfully
    When I insert some text and set blink effect for the text
    Then the blink effect should be set successfully
    When I save the document as ODT
    And I close and reopen the document
    Then the text blink effect should be present
    When I save the document as DOC
    And I close and reopen the document
    Then the text blink effect should be present
    When I close AOO
    Then AOO should be closed successfully

# Source: AOOTest-170_PureText-Outline_Effect.html
Feature: Pure Text Outline Effect

  Background:
    Given I open AOO

  Scenario: Test set pure text outline effect
    When I create a new writer document
    Then the document should be created successfully

    When I input some text and set the outline effect
    Then the setting should be successful

    When I save to ODT and close the application
    Then I should be able to reopen and check the text outline effect
    And the outline effect should be the same as set in the previous step

    When I save to DOC and close the application
    Then I should be able to reopen and check the text outline effect
    And the outline effect should be the same as set in the previous step

    When I close AOO
    Then the application should close successfully

# Source: AOOTest-109_PureText-Emphasis.html
Feature: Pure Text Emphasis Effect

  Background: 
    Given Open AOO

  Scenario: Test set pure text emphasis effect
    When I create a new text document
    Then new successfully
    When I insert some text and set emphasis effect as ACCENT_ABOVE
    Then setting successfully
    When I repeat step 2 for 8 times and set emphasis effect as ACCENT_BELOW, CIRCLE_ABOVE, CIRCLE_BELOW, DISK_ABOVE
    Then setting successfully
    When I save to odt
    And I close and reopen to check the emphasis effect
    Then same with setting in step 2 & 3
    When I save to doc
    And I close and reopen to check the emphasis effect
    Then same with setting in step 2 & 3
    When I close AOO

# Source: AOOTest-168_PureText-Hidden.html
Feature: Test Hidden Text Effect in AOO

  Background:
    Given I open AOO

  Scenario: Check hidden text effect in different formats
    When I create a new writer document
    Then the document should be created successfully
    
    When I input some text and set hidden effect for the text
    Then the setting should be successful
    
    When I save the document as ODT, close and reopen it
    Then the hidden effect should be the same as the setting
    
    When I save the document as DOC, close and reopen it
    Then the hidden effect should be the same as the setting
    
    When I close AOO
    Then AOO should close successfully

# Source: AOOTest-171_PureText-Position.html
Feature: Test Pure Text Position

  Background:
    Given open AOO

  Scenario: Save and verify pure text position in ODT and DOC
    When new a writer document
    Then new successfully
    When input some text and set position as superscript
    Then setting successfully
    When repeat step 2 for 2 times and setting pure text position as subscript, normal
    Then setting successfully
    When save to odt
    And close and reopen to check the pure text position
    Then same with setting in step 2 & 3
    When save to doc
    And close and reopen to check the pure text position
    Then same with setting in step 2 & 3
    When close AOO
    Then close successfully

# Source: AOOTest-172_PureText-Relief_Effect.html
Feature: Pure Text Relief Effect Testing

  Background:
    Given open AOO

  Scenario: Test pure text relief effect
    When I create a new writer document
    Then I should see "new successfully"
    When I input some text and set the relief effect
    Then I should see "setting successfully"
    When I save to odt
    And I close and reopen to check the pure text relief effect
    Then I should see "same with setting in step 2"
    When I save to doc
    And I close and reopen to check the pure text relief effect
    Then I should see "same with setting in step 2"
    When I close AOO
    Then I should see "close successfully"

# Source: AOOTest-174_PureText-Shadow.html
Feature: Pure Text Shadow in AOO

  Background:
    Given the user has AOO open

  Scenario: Save and check shadow setting for ODT
    When the user creates a new writer document
    Then the document should be created successfully
    When the user inputs some text and sets shadow
    Then the shadow setting should be set successfully
    When the user saves the document as ODT
    And the user closes AOO
    And the user reopens AOO
    Then the shadow setting should match what was set previously

  Scenario: Save and check shadow setting for DOC
    When the user saves the document as DOC
    And the user closes AOO
    And the user reopens AOO
    Then the shadow setting should match what was set previously

  Scenario: Close AOO
    When the user closes AOO
    Then AOO should close successfully

# Source: AOOTest-175_PureText-Font_Size.html
Feature: Test Font Size Functionality in AOO

  Background:
    Given I open AOO

  Scenario: Set font size and verify after saving in different formats
    When I create a new writer document
    Then the document should be created successfully

    When I input some text and set the font size for the text
    Then the font size should be set successfully

    When I save the document as odt
    And I close AOO
    And I reopen AOO
    Then the font size should be the same as set previously

    When I save the document as doc
    And I close AOO
    And I reopen AOO
    Then the font size should be the same as set previously

    When I close AOO
    Then AOO should close successfully

