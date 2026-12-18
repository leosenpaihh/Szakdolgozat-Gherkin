# Csoport: 34
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
# Teszt: AOOTest-667_TOC_-_Type_-_Illustration_Index.html
# Teszt: AOOTest-671_TOC_-_Type_-_User-Defined.html
# Teszt: AOOTest-670_TOC_-_Type_-_Table_of_Objects.html

Feature: Index and Tables Creation

  Background:
    Given a new document is created

  Scenario: Create Index of Tables
    When I insert a table and change its name to tb1 and add caption c_tb1
    And I insert other tables with names tb2 and captions c_tb2
    And I select menu Insert-)Indexes and Tables-)Indexes and Tables... in Index/Table tab
    And I input a title and select Index of Tables from Type combo box
    And I select References from Display
    Then an Index of Tables is inserted
    And I repeat the above steps to insert additional Index of Tables

  Scenario: Create Illustration Index
    When I insert a graphic and change its name to pic1 and add caption c_pic1
    And I insert other graphics with names pic2 and captions c_pic2
    And I select menu Insert-)Indexes and Tables-)Indexes and Tables... in Index/Table tab
    And I input a title and select Illustration Index from Type combo box
    And I select References from Display
    Then an Illustration Index table is inserted
    And I repeat the above steps to insert additional Illustration Index tables

  Scenario: Create User-Defined Table
    When I insert paragraphs, graphics, tables, objects, and shapes
    And I select menu Create-)Reference-)Indexes and Tables... in Index/Table tab
    And I input a title and select User-Defined from Type combo box
    And I check on some options from Create from section
    Then a User-Defined table is inserted
    And I repeat the above steps to insert additional User-Defined Tables

  Scenario: Create Table of Objects
    When I insert an object and change its name to ob1 and add caption c_ob1
    And I insert other objects with names ob2 and captions c_ob2
    And I select menu Insert-)Indexes and Tables-)Indexes and Tables... in Index/Table tab
    And I input a title and select Table of Objects from Type combo box
    And I check on some object types
    Then a Table of Objects is inserted
    And I repeat the above steps to insert additional Index of Tables
