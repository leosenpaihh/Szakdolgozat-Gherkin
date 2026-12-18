# Csoport: 34
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
# Teszt: AOOTest-667_TOC_-_Type_-_Illustration_Index.html
# Teszt: AOOTest-671_TOC_-_Type_-_User-Defined.html
# Teszt: AOOTest-670_TOC_-_Type_-_Table_of_Objects.html

Feature: Index and Tables Creation

  Background:
    Given I have a document open

  Scenario: Create an Index of Tables
    When I insert a table and change its name to "tb1" with caption "c_tb1"
    And I insert additional tables with names "tb2" and captions "c_tb2"
    And I select the menu Insert-)Indexes and Tables-)Indexes and Tables...
    Then the Indexes and Tables dialog should pop up
    When I input a title and select "Index of Tables" from the Type combo box
    Then the create from section should change
    When I select "References" from Display and click OK
    Then the Index of Tables should be inserted

  Scenario: Create an Illustration Index
    When I insert a graphic and change its name to "pic1" with caption "c_pic1"
    And I insert additional graphics with names "pic2" and captions "c_pic2"
    And I select the menu Insert-)Indexes and Tables-)Indexes and Tables...
    Then the Indexes and Tables dialog should pop up
    When I input a title and select "Illustration Index" from Type combo box
    Then the create from section should change
    When I select "References" from Display and click OK
    Then the Illustration Index table should be inserted

  Scenario: Create a User-Defined Table
    When I insert paragraphs, graphics, tables, objects, and shapes
    And I select the menu Create-)Reference-)Indexes and Tables...
    Then the Indexes and Tables dialog should pop up
    When I input a title and select "User-Defined" from the Type combo box
    Then the create from section should change
    When I check some options from the create from section and click OK
    Then the User-Defined table should be inserted

  Scenario: Create a Table of Objects
    When I insert an object and change its name to "ob1" with caption "c_ob1"
    And I insert additional objects with names "ob2" and captions "c_ob2"
    And I select the menu Insert-)Indexes and Tables-)Indexes and Tables...
    Then the Indexes and Tables dialog should pop up
    When I input a title and select "Table of Objects" from Type combo box
    Then the create from section should change
    When I check some object types and click OK
    Then the Table of Objects should be inserted
