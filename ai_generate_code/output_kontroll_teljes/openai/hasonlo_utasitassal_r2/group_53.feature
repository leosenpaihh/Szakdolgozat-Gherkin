# Csoport: 53
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-1768_Object_information_and_display-AOO_Calc.html
# Teszt: AOOTest-1765_Create_Table_in_Design_View.html

Feature: AOO Calc Accessibility and Table Creation

  Background:
    Given the user has launched AOO and clicked "Database"

  Scenario Outline: Validate database operations and table creation
    When <action>
    Then <result>

    Examples:
      | action                                                                           | result                                          |
      | Click "Database Wizard"                                                      | "Database Wizard" window pops up.             |
      | In Database Wizard, check option "open an existing database file" and select recently used db file "Test" from list box then click "Finish" | Existing database file "Test.odb" window opens up. |
      | Click "Tables" then in the Tasks panel click on "Create Table in Design View" | Table Design window opens up with Field Name, Field Type, Description and in bottom pane is Field Properties. |
      | Type "BirdName" as first Field Name and select default Field Type as "Text [VARCHAR]" and type in a description for field in the description area or leave description blank. | Under Field Properties it shows: Entry Required---no, Length---50, Default Value---Blank (which are default) or set as desired. |
      | Click in the next row and enter "BirdLength" as next Field Name and change Field Type as "Number [Numeric]" and type in a description for field in the description area or leave description blank. | Under Field Properties it shows: Entry Required---No, Length---50, Decimal Places---1 or set as desired. |
      | Click in the next row and enter "Dominant Color" as next Field Name and change Field Type as "Text[Varchar]" and type in a description for field in the description area or leave blank. | Under Field Properties it shows: Entry Required----No, Length----50, Default value----Blank or set as required. |
      | Click the Close button.                                                       | A dialogue box opens up asking Do you want to save the changes? |
      | Click the "Yes" button to save table design.                                   | "Save As" dialogue box opens up.             |
      | Type Table Name as "Bird" (Do not use spaces in the name), then click "OK".  | "No primary key" dialogue box opens up.      |
      | Click "Yes" on "No primary key" dialogue box to create primary key.           | It will return to Database window and table appears in it with the name "Bird". |
