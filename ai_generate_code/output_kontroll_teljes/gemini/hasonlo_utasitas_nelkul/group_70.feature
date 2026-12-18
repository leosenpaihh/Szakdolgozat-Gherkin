# Csoport: 70
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-2186_Creat_a_Form_Letter_with_a_new_document.html
# Teszt: AOOTest-2185_Creat_a_Form_Letter_with_the_current_document.html

Feature: Create Form Letter

Scenario: Create a form letter with a new document
Given I have a new Writer document
When I choose Tools - Mail Merge Wizard
Then I see the Mail Merge Wizard dialog
And I select the current Writer document as the base for the mail merge document
And I click the Next button
And I select Letter and click Next
And I click the Select Address List button to check the address list
And I select an address block type and match the data fields if necessary
And I click Next
And I deselect the Insert personalized salutation box
And I select a general salutation
And I click Next and Finish
Then I create the form letter successfully

Scenario: Create a form letter with the current document
Given I have a Writer document
When I choose Tools - Mail Merge Wizard
Then I see the Mail Merge Wizard dialog
And I select create a new document as the base for the mail merge document
And I click the Next button
And I select Letter and click Next
And I click the Select Address List button to check the address list
And I select an address block type and match the data fields if necessary
And I click Next
And I deselect the Insert personalized salutation box
And I select a general salutation
And I click Next and Finish
Then I create the form letter successfully
