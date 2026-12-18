# Csoport: 70
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-2186_Creat_a_Form_Letter_with_a_new_document.html
# Teszt: AOOTest-2185_Creat_a_Form_Letter_with_the_current_document.html

Feature: Create a Form Letter

  Background:
    Given a Writer document is open

  Scenario: Create a form letter with a new document
    When the user chooses Tools - Mail Merge Wizard
    Then the Mail Merge Wizard dialog is displayed
    When the user selects the current Writer document as the base for the mail merge document and clicks Next
    And the user selects Letter and clicks Next
    And the user clicks the Select Address List button to check the correct address list is used
    And the user selects an address block type, matches the data fields if necessary, and clicks Next
    And the user deselects the Insert personalized salutation box and selects the desired general salutation
    And the user clicks Next and finally Finish to create the mail merge
    Then the form letter is created successfully

  Scenario: Create a form letter with the current document
    When the user chooses Tools - Mail Merge Wizard
    Then the Mail Merge Wizard dialog is displayed
    When the user selects to create a new document as the base for the mail merge document and clicks Next
    And the user selects Letter and clicks Next
    And the user clicks the Select Address List button to check the correct address list is used
    And the user selects an address block type, matches the data fields if necessary, and clicks Next
    And the user deselects the Insert personalized salutation box and selects the desired general salutation
    And the user clicks Next and finally Finish to create the mail merge
    Then the form letter is created successfully
