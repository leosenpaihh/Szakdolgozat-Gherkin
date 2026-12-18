# Cluster: 101
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 101
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-1763_Create_a_New_Database.html
Feature: Create a New Database

Scenario: AOOTest-1763 Create a New Database
  Given Launch AOO and Click Database
  Then A window pops up titled 'Database Wizard'
  When Select step1 'Select Database' and then select 'Create a new database' and click 'Next'
  Then The Database wizard advance to step 2 'save and proceed'
  When Select option 'Yes, register the database for me' and then select 'Open the database for editing' and click 'Finish'
  Then A 'Save as' window pops up
  When Give database a file name let say 'My Contacts' and click on 'Save' button
  Then A new window pop up titled 'Test.odb'

