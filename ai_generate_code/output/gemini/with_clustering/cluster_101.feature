# Cluster: 101
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 101
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-1763_Create_a_New_Database.html
Feature: Create a New Database

Scenario: Successfully create a new database
Given I have launched AOO
When I click Database
Then a window titled 'Database Wizard' pops up
When I select step 'Select Database'
And I select 'Create a new database'
And I click 'Next'
Then the Database wizard advances to step 2 'save and proceed'
When I select 'Yes, register the database for me'
And I select 'Open the database for editing'
And I click 'Finish'
Then a 'Save as' window pops up
When I enter file name 'My Contacts'
And I click the 'Save' button
Then a new window titled 'Test.odb' pops up

