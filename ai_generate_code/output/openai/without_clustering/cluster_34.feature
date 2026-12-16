# Cluster: 34
# AI: OPENAI
# Tesztesetek száma: 4

# Source: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
Feature: Inserting Index of Tables in the Document

  Background: 
    Given the document is open

  Scenario: Insert Index of Tables with several entries
    When I create a new software
    And I insert a table named "tb1" and add a caption "c_tb1"
    And I repeat the step to insert other tables with names "tb2" and caption "c_tb2"
    Then several tables are inserted
    When I select menu Insert -> Indexes and Tables -> Indexes and Tables in the Index/Table tab
    Then the Indexes and Tables dialog pops up
    When I input a title and select "Index of Tables" from the Type combo box
    Then the "Create from section" is changed
    When I select "References" from Display and click "OK"
    Then the Index of Tables is inserted, just like:
    When I repeat the steps to insert another Index of Tables
    Then the Index of Tables is inserted, just like:
    When I repeat the steps to insert another Index of Tables table
    Then the Index of Tables is inserted, just like:
    When I repeat the steps to insert another Index of Tables
    Then the Index of Tables is inserted, just like:

# Source: AOOTest-667_TOC_-_Type_-_Illustration_Index.html
Feature: Illustration Index Creation

  Background:
    Given a new text document is opened

  Scenario: Insert graphics and create an illustration index
    When I insert a graphic and change its name to "pic1" and add caption "c_pic1"
    And I insert another graphic with name "pic2" and caption "c_pic2"
    And I insert several graphics using different names and captions
    Then the graphics are inserted successfully

    When I select the menu "Insert -> Indexes and Tables -> Indexes and Tables..."
    Then the Indexes and Tables dialog pops up

    When I input a title and select "Illustration Index" from the Type combo box
    Then the "Create from section" is changed

    When I select "References" from Display and click OK
    Then the illustration index table is inserted

    When I repeat steps to insert another Illustration Index table
    Then another illustration index table is inserted

    When I repeat steps to insert another Illustration Index table
    Then another illustration index table is inserted

    When I repeat steps to insert another Illustration Index
    Then another illustration index table is inserted

    And I mark the process as "Manual"
    And I note the importance of the process

# Source: AOOTest-671_TOC_-_Type_-_User-Defined.html
Feature: User-Defined Table Creation

  Background: 
    Given I have a text document open

  Scenario: Creating User-Defined Tables
    When I insert some paragraphs, graphics, tables, objects, and shapes
    And I select menu Create -> Reference -> Indexes and Tables in the Index/Table tab
    Then the Indexes and Tables dialog pops up
    When I input a title and select User-Defined from the Type combo box
    Then the Create from section is changed
    When I check some options from the Create from section
    And I click OK
    Then a User-Defined table is inserted
    When I repeat the above steps to insert another User-Defined table
    Then the document contains multiple User-Defined tables

# Source: AOOTest-670_TOC_-_Type_-_Table_of_Objects.html
Feature: Table of Objects Creation

  Background: 
    Given the user is on the document editing page

  Scenario: Insert a Table of Objects
    When the user creates a new software
    And the user inserts an object with the name "ob1" and caption "c_ob1"
    And the user inserts another object with the name "ob2" and caption "c_ob2"
    And the user selects the menu "Insert" -> "Indexes and Tables" -> "Indexes and Tables..."
    Then the Indexes and Tables dialog pops up
    When the user inputs a title and selects "Table of Objects" from the Type combo box
    Then the create from section is changed
    When the user checks some object types and clicks OK
    Then the Table of Objects is inserted as expected
    When the user performs steps 4 and 5 to insert another Index of Tables
    Then the process is complete

