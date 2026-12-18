# Csoport: 53
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-1768_Object_information_and_display-AOO_Calc.html
# Teszt: AOOTest-1765_Create_Table_in_Design_View.html

Feature: Apache OpenOffice Database Table Design

Background:
Given the application is launched
When I click "Database"
Then the "Database Wizard" window pops up
When I select "open an existing database file"
And I select "Test.odb" from the list box
And I click "Finish"
Then the "Test.odb" window opens up

Scenario Outline: Create and verify table in Design View
Given I am in the Database window
When I click "Tables"
And I click "Create Table in Design View"
Then the Table Design window opens
When I enter field name "<FieldName>"
And I select field type "<FieldType>"
Then the Field Properties should reflect "<ExpectedProperties>"
And I click the Close button
And I click "Yes" to save changes
And I provide table name "<TableName>"
And I click "OK"
And I confirm to create a primary key
Then the table "<TableName>" should appear in the Database window

Examples:
| FieldName      | FieldType      | ExpectedProperties | TableName |
| BirdName       | Text [VARCHAR] | Entry Required: no | Bird      |
| BirdLength     | Number [Numeric]| Decimal Places: 1  | Bird      |
| Dominant Color | Text [Varchar] | Default Value: Blank | Bird      |

Scenario: Verify Accessibility for AOO Calc Object information
Given I am in the AOO Calc interface
Then the system should provide Visual focus indicator
And Information about user interface objects should be accessible
And Labels should be clearly defined
And Text content should be readable by assistive technology
But if any test fails, it must be marked as [Accessibility][IA2] issue in bugzilla
