# Cluster: 70
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-2186_Creat_a_Form_Letter_with_a_new_document.html
Feature: Create a Form Letter

  Background:
    Given a text document that contains fields for address data
    And an address database

  Scenario: Creating a form letter using the Mail Merge Wizard
    When I open a writer and choose Tools - Mail Merge Wizard
    Then I see the Mail Merge Wizard dialog
    When I select the current Writer document as the base for the mail merge document and click the Next button
    And I select Letter and click Next
    And I click the Select Address List button to check that I am using the correct address list
    And I select an address block type and match the data fields if necessary and click Next
    And I deselect the Insert personalized salutation box and select the desired general salutation
    When I click Next and finally Finish to create the mail merge
    Then I should create the form letter successfully

# Source: AOOTest-2185_Creat_a_Form_Letter_with_the_current_document.html
Feature: Create a Form Letter

  Background:
    Given a text document that contains fields for address data
    And an address database

  Scenario: Create a form letter with the current document
    When I start a writer and choose Tools - Mail Merge Wizard
    Then I see the Mail Merge Wizard dialog
    When I select to create a new document as the base for the mail merge document and click the Next button
    And I select Letter and click Next
    When I click the Select Address List button to check that I am using the correct address list
    And I select an address block type and match the data fields if necessary and click Next
    When I deselect the Insert personalized salutation box under General salutation
    And I select the salutation that I want on top of all letters
    When I click Next and finally Finish to create the mail merge
    Then I should create the form letter successfully

