# Cluster: 70
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Create a Form Letter using Mail Merge Wizard

  Background:
    Given I have a new Writer document
    And I open the Mail Merge Wizard from Tools

  Scenario Outline: Create a form letter with document source
    When I select <document_source> as the base for the mail merge document
    And I click Next
    And I select Letter and click Next
    And I configure the address list and click Next
    And I deselect the Insert personalized salutation box
    And I select a general salutation
    And I click Next
    And I click Finish
    Then a form letter is created successfully

    Examples:
      | document_source                      |
      | the current Writer document          |
      | create a new document                |