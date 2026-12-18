# Cluster: 53
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-1768_Object_information_and_display-AOO_Calc.html
Feature: Object information and display Accessibility for AOO Calc

Scenario Outline: Create a table in Database Wizard with accessible object information and display
  Given Launch AOO and Click "Database"
  Then "Database Wizard" window pops up
  When In Database Wizard, check option "open an existing database file" and select recently used db file "Test" from list box then click "Finish"
  Then Existing database file "Test.odb" window opens up
  When Click "Tables" then in the Tasks panel click on "Create Table in Design View"
  Then Table Design window opens up with Field Name, Field Type, Description and in bottom pane is Field Properties
  When Type "BirdName" as first Field Name and select default Field Type as "Text [VARCHAR]" and type in a description for field in the description area or leave description blank
  Then Under Field Properties it shows: Entry Required---no, Length---50, Default Value---Blank (which are default) or set as desired
  When Click in the next row and enter "BirdLength" as next Field Name and change Field Type as "Number [Numeric]" and type in a description for field in the description area or leave description blank
  Then Under Field Properties it shows: Entry Required---No, Length---50, Decimal Places---1 or set as desired
  When Click in the next row and enter "Dominant Color" as next Field Name and change Field Type as "Text[Varchar]" and type in a description for field in the description area or leave blank
  Then Under Field Properties it shows: Entry Required----No, Lenght----50, Default value----Blank or set as required
  When Click the Close button
  Then A dialogue box opens up asking Do you want to save the changes?
  When Click the "Yes" button to save table design
  Then "Save As" dialogue box opens up
  When Type Table Name as "Bird"(Do not use spaces in the name), then click "OK"
  Then "No primary key" dialogue box open up
  When Click "Yes" on "No primary key" dialogue box to create primary key
  Then It will returned to Database window and table appears in it with the name "Bird"

# Source: AOOTest-1765_Create_Table_in_Design_View.html
Feature: Create Table in Design View

  Scenario: Create a table in Design View and save it with a primary key
    Given AOO is launched and "Database" is clicked
    Then "Database Wizard" window pops up
    When the option "open an existing database file" is checked and recently used db file "Test" is selected from the list box and "Finish" is clicked
    Then existing database file "Test.odb" window opens up
    When "Tables" is clicked and in the Tasks panel "Create Table in Design View" is clicked
    Then Table Design window opens up with Field Name, Field Type, Description and in the bottom pane is Field Properties
    When "BirdName" is typed as first Field Name and default Field Type is selected as "Text [VARCHAR]" and a description for the field is typed in the description area or left blank
    Then under Field Properties it shows Entry Required---no, Length---50, Default Value---Blank or set as desired
    When the next row is clicked and "BirdLength" is entered as next Field Name and Field Type is changed to "Number [Numeric]" and a description for the field is typed in the description area or left blank
    Then under Field Properties it shows Entry Required---No, Length---50, Decimal Places---1 or set as desired
    When the next row is clicked and "Dominant Color" is entered as next Field Name and Field Type is changed to "Text[Varchar]" and a description for the field is typed in the description area or left blank
    Then under Field Properties it shows Entry Required----No, Length----50, Default value----Blank or set as required
    When the Close button is clicked
    Then a dialogue box opens up asking Do you want to save the changes?
    When the "Yes" button is clicked to save table design
    Then "Save As" dialogue box opens up
    When Table Name is typed as "Bird" and "OK" is clicked
    Then "No primary key" dialogue box opens up
    When "Yes" is clicked on "No primary key" dialogue box to create primary key
    Then it returns to Database window and table appears in it with the name "Bird"

