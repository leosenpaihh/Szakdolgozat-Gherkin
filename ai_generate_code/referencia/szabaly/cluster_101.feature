# Cluster: 101
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 101

# Source: AOOTest-1763_Create_a_New_Database.html
    Scenario: AOOTest-1763 Create a New Database
        Given Launch AOO and Click Database.
        When Select step1 'Select Database' and then select 'Create a new database' and click 'Next'
        When Select option 'Yes, register the database for me' and then select 'Open the database for editing' and click 'Finish'.
        When Give database a file name let say 'My Contacts' and click on 'Save' button.
        Then A new window pop up titled 'Test.odb'.
