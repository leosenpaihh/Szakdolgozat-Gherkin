# Csoport: 53
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1768_Object_information_and_display-AOO_Calc.html
# Teszt: AOOTest-1765_Create_Table_in_Design_View.html

Feature: AOO Calc Accessibility Testing

  Background:
    Given AOO is launched
    And "Database" is clicked

  Scenario: Support Object information and display Accessibility for AOO Calc
    When "Database Wizard" window pops up
    And "open an existing database file" is selected
    And recently used db file "Test" is chosen and "Finish" is clicked
    Then Existing database file "Test.odb" window opens up
    When "Tables" is clicked
    And "Create Table in Design View" is selected in the Tasks panel
    Then Table Design window opens up with Field Name, Field Type, Description, and Field Properties
    When "BirdName" is typed as the first Field Name
    And default Field Type is selected as "Text [VARCHAR]"
    And a description for field is typed or left blank
    Then Under Field Properties it shows: Entry Required---no, Length---50, Default Value---Blank
    When "BirdLength" is entered as the next Field Name
    And Field Type is changed to "Number [Numeric]"
    And a description for field is typed or left blank
    Then Under Field Properties it shows: Entry Required---No, Length---50, Decimal Places---1
    When "Dominant Color" is entered as the next Field Name
    And Field Type is changed to "Text[Varchar]"
    And a description for field is typed or left blank
    Then Under Field Properties it shows: Entry Required----No, Length----50, Default value----Blank
    When the Close button is clicked
    Then A dialogue box opens up asking Do you want to save the changes?
    When the "Yes" button is clicked to save table design
    Then "Save As" dialogue box opens up
    When Table Name is typed as "Bird" and "OK" is clicked
    Then "No primary key" dialogue box opens up
    When "Yes" is clicked on "No primary key" dialogue box
    Then It returns to Database window and table appears in it with the name "Bird"

  Scenario: Create Table in Design View
    When "Database Wizard" window pops up
    And "open an existing database file" is selected
    And recently used db file "Test" is chosen and "Finish" is clicked
    Then Existing database file "Test.odb" window opens up
    When "Tables" is clicked
    And "Create Table in Design View" is selected in the Tasks panel
    Then Table Design window opens up with Field Name, Field Type, Description, and Field Properties
    When "BirdName" is typed as the first Field Name
    And default Field Type is selected as "Text [VARCHAR]"
    And a description for field is typed or left blank
    Then Under Field Properties it shows: Entry Required---no, Length---50, Default Value---Blank
    When "BirdLength" is entered as the next Field Name
    And Field Type is changed to "Number [Numeric]"
    And a description for field is typed or left blank
    Then Under Field Properties it shows: Entry Required---No, Length---50, Decimal Places---1
    When "Dominant Color" is entered as the next Field Name
    And Field Type is changed to "Text[Varchar]"
    And a description for field is typed or left blank
    Then Under Field Properties it shows: Entry Required----No, Length----50, Default value----Blank
    When the Close button is clicked
    Then A dialogue box opens up asking Do you want to save the changes?
    When the "Yes" button is clicked to save table design
    Then "Save As" dialogue box opens up
    When Table Name is typed as "Bird" and "OK" is clicked
    Then "No primary key" dialogue box opens up
    When "Yes" is clicked on "No primary key" dialogue box
    Then It returns to Database window and table appears in it with the name "Bird"
