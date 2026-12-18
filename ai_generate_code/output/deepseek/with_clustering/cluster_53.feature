# Cluster: 53
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Database table design in AOO

  Background:
    Given AOO is launched
    When I click "Database"
    Then the "Database Wizard" window pops up
    And I check the option "open an existing database file"
    And I select the recently used db file "Test" from the list box
    And I click "Finish"
    Then the existing database file "Test.odb" window opens up
    And I click "Tables"
    And in the Tasks panel I click on "Create Table in Design View"
    Then the Table Design window opens up with Field Name, Field Type, Description and in the bottom pane Field Properties

  Scenario Outline: Create a table in design view with field properties and save it
    Given I type "<fieldName>" as Field Name and select default Field Type as "<fieldType>" and type in a description for the field or leave description blank
    Then under Field Properties it shows Entry Required---no, Length---50, Default Value---Blank or set as desired
    When I click in the next row and enter "<nextFieldName>" as next Field Name and change Field Type as "<nextFieldType>" and type in a description for the field or leave description blank
    Then under Field Properties it shows Entry Required---No, Length---50, Decimal Places---1 or set as desired
    When I click in the next row and enter "<thirdFieldName>" as next Field Name and change Field Type as "<thirdFieldType>" and type in a description for the field or leave blank
    Then under Field Properties it shows Entry Required----No, Length----50, Default value----Blank or set as required
    When I click the Close button
    Then a dialogue box opens up asking Do you want to save the changes?
    When I click the "Yes" button to save table design
    Then the "Save As" dialogue box opens up
    When I type Table Name as "Bird" (Do not use spaces in the name) and click "OK"
    Then the "No primary key" dialogue box opens up
    When I click "Yes" on the "No primary key" dialogue box to create primary key
    Then it returns to the Database window and the table appears in it with the name "Bird"

    Examples:
      | fieldName  | fieldType        | nextFieldName | nextFieldType    | thirdFieldName | thirdFieldType    |
      | BirdName   | Text  [VARCHAR]  | BirdLength    | Number [Numeric] | Dominant Color | Text[Varchar]     |