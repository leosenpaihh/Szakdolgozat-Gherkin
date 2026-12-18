# Cluster: 53
# AI: OPENAI
# Tesztesetek száma: 2

Feature: AOO Calc Accessibility and Table Creation

  Background: 
    Given AOO is launched

  Scenario Outline: Create and save a table in design view
    When <action>
    Then <expected_result>

  Examples:
    | action                                                                                                  | expected_result                                               |
    | Click "Database".                                                                                       | "Database Wizard" window pops up.                           |
    | In Database Wizard, check option "open an existing database file" and select recently used db file "Test" from list box then click "Finish" | Existing database file "Test.odb" window opens up.        |
    | Click "Tables" then in the Tasks panel click on "Create Table in Design View".                        | Table Design window opens up with Field Name, Field Type, Description and in bottom pane is Field Properties. |
    | Type "BirdName" as first Field Name and select default Field Type as "Text [VARCHAR]" and type in a description for field in the description area or leave description blank. | Under Field Properties it shows: Entry Required---no, Length---50, Default Value---Blank (which are default) or set as desired. |
    | Click in the next row and enter "BirdLength" as next Field Name and change Field Type as "Number [Numeric]" and type in a description for field in the description area or leave description blank. | Under Field Properties it shows: Entry Required---No, Length---50, Decimal Places---1 or set as desired. |
    | Click in the next row and enter "Dominant Color" as next Field Name and change Field Type as "Text[Varchar]" and type in a description for field in the description area or leave blank. | Under Field Properties it shows: Entry Required----No, Length----50, Default value----Blank or set as required. |
    | Click the Close button.                                                                                 | A dialogue box opens up asking Do you want to save the changes? |
    | Click the "Yes" button to save table design.                                                            | "Save As" dialogue box opens up.                           |
    | Type Table Name as "Bird" (Do not use spaces in the name), then click "OK".                          | "No primary key" dialogue box opens up.                    |
    | Click "Yes" on "No primary key" dialogue box to create primary key.                                    | It will return to Database window and table appears in it with the name "Bird". |