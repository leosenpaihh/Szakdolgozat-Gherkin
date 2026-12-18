# Cluster: 182
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-166_PureText-Locale.html
Feature: Test Default Locale in AOO

  Background:
    Given the application AOO is open

  Scenario: Save and check locale with ODT format
    When I create a new writer document
    Then the document should be created successfully
    When I save the document as ODT
    And I close and reopen the application
    Then the locale should remain the same as the default setting

  Scenario: Save and check locale with DOC format
    When I create a new writer document
    Then the document should be created successfully
    When I save the document as DOC
    And I close and reopen the application
    Then the locale should remain the same as the default setting

  Scenario: Close the application
    When I close AOO
    Then the application should close successfully

# Source: AOOTest-169_PureText-Hyperlink.html
Feature: Pure Text Hyperlink Functionality

  Background: 
    Given the application AOO is open

  Scenario: Test set text as object hyperlink
    When I create a new writer document
    Then the document should be created successfully
    When I save the document as ODT
    And I close and reopen the document
    Then I should be able to check the pure text hyperlink
    When I save the document as DOC
    And I close and reopen the document
    Then I should be able to check the pure text hyperlink
    When I close AOO
    Then AOO should be closed

