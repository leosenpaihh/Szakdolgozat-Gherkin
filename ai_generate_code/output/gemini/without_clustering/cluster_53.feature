# Cluster: 53
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-1768_Object_information_and_display-AOO_Calc.html
Feature: Object information and display accessibility for AOO Calc

  Scenario: Verify accessibility of AOO Calc Table Design information
    Given I launch AOO and click Database
    Then the Database Wizard window pops up
    When I select open an existing database file and select Test from the list box
    And I click Finish
    Then the Existing database file Test.odb window opens up
    When I click Tables then click Create Table in Design View
    Then the Table Design window opens with Field Name, Field Type, Description and Field Properties
    When I type BirdName as first Field Name with default Field Type Text [VARCHAR]
    Then the Field Properties show Entry Required no, Length 50, Default Value Blank
    When I click in the next row and enter BirdLength as next Field Name with Field Type Number [Numeric]
    Then the Field Properties show Entry Required No, Length 50, Decimal Places 1
    When I click in the next row and enter Dominant Color as next Field Name with Field Type Text [Varchar]
    Then the Field Properties show Entry Required No, Length 50, Default value Blank
    When I click the Close button
    Then a dialogue box opens asking Do you want to save the changes
    When I click the Yes button to save table design
    Then the Save As dialogue box opens up
    When I type Table Name as Bird and click OK
    Then the No primary key dialogue box opens up
    When I click Yes on No primary key dialogue box
    Then the application returns to the Database window and the table appears with the name Bird

# Source: AOOTest-1765_Create_Table_in_Design_View.html
Feature: Create Table in Design View

Scenario: Successfully create a new table in design view
Given I launch AOO and click "Database"
Then the "Database Wizard" window pops up
When I select "open an existing database file" and choose "Test" from the list box
And I click "Finish"
Then the existing database file "Test.odb" window opens up
When I click "Tables"
And I click "Create Table in Design View" in the Tasks panel
Then the Table Design window opens with Field Name, Field Type, and Description columns
When I enter "BirdName" as the first Field Name with Field Type "Text [VARCHAR]"
Then the Field Properties should show default settings
When I enter "BirdLength" as the next Field Name with Field Type "Number [Numeric]"
Then the Field Properties should show decimal places settings
When I enter "Dominant Color" as the next Field Name with Field Type "Text [Varchar]"
And I click the Close button
Then a dialogue box asks to save the changes
When I click "Yes" to save the table design
Then the "Save As" dialogue box opens
When I type "Bird" as the Table Name and click "OK"
Then the "No primary key" dialogue box opens
When I click "Yes" to create a primary key
Then the system returns to the Database window and the table "Bird" appears in the list

