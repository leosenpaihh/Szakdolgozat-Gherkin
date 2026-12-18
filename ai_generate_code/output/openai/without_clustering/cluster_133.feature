# Cluster: 133
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-107_PureText-Character_Color.html
Feature: Test character color functionality in AOO

  Background:
    Given Open AOO

  Scenario: Verify character color after saving to ODT
    When I create a new writer document
    Then the document should be created successfully
    When I insert some text and set the character color
    Then the character color should be set successfully
    When I save the document as ODT
    And I close and reopen the document
    Then the character color should be the same as before

  Scenario: Verify character color after saving to DOC
    When I create a new writer document
    Then the document should be created successfully
    When I insert some text and set the character color
    Then the character color should be set successfully
    When I save the document as DOC
    And I close and reopen the document
    Then the character color should be the same as before

  Scenario: Close AOO
    When I close AOO
    Then AOO should close successfully

# Source: AOOTest-105_PureText-Bakground_color.html
Feature: Character Background Color in AOO

  Background:
    Given Open AOO
  
  Scenario: Set character background color and verify
    When I create a new writer document
    Then the document should be created successfully
    
    When I insert some text and set the background color
    Then the background color should be set successfully
    
    When I save the document as ODT, close AOO, and reopen it
    Then the text background color should be the same as the previous step
    
    When I save the document as DOC, close AOO, and reopen it
    Then the text background color should be the same as the previous step
    
    When I close AOO
    Then AOO should close successfully

