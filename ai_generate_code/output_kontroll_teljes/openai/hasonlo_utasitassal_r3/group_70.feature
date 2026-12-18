# Csoport: 70
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-2186_Creat_a_Form_Letter_with_a_new_document.html
# Teszt: AOOTest-2185_Creat_a_Form_Letter_with_the_current_document.html

Feature: Create a Form Letter

  Background: 
    Given a text document that contains fields for address data
    And an address database

  Scenario Outline: Create a form letter using a mail merge wizard
    When a user <action> 
    Then the user sees the Mail Merge Wizard dialog
    When the user selects <document_type> as the base for the mail merge document and clicks Next
    When the user selects Letter and clicks Next
    When the user checks the correct address list and selects an address block type, matches the data fields if necessary, and clicks Next
    When the user deselects the Insert personalized salutation box, selects the general salutation, and clicks Next
    And the user clicks Finish
    Then the form letter is created successfully

  Examples:
    | action                             | document_type                     |
    | chooses Tools - Mail Merge Wizard  | the current Writer document       |
    | selects create a new document     | create a new document            |
