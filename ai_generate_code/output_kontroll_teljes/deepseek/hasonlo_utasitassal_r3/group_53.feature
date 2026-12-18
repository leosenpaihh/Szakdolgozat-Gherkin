# Csoport: 53
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-1768_Object_information_and_display-AOO_Calc.html
# Teszt: AOOTest-1765_Create_Table_in_Design_View.html

Feature: Database table creation in design view

  Background:
    Given AOO is launched and Database is clicked
    And the Database Wizard window is open
    And the option "open an existing database file" is selected
    And the recently used database file "Test" is selected from the list box
    And Finish is clicked
    Then the existing database file "Test.odb" window opens
    And Tables is clicked
    And "Create Table in Design View" is clicked in the Tasks panel
    Then the Table Design window opens with Field Name, Field Type, Description, and Field Properties

  Scenario Outline: Create table in design view with specified fields
    When "<fieldName>" is entered as the Field Name
    And the Field Type is set to "<fieldType>"
    And a description is entered or left blank for the field
    Then under Field Properties it shows "<headerProperty>"
    And under Field Properties it shows "<property1>"
    And under Field Properties it shows "<property2>"

    Examples:
      | fieldName      | fieldType          | headerProperty           | property1     | property2          |
      | BirdName       | Text [VARCHAR]     | Entry Required---no      | Length---50   | Default Value---Blank |
      | BirdLength     | Number [Numeric]   | Entry Required---No      | Length---50   | Decimal Places---1 |
      | Dominant Color | Text[Varchar]      | Entry Required----No     | Length----50  | Default value----Blank |

  Scenario: Save and confirm the table design
    Given the fields have been entered in the Table Design window
    When the Close button is clicked
    Then a dialogue box opens asking whether to save the changes
    When the "Yes" button is clicked to save the table design
    Then the "Save As" dialogue box opens
    When the Table Name is entered as "Bird" without spaces
    And "OK" is clicked
    Then the "No primary key" dialogue box opens
    When "Yes" is clicked on the "No primary key" dialogue box
    Then the Database window returns and the table "Bird" appears in it
