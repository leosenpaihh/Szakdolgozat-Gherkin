# Cluster: 34
# AI: DEEPSEEK
# Tesztesetek száma: 4

# Source: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
Feature: AOOTest-668 TOC - Type - Index of Tables

Scenario: Insert Index of Tables with multiple tables
  Given New a SW,
  And Insert a table, change its name tb1, and add caption, c_tb1
  And Do step 2 to insert other tables, using different name and caption content, say tb2, c_tb2
  When Select menu Insert-Indexes and Tables-Indexes and Tables in Index/Table tab
  Then Indexes and Tables dialog pops up
  When Input a title, select Index of Tables from Type combo box
  Then Create from section is changed
  When Select References from Display, OK
  Then Index of Tables is inserted, just like:
  When Do step 4,5 to insert another Index of Tables
  Then Index of Tables is inserted, just like:
  When Do step 4,5 to insert another Index of Tables table
  Then Index of Tables is inserted, just like:
  When Do step 4,5 to insert another Index of Tables
  Then Index of Tables is inserted, just like:
  And Manual
  And Importance:

# Source: AOOTest-667_TOC_-_Type_-_Illustration_Index.html
Feature: Illustration Index creation and insertion

Scenario: Insert Illustration Index tables
  Given a new Text Document is created
  When a graphic is inserted, its name is changed to pic1, and caption c_pic1 is added
  And step 2 is repeated to insert other graphics with different names and caption contents such as pic2 and c_pic2
  Then several graphics are inserted
  When the menu Insert - Indexes and Tables - Indexes and Tables... is selected on the Index/Table tab
  Then the Indexes and Tables dialog pops up
  When a title is input and Illustration Index is selected from the Type combo box
  Then the Create from section is changed
  When References is selected from Display and OK is clicked
  Then an Illustration Index table is inserted
  When steps 4 and 5 are repeated to insert another Illustration Index table
  Then an Illustration Index table is inserted
  When steps 4 and 5 are repeated to insert another Illustration Index table
  Then an Illustration Index table is inserted
  When steps 4 and 5 are repeated to insert another Illustration Index
  Then an Illustration Index table is inserted

# Source: AOOTest-671_TOC_-_Type_-_User-Defined.html
Feature: User-Defined Table of Contents Type

  Scenario: Insert a User-Defined Table of Contents
    Given a new text document is created
    And some paragraphs, graphics, tables, objects and shapes are inserted
    When the user selects menu Create - Reference - Indexes and Tables
    Then the Indexes and Tables dialog pops up
    When the user inputs a title and selects User-Defined from the Type combo box
    Then the Create from section is changed
    When the user checks some options from the Create from section and clicks OK
    Then a User-Defined table is inserted
    When the user repeats the steps to insert another User-Defined table
    Then the additional User-Defined table is inserted successfully

# Source: AOOTest-670_TOC_-_Type_-_Table_of_Objects.html
Feature: Table of Objects

  Scenario: Insert a Table of Objects
    Given a new spreadsheet document
    When an object is inserted and its name is changed to ob1 with caption c_ob1
    And other objects are inserted with different names and caption contents such as ob2 and c_ob2
    And the menu Insert -> Indexes and Tables -> Indexes and Tables... is selected in the Index/Table tab
    Then the Indexes and Tables dialog pops up
    When a title is input and Table of Objects is selected from the Type combo box
    Then the Create from section is changed
    When some object types are checked and OK is clicked
    Then a Table of Objects is inserted
    When steps 4 and 5 are repeated to insert another Index of Tables
    Then the second Table of Objects is inserted successfully

