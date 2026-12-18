# Csoport: 70
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-2186_Creat_a_Form_Letter_with_a_new_document.html
# Teszt: AOOTest-2185_Creat_a_Form_Letter_with_the_current_document.html

Feature: Create a Form Letter

  Background: 
    Given a text document that contains fields for address data
    And an address database

  Scenario: Create a Form Letter with a New Document
    When I open a writer and choose Tools - Mail Merge Wizard
    Then I see the Mail Merge Wizard dialog
    When I select the current Writer document as the base for the mail merge document and click the Next button
    When I select Letter and click Next
    When I click the Select Address List button to check the correct address list
    And I select an address block type and match the data fields if necessary and click Next
    When I deselect the Insert personalized salutation box
    And I select the salutation I want on top of all letters
    When I click Next and finally Finish to create the mail merge
    Then I create the form letter successfully

  Scenario: Create a Form Letter with the Current Document
    When I open a writer and choose Tools - Mail Merge Wizard
    Then I see the Mail Merge Wizard dialog
    When I select create a new document as the base for the mail merge document and click the Next button
    When I select Letter and click Next
    When I click the Select Address List button to check the correct address list
    And I select an address block type and match the data fields if necessary and click Next
    When I deselect the Insert personalized salutation box
    And I select the salutation I want on top of all letters
    When I click Next and finally Finish to create the mail merge
    Then I create the form letter successfully
