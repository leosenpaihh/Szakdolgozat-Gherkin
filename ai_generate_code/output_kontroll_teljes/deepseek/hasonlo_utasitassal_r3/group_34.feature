# Csoport: 34
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
# Teszt: AOOTest-667_TOC_-_Type_-_Illustration_Index.html
# Teszt: AOOTest-671_TOC_-_Type_-_User-Defined.html
# Teszt: AOOTest-670_TOC_-_Type_-_Table_of_Objects.html

Feature: Creating Different Types of Indexes and Tables

  Scenario: Create an Index of Tables
    Given a new spreadsheet document
    And a table named "tb1" with caption "c_tb1" is inserted
    And additional tables with different names and captions are inserted
    When the Indexes and Tables dialog is opened from Insert > Indexes and Tables > Indexes and Tables
    And a title is entered and "Index of Tables" is selected from the Type combo box
    And "References" is selected from Display and OK is clicked
    Then an Index of Tables is inserted
    When another Index of Tables is inserted using the same steps
    Then another Index of Tables is inserted
    When another Index of Tables is inserted using the same steps
    Then another Index of Tables is inserted
    When another Index of Tables is inserted using the same steps
    Then another Index of Tables is inserted

  Scenario: Create an Illustration Index
    Given a new text document
    And a graphic named "pic1" with caption "c_pic1" is inserted
    And additional graphics with different names and captions are inserted
    When the Indexes and Tables dialog is opened from Insert > Indexes and Tables > Indexes and Tables
    And a title is entered and "Illustration Index" is selected from the Type combo box
    And "References" is selected from Display and OK is clicked
    Then an Illustration Index table is inserted
    When another Illustration Index table is inserted using the same steps
    Then another Illustration Index table is inserted
    When another Illustration Index table is inserted using the same steps
    Then another Illustration Index table is inserted
    When another Illustration Index is inserted using the same steps
    Then another Illustration Index table is inserted

  Scenario: Create a User-Defined Index
    Given a new text document
    And paragraphs, graphics, tables, objects, and shapes are inserted
    When the Indexes and Tables dialog is opened from Create > Reference > Indexes and Tables
    And a title is entered and "User-Defined" is selected from the Type combo box
    And some options from the Create from section are checked and OK is clicked
    Then a User-Defined table is inserted
    When another User-Defined table is inserted using the same steps
    Then another User-Defined table is inserted

  Scenario: Create a Table of Objects
    Given a new spreadsheet document
    And an object named "ob1" with caption "c_ob1" is inserted
    And additional objects with different names and captions are inserted
    When the Indexes and Tables dialog is opened from Insert > Indexes and Tables > Indexes and Tables
    And a title is entered and "Table of Objects" is selected from the Type combo box
    And some object types are checked and OK is clicked
    Then a Table of Objects is inserted
    When another Index of Tables is inserted using the same steps
    Then another Index of Tables is inserted
