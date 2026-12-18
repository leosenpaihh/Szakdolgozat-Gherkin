# Cluster: 70
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Create a Form Letter

  Scenario: Create a Form Letter with a new document
    Given a new Writer document is open
    When the user chooses Tools - Mail Merge Wizard
    Then the Mail Merge Wizard dialog is displayed
    When the user selects the current Writer document as the base for the mail merge document and clicks Next
    And the user selects Letter and clicks Next
    And the user clicks the Select Address List button to verify the correct address list
    And the user selects an address block type, matches the data fields if necessary, and clicks Next
    And the user deselects the Insert personalized salutation box and selects the desired general salutation
    And the user clicks Next and finally Finish
    Then the form letter is created successfully

  Scenario: Create a Form Letter with the current document
    Given a new Writer document is open
    When the user chooses Tools - Mail Merge Wizard
    Then the Mail Merge Wizard dialog is displayed
    When the user selects create a new document as the base for the mail merge document and clicks Next
    And the user selects Letter and clicks Next
    And the user clicks the Select Address List button to verify the correct address list
    And the user selects an address block type, matches the data fields if necessary, and clicks Next
    And the user deselects the Insert personalized salutation box and selects the desired general salutation
    And the user clicks Next and finally Finish
    Then the form letter is created successfully