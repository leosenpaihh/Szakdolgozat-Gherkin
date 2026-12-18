# Cluster: 70
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 70

# Source: AOOTest-2186_Creat_a_Form_Letter_with_a_new_document.html
    Scenario: AOOTest-2186 Creat a Form Letter with a new document
        Given New a writer, choose Tools - Mail Merge Wizard
        Then You see the Mail Merge Wizard dialog.
        When Select the current Writer document as the base for the mail merge document., and click Next button
        When Select Letter and click Next.
        When On the next step of the wizard, click the Select Address List button to check that you are using the correct address list. Select an address block type, match the data fields if necessary, and click Next.
        When Next follows the Create a salutation step. Deselect the Insert personalized salutation box. Under General salutation, select the salutation that you want on top of all letters.
        When Click Next and finally Finish to create the mail merge
        Then create form letter successfully

# Source: AOOTest-2185_Creat_a_Form_Letter_with_the_current_document.html
    Scenario: AOOTest-2185 Creat a Form Letter with the current document
        Given New a writer, choose Tools - Mail Merge Wizard
        Then You see the Mail Merge Wizard dialog.
        When Select create a new document as the base for the mail merge document., and click Next button
        When Select Letter and click Next.
        When On the next step of the wizard, click the Select Address List button to check that you are using the correct address list. Select an address block type, match the data fields if necessary, and click Next.
        When Next follows the Create a salutation step. Deselect the Insert personalized salutation box. Under General salutation, select the salutation that you want on top of all letters.
        When Click Next and finally Finish to create the mail merge
        Then create form letter successfully
