# Cluster: 101
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 101
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-1763_Create_a_New_Database.html
Feature: Create a new database

  Background: 
    Given I launch AOO 

  Scenario: Successfully create a new database
    When I click on Database
    Then a window pops up titled 'Database Wizard'
    
    When I select step1 'Select Database' and then select 'Create a new database' and click 'Next'
    Then the Database wizard advances to step 2 'save and proceed'
    
    When I select option 'Yes, register the database for me' and then select 'Open the database for editing' and click 'Finish'
    Then a 'Save as' window pops up
    
    When I give the database a file name let's say 'My Contacts' and click on 'Save' button
    Then a new window pops up titled 'Test.odb'

