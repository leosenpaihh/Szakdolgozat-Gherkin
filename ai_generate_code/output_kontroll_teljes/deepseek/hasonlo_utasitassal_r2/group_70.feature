# Csoport: 70
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-2186_Creat_a_Form_Letter_with_a_new_document.html
# Teszt: AOOTest-2185_Creat_a_Form_Letter_with_the_current_document.html

Feature: Create a Form Letter with Mail Merge Wizard

  Background:
    Given a text document that contains fields for address data
    And an address database is available
    And a new Writer document is open
    And the user chooses Tools - Mail Merge Wizard
    Then the Mail Merge Wizard dialog is displayed

  Scenario Outline: Create a form letter using the selected base document
    Given the user selects "<baseDocument>" as the base for the mail merge document
    When the user clicks Next
    And the user selects Letter and clicks Next
    And the user clicks the Select Address List button and confirms the correct address list
    And the user selects an address block type and matches the data fields if necessary
    And the user clicks Next
    And the user deselects the Insert personalized salutation box
    And the user selects the desired general salutation
    And the user clicks Next and finally Finish
    Then the form letter is created successfully

    Examples:
      | baseDocument              |
      | the current Writer document |
      | a new document            |
