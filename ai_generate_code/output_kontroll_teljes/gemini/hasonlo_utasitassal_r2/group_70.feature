# Csoport: 70
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-2186_Creat_a_Form_Letter_with_a_new_document.html
# Teszt: AOOTest-2185_Creat_a_Form_Letter_with_the_current_document.html

Feature: Create Form Letter using Mail Merge Wizard

  Background:
    Given I have a new Writer document
    And I open the Mail Merge Wizard from the Tools menu

  Scenario Outline: Create a form letter from a document
    When I select <document_type> as the base for the mail merge
    And I click the Next button
    And I select Letter and click the Next button
    And I select an address list and match data fields if necessary
    And I click the Next button
    And I deselect the Insert personalized salutation box
    And I select a general salutation
    And I click Next and Finish
    Then I should create the form letter successfully

    Examples:
      | document_type                |
      | current Writer document      |
      | new document                 |
