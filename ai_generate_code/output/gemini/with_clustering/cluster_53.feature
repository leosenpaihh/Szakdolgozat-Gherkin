# Cluster: 53
# AI: GEMINI
# Tesztesetek száma: 2

Feature: AOO Database Table Creation and Accessibility

Background:
Given AOO is launched
When I click "Database"
And I select "open an existing database file"
And I select "Test" from the list box
And I click "Finish"
Then "Test.odb" window opens

Scenario Outline: Create table in design view and verify accessibility
Given I click "Tables"
When I click "Create Table in Design View" in the Tasks panel
Then Table Design window opens
And I enter <field_name> as Field Name
And I select <field_type> as Field Type
And I set field properties as <field_properties>
When I click the Close button
And I click "Yes" to save
And I enter <table_name> as Table Name
And I click "OK"
And I click "Yes" to create primary key
Then the table <table_name> appears in the Database window

Examples:
| field_name     | field_type      | field_properties | table_name |
| "BirdName"     | "Text [VARCHAR]" | "Entry Required-no, Length-50, Default Value-Blank" | "Bird" |
| "BirdLength"   | "Number [Numeric]" | "Entry Required-No, Length-50, Decimal Places-1" | "Bird" |
| "Dominant Color" | "Text [Varchar]" | "Entry Required-No, Length-50, Default value-Blank" | "Bird" |