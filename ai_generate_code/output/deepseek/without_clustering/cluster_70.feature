# Cluster: 70
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-2186_Creat_a_Form_Letter_with_a_new_document.html
Feature: Create a Form Letter with a New Document

Scenario: Create a form letter using the Mail Merge Wizard
Given a new Writer document is open
When the user chooses Tools - Mail Merge Wizard
Then the Mail Merge Wizard dialog is displayed
When the user selects the current Writer document as the base for the mail merge document and clicks Next
And selects Letter and clicks Next
And clicks the Select Address List button to check that the correct address list is being used
And selects an address block type and matches the data fields if necessary and clicks Next
And deselects the Insert personalized salutation box and selects the salutation under General salutation
And clicks Next and finally Finish
Then the form letter is created successfully
And the manual importance is noted

# Source: AOOTest-2185_Creat_a_Form_Letter_with_the_current_document.html
Feature: Create a Form Letter with the Current Document

  Scenario: Create a form letter using the Mail Merge Wizard
    Given a new Writer document is open
    When the user chooses Tools - Mail Merge Wizard
    Then the Mail Merge Wizard dialog is displayed
    When the user selects create a new document as the base for the mail merge document and clicks Next
    And the user selects Letter and clicks Next
    And on the next step of the wizard the user clicks the Select Address List button to check that the correct address list is used
    And the user selects an address block type, matches the data fields if necessary, and clicks Next
    And the user deselects the Insert personalized salutation box and selects the desired salutation under General salutation
    And the user clicks Next and finally Finish to create the mail merge
    Then the form letter is created successfully

