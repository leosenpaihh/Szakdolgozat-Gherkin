# Csoport: 70
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-2186_Creat_a_Form_Letter_with_a_new_document.html
# Teszt: AOOTest-2185_Creat_a_Form_Letter_with_the_current_document.html

Feature: Create a Form Letter

  Background:
    Given I have a text document that contains fields for address data
    And I have an address database

  Scenario Outline: Create a form letter using a mail merge wizard
    When I open the writer and choose Tools - Mail Merge Wizard
    Then I see the Mail Merge Wizard dialog
    When I select <document_type> as the base for the mail merge document
    And I click the Next button
    When I select Letter and click Next
    And I click the Select Address List button
    And I check that I am using the correct address list
    And I select an address block type
    And I match the data fields if necessary
    And I click Next
    When I deselect the Insert personalized salutation box
    And I select the salutation that I want on top of all letters
    And I click Next
    And I click Finish to create the mail merge
    Then I create the form letter successfully

  Examples:
    | document_type                         |
    | current document                      |
    | new document                          |
