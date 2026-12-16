# Cluster: 53
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 53

# Source: AOOTest-1768_Object_information_and_display-AOO_Calc.html
    Scenario: AOOTest-1768 Object information and display-AOO Calc
        Given Launch AOO and Click "Database".
        When In Database Wizard, check option "open an existing database file" and select recently used db file "Test" from list box then click "Finish"
        When Click "Tables" then in the Tasks panel click on "Create Table in Design View".
        When Type "BirdName" as first Field Name and select default Field Type as "Text [VARCHAR]" and type in a description for field in the description area or leave description blank.
        When Click in the next row and enter "BirdLength" as next Field Name and change Field Type as "Number [Numeric]"and type in a description for field in the description area or leave description blank.
        When Click in the next row and enter "Dominant Color" as next Field Name and change Field Type as "Text[Varchar]" and type in a description for field in the description area or leave blank.
        When Click the Close button.
        When Click the "Yes" button to save table design.
        When Type Table Name as "Bird"(Do not use spaces in the name),then click "OK".
        When Click "Yes" on "No primary key" dialogue box to create primary key.
        Then It will returned to Database window and table appears in it with the name "Bird".

# Source: AOOTest-1765_Create_Table_in_Design_View.html
    Scenario: AOOTest-1765 Create Table in Design View
        Given Launch AOO and Click "Database".
        When In Database Wizard, check option "open an existing database file" and select recently used db file "Test" from list box then click "Finish"
        When Click "Tables" then in the Tasks panel click on "Create Table in Design View".
        When Type "BirdName" as first Field Name and select default Field Type as "Text [VARCHAR]" and type in a description for field in the description area or leave description blank.
        When Click in the next row and enter "BirdLength" as next Field Name and change Field Type as "Number [Numeric]"and type in a description for field in the description area or leave description blank.
        When Click in the next row and enter "Dominant Color" as next Field Name and change Field Type as "Text[Varchar]" and type in a description for field in the description area or leave blank.
        When Click the Close button.
        When Click the "Yes" button to save table design.
        When Type Table Name as "Bird"(Do not use spaces in the name),then click "OK".
        When Click "Yes" on "No primary key" dialogue box to create primary key.
        Then It will returned to Database window and table appears in it with the name "Bird".
