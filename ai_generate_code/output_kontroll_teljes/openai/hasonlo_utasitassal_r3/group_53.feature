# Csoport: 53
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-1768_Object_information_and_display-AOO_Calc.html
# Teszt: AOOTest-1765_Create_Table_in_Design_View.html

Feature: Accessibility for AOO Calc

  Background:
    Given Launch AOO and Click "Database"
    Then "Database Wizard" window pops up

  Scenario Outline: Create table in Design View
    When In Database Wizard, check option "open an existing database file" and select recently used db file "Test" from list box then click "Finish"
    Then Existing database file "Test.odb" window opens up
    When Click "Tables" then in the Tasks panel click on "Create Table in Design View"
    Then Table Design window opens up with Field Name, Field Type, Description and in bottom pane is Field Properties
    When Type "<FieldName>" as first Field Name and select default Field Type as "<FieldType>" and type in a description for field in the description area or leave description blank
    Then Under Field Properties it shows: Entry Required---<EntryRequired>, Length---<Length>, Default Value---<DefaultValue>
    And Click in the next row and enter "<NextFieldName>" as next Field Name and change Field Type as "<NextFieldType>" and type in a description for field in the description area or leave description blank
    Then Under Field Properties it shows: Entry Required---<NextEntryRequired>, Length---<NextLength>, Decimal Places---<DecimalPlaces>
    And Click the Close button
    Then A dialogue box opens up asking Do you want to save the changes?
    When Click the "Yes" button to save table design
    Then "Save As" dialogue box opens up
    When Type Table Name as "Bird" (Do not use spaces in the name), then click "OK"
    Then "No primary key" dialogue box opens up
    When Click "Yes" on "No primary key" dialogue box to create primary key
    Then It will be returned to Database window and table appears in it with the name "Bird"

  Examples:
    | FieldName   | FieldType         | EntryRequired | Length | DefaultValue | NextFieldName  | NextFieldType          | NextEntryRequired | NextLength | DecimalPlaces |
    | BirdName    | Text [VARCHAR]    | no            | 50     | Blank        | BirdLength     | Number [Numeric]       | No               | 50        | 1             |
    | BirdLength  | Number [Numeric]  | No            | 50     | Blank        | Dominant Color  | Text[Varchar]          | No               | 50        |               |
    | Dominant Color | Text[Varchar]   | No            | 50     | Blank        |                 |                        |                  |           |               |
