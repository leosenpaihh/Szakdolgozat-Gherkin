# Cluster: 53
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 53

# Source: AOOTest-1768_Object_information_and_display-AOO_Calc.html
    Scenario: AOOTest-1768 Object information and display-AOO Calc
        Given Launch AOO and Click "Database".
        Then "Database Wizard" window pops up.
        When In Database Wizard, check option "open an existing database file" and select recently used db file "Test" from list box then click "Finish"
        Then Existing database file "Test.odb" window opens up.
        When Click "Tables" then in the Tasks panel click on "Create Table in Design View".
        Then Table Design window opens up with Field Name ,Field Type ,Description and in bottom pane is Field Properties.
        When Type "BirdName" as first Field Name and select default Field Type as "Text [VARCHAR]" and type in a description for field in the description area or leave description blank.
        Then Under Field Properties it shows : Entry Required---no, Length---50, Default Value---Blank (which are default) or set as desired.
        When Click in the next row and enter "BirdLength" as next Field Name and change Field Type as "Number [Numeric]"and type in a description for field in the description area or leave description blank.
        Then Under Field Properties it shows: Entry Required---No, Length---50, Decimal Places---1 or set as desired.
        When Click in the next row and enter "Dominant Color" as next Field Name and change Field Type as "Text[Varchar]" and type in a description for field in the description area or leave blank.
        Then Under Field Properties it shows: Entry Required----No, Lenght----50,Default value----Blank or set as required.
        When Click the Close button.
        Then A dialogue box opens up asking Do you want to save the changes?
        When Click the "Yes" button to save table design.
        Then "Save As" dialogue box opens up.
        When Type Table Name as "Bird"(Do not use spaces in the name),then click "OK".
        Then "No primary key" dialogue box open up.
        When Click "Yes" on "No primary key" dialogue box to create primary key.
        Then It will returned to Database window and table appears in it with the name "Bird".

# Source: AOOTest-1765_Create_Table_in_Design_View.html
    Scenario: AOOTest-1765 Create Table in Design View
        Given Launch AOO and Click "Database".
        Then "Database Wizard" window pops up.
        When In Database Wizard, check option "open an existing database file" and select recently used db file "Test" from list box then click "Finish"
        Then Existing database file "Test.odb" window opens up.
        When Click "Tables" then in the Tasks panel click on "Create Table in Design View".
        Then Table Design window opens up with Field Name ,Field Type ,Description and in bottom pane is Field Properties.
        When Type "BirdName" as first Field Name and select default Field Type as "Text [VARCHAR]" and type in a description for field in the description area or leave description blank.
        Then Under Field Properties it shows : Entry Required---no, Length---50, Default Value---Blank (which are default) or set as desired.
        When Click in the next row and enter "BirdLength" as next Field Name and change Field Type as "Number [Numeric]"and type in a description for field in the description area or leave description blank.
        Then Under Field Properties it shows: Entry Required---No, Length---50, Decimal Places---1 or set as desired.
        When Click in the next row and enter "Dominant Color" as next Field Name and change Field Type as "Text[Varchar]" and type in a description for field in the description area or leave blank.
        Then Under Field Properties it shows: Entry Required----No, Lenght----50,Default value----Blank or set as required.
        When Click the Close button.
        Then A dialogue box opens up asking Do you want to save the changes?
        When Click the "Yes" button to save table design.
        Then "Save As" dialogue box opens up.
        When Type Table Name as "Bird"(Do not use spaces in the name),then click "OK".
        Then "No primary key" dialogue box open up.
        When Click "Yes" on "No primary key" dialogue box to create primary key.
        Then It will returned to Database window and table appears in it with the name "Bird".
