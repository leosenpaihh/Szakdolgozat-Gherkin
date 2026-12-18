# Cluster: 177
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 177
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-108_PureText-Change_Case.html
Feature: Test Change Case in AOO

  Background:
    Given I open AOO

  Scenario: Change case of text and verify
    When I create a new writer document
    Then document should be created successfully

    When I insert some text and set change case to "capital every word"
    Then change case should be set successfully

    When I repeat the previous step for 4 times and set change case to lower case, upper case, small caps case, no case
    Then change case should be set successfully for each case

    When I save the document as ODT
    And I close AOO
    And I reopen the document
    Then the text change case should be verified

    When I save the document as DOC
    And I close AOO
    And I reopen the document
    Then the text change case should be verified again

    When I close AOO
    Then AOO should close successfully

