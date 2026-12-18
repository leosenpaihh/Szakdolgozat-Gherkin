# Cluster: 70
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Create a Form Letter

  Background: 
    Given a text document that contains fields for address data
    And an address database

  Scenario Outline: Create a form letter using the mail merge wizard
    When the user selects "<document_type>" as the base for the mail merge document
    And the user selects "Letter" and clicks the Next button
    And the user checks the address list and matches the data fields if necessary
    And the user deselects the Insert personalized salutation box
    And the user selects the desired general salutation
    And the user clicks Next and finally Finish
    Then a form letter is created successfully

    Examples:
      | document_type                  |
      | current Writer document        |
      | create a new document         |