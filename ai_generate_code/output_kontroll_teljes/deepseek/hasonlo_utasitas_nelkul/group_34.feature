# Csoport: 34
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
# Teszt: AOOTest-667_TOC_-_Type_-_Illustration_Index.html
# Teszt: AOOTest-671_TOC_-_Type_-_User-Defined.html
# Teszt: AOOTest-670_TOC_-_Type_-_Table_of_Objects.html

Feature: Index and Tables

  Scenario: AOOTest-668 TOC Type Index of Tables
    Given a new spreadsheet document
    When I insert a table, change its name to tb1, and add caption c_tb1
    And I insert other tables using different names and captions such as tb2 and c_tb2
    And I select menu Insert-Indexes and Tables-Indexes and Tables in Index/Table tab
    Then the Indexes and Tables dialog pops up
    When I input a title and select Index of Tables from Type combo box
    Then the Create from section is changed
    When I select References from Display and click OK
    Then the Index of Tables is inserted
    When I insert another Index of Tables using steps 4 and 5
    Then the Index of Tables is inserted
    When I insert another Index of Tables table using steps 4 and 5
    Then the Index of Tables is inserted
    When I insert another Index of Tables using steps 4 and 5
    Then the Index of Tables is inserted

  Scenario: AOOTest-667 TOC Type Illustration Index
    Given a new text document
    When I insert a graphic, change its name to pic1, and add caption c_pic1
    And I insert other graphics using different names and captions such as pic2 and c_pic2
    And I select menu Insert-Indexes and Tables-Indexes and Tables in Index/Table tab
    Then the Indexes and Tables dialog pops up
    When I input a title and select Illustration Index from Type combo box
    Then the Create from section is changed
    When I select References from Display and click OK
    Then the Illustration Index table is inserted
    When I insert another Illustration Index table using steps 4 and 5
    Then the Illustration Index table is inserted
    When I insert another Illustration Index table using steps 4 and 5
    Then the Illustration Index table is inserted
    When I insert another Illustration Index using steps 4 and 5
    Then the Illustration Index table is inserted

  Scenario: AOOTest-671 TOC Type User-Defined
    Given a new text document
    When I insert some paragraphs, graphics, tables, objects, and shapes
    And I select menu Create-Reference-Indexes and Tables in Index/Table tab
    Then the Indexes and Tables dialog pops up
    When I input a title and select User-Defined from Type combo box
    Then the Create from section is changed
    When I check some options from Create from section and click OK
    Then the User-Defined table is inserted
    When I insert another User-Defined Table using steps 4 and 5
    Then the User-Defined table is inserted

  Scenario: AOOTest-670 TOC Type Table of Objects
    Given a new spreadsheet document
    When I insert an object, change its name to ob1, and add caption c_ob1
    And I insert other objects using different names and captions such as ob2 and c_ob2
    And I select menu Insert-Indexes and Tables-Indexes and Tables in Index/Table tab
    Then the Indexes and Tables dialog pops up
    When I input a title and select Table of Objects from Type combo box
    Then the Create from section is changed
    When I check some object types and click OK
    Then the Table of Objects is inserted
    When I insert another Index of Tables using steps 4 and 5
    Then the Table of Objects is inserted
