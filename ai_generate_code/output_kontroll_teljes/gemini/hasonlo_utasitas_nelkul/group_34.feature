# Csoport: 34
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
# Teszt: AOOTest-667_TOC_-_Type_-_Illustration_Index.html
# Teszt: AOOTest-671_TOC_-_Type_-_User-Defined.html
# Teszt: AOOTest-670_TOC_-_Type_-_Table_of_Objects.html

Feature: Index and Table creation in documents

Scenario: AOOTest-668 Create Index of Tables
Given a new text document
When I insert a table named "tb1" with caption "c_tb1"
And I insert several more tables with unique names and captions
And I open the Indexes and Tables dialog via Insert menu
And I select "Index of Tables" from the Type combo box
And I select "References" from Display and click OK
Then an Index of Tables is inserted
And I repeat the index insertion steps three more times

Scenario: AOOTest-667 Create Illustration Index
Given a new text document
When I insert a graphic named "pic1" with caption "c_pic1"
And I insert several more graphics with unique names and captions
And I open the Indexes and Tables dialog via Insert menu
And I select "Illustration Index" from the Type combo box
And I select "References" from Display and click OK
Then an Illustration Index table is inserted
And I repeat the index insertion steps three more times

Scenario: AOOTest-671 Create User-Defined Index
Given a new text document
When I insert paragraphs, graphics, tables, objects, and shapes
And I open the Indexes and Tables dialog via Insert menu
And I select "User-Defined" from the Type combo box
And I select options from Create from section and click OK
Then a User-Defined table is inserted
And I repeat the index insertion steps to insert another User-Defined table

Scenario: AOOTest-670 Create Table of Objects
Given a new text document
When I insert an object named "ob1" with caption "c_ob1"
And I insert several more objects with unique names and captions
And I open the Indexes and Tables dialog via Insert menu
And I select "Table of Objects" from the Type combo box
And I select object types and click OK
Then a Table of Objects is inserted
And I repeat the index insertion steps to insert another index
