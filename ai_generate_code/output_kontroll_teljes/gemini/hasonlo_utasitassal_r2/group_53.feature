# Csoport: 53
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-1768_Object_information_and_display-AOO_Calc.html
# Teszt: AOOTest-1765_Create_Table_in_Design_View.html

Feature: Database Table Creation and Accessibility

Background:
Given AOO is launched
When I click "Database"
Then "Database Wizard" window pops up
When I select "open an existing database file"
And I select the recently used database file "Test"
And I click "Finish"
Then the existing database file "Test.odb" window opens

Scenario Outline: Create a new table in Design View
Given I am in the database window
When I click "Tables"
And I click "Create Table in Design View" in the Tasks panel
Then the "Table Design" window opens
When I enter "<FieldName>" as the Field Name
And I select "<FieldType>" as the Field Type
And I optionally provide a description
Then the Field Properties update to reflect "<EntryRequired>", "<Length>", and "<DefaultValueOrDecimal>"
Examples:
| FieldName      | FieldType      | EntryRequired | Length | DefaultValueOrDecimal |
| BirdName       | Text [VARCHAR] | no            | 50     | Blank                 |
| BirdLength     | Number [Numeric]| No            | 50     | 1                     |
| Dominant Color | Text[Varchar]  | No            | 50     | Blank                 |

Scenario: Save the new table design
Given the "Table Design" window is open
When I click the Close button
And I click "Yes" to save the changes
And I type "Bird" as the Table Name
And I click "OK"
And I click "Yes" on the "No primary key" dialogue box
Then the system returns to the Database window
And the table "Bird" appears in the list
