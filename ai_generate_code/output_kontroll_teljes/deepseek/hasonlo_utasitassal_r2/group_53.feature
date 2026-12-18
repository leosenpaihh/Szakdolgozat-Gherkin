# Csoport: 53
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-1768_Object_information_and_display-AOO_Calc.html
# Teszt: AOOTest-1765_Create_Table_in_Design_View.html

Feature: Create Table in Design View

  Scenario Outline: Create a table in Design View with field properties
    Given AOO is launched and "Database" is clicked
    Then the "Database Wizard" window pops up
    When the option "open an existing database file" is checked and the recently used db file "Test" is selected from the list box and "Finish" is clicked
    Then the existing database file "Test.odb" window opens up
    When "Tables" is clicked and "Create Table in Design View" is clicked in the Tasks panel
    Then the Table Design window opens up with Field Name, Field Type, Description and Field Properties in the bottom pane
    When "<fieldName>" is typed as the next Field Name and "<fieldType>" is selected as the Field Type and a description is entered or left blank
    Then the Field Properties show "<fieldProperties>"
    When the Close button is clicked
    Then a dialogue box opens up asking whether to save the changes
    When the "Yes" button is clicked to save the table design
    Then a "Save As" dialogue box opens up
    When the Table Name "Bird" is typed without spaces and "OK" is clicked
    Then a "No primary key" dialogue box opens up
    When "Yes" is clicked on the "No primary key" dialogue box to create a primary key
    Then the Database window is shown again and the table appears in it with the name "Bird"

    Examples:
      | fieldName      | fieldType          | fieldProperties                                                        |
      | BirdName       | Text [VARCHAR]     | Entry Required---no, Length---50, Default Value---Blank                |
      | BirdLength     | Number [Numeric]   | Entry Required---No, Length---50, Decimal Places---1                   |
      | Dominant Color | Text [Varchar]     | Entry Required----No, Lenght----50, Default value----Blank             |
