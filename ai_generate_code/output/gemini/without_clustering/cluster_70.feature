# Cluster: 70
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-2186_Creat_a_Form_Letter_with_a_new_document.html
Feature: Create a form letter with a new document

  Scenario: Create a form letter using the Mail Merge Wizard
    Given a new Writer document is opened
    When I choose Tools - Mail Merge Wizard
    Then I see the Mail Merge Wizard dialog
    And I select the current Writer document as the base for the mail merge document
    And I click the Next button
    And I select Letter and click the Next button
    And I click the Select Address List button to check the address list
    And I select an address block type and match the data fields if necessary
    And I click the Next button
    And I deselect the Insert personalized salutation box
    And I select the desired General salutation
    And I click the Next button
    And I click the Finish button
    Then a form letter is created successfully

# Source: AOOTest-2185_Creat_a_Form_Letter_with_the_current_document.html
Feature: Create a form letter with the current document

  Scenario: Create a form letter using the Mail Merge Wizard
    Given a new Writer document
    When I choose Tools - Mail Merge Wizard
    Then I see the Mail Merge Wizard dialog
    And I select create a new document as the base for the mail merge document
    And I click Next button
    And I select Letter
    And I click Next
    And I click the Select Address List button
    And I select an address block type
    And I match the data fields if necessary
    And I click Next
    And I deselect the Insert personalized salutation box
    And I select the salutation under General salutation
    And I click Next
    And I click Finish
    Then a form letter is created successfully

