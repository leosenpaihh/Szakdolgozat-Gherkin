# Cluster: 34
# AI: GEMINI
# Tesztesetek száma: 4

# Source: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
Feature: Index of Tables creation

Scenario: Verify multiple Indexes of Tables can be inserted in a document
Given a new document is opened
And a table "tb1" with caption "c_tb1" is inserted
And multiple tables with different names and captions are inserted
When the user selects Insert, Indexes and Tables, Indexes and Tables...
And the user inputs a title
And the user selects Index of Tables from the Type combo box
And the user selects References from the Display dropdown
And the user clicks OK
Then an Index of Tables is inserted
And the user repeats the process to insert additional Indexes of Tables
And each Index of Tables is successfully inserted into the document

# Source: AOOTest-667_TOC_-_Type_-_Illustration_Index.html
Feature: Illustration Index Creation

Scenario: Insert multiple Illustration Index tables into a text document
Given a new text document is created
And a graphic with name "pic1" and caption "c_pic1" is inserted
And multiple graphics with unique names and captions are inserted
When I select "Insert" then "Indexes and Tables" then "Indexes and Tables..."
And I input a title in the "Index/Table" tab
And I select "Illustration Index" from the "Type" combo box
And I select "References" from the "Display" dropdown
And I click "OK"
Then an Illustration Index table is inserted
And I repeat the steps to insert three additional Illustration Index tables
Then all Illustration Index tables are successfully inserted into the document

# Source: AOOTest-671_TOC_-_Type_-_User-Defined.html
Feature: Insert User-Defined Index or Table

Scenario: Insert multiple User-Defined Tables into a document
Given a new text document
And the document contains paragraphs, graphics, tables, objects, and shapes
When I select Create from the Reference menu and choose Indexes and Tables
And I input a title in the Indexes and Tables dialog
And I select User-Defined from the Type combo box
And I select options from the Create from section
And I click OK
Then a User-Defined table is inserted into the document
When I repeat the process to insert another User-Defined Table
Then the additional User-Defined table is inserted into the document

# Source: AOOTest-670_TOC_-_Type_-_Table_of_Objects.html
Feature: Table of Objects creation

  Scenario: Create a Table of Objects
    Given a new SW document
    When I insert an object named "ob1" with caption "c_ob1"
    And I insert other objects with unique names and captions
    And I select menu "Insert" -> "Indexes and Tables" -> "Indexes and Tables..."
    And I input a title and select "Table of Objects" from the "Type" combo box
    And I check on some object types and click "OK"
    Then a Table of Objects is inserted into the document
    And I can insert another Index of Tables by repeating the index creation steps

