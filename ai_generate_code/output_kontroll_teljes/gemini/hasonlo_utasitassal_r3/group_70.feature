# Csoport: 70
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-2186_Creat_a_Form_Letter_with_a_new_document.html
# Teszt: AOOTest-2185_Creat_a_Form_Letter_with_the_current_document.html

Feature: Create Form Letter with Mail Merge Wizard

  Background:
    Given I have a new Writer document

  Scenario Outline: Create a form letter using the Mail Merge Wizard
    Given I choose Tools - Mail Merge Wizard
    Then I see the Mail Merge Wizard dialog
    When I select <document_base> as the base for the mail merge document
    And I click Next
    And I select Letter and click Next
    And I click Select Address List to confirm the address list
    And I select an address block type and match the data fields if necessary
    And I click Next
    And I deselect the Insert personalized salutation box
    And I select a General salutation
    And I click Next
    And I click Finish
    Then I should create the form letter successfully

    Examples:
      | document_base                                    |
      | the current Writer document                      |
      | create a new document                            |
