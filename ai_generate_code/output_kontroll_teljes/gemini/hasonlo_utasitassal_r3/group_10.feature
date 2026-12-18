# Csoport: 10
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-701_Nested_Table_-_Convert_Table_to_Text.html
# Teszt: AOOTest-689_Convert_table_to_text.html
# Teszt: AOOTest-690_Convert_text_to_table.html
# Teszt: AOOTest-709_Convert_table_to_text_in_text_document.html
# Teszt: AOOTest-702_Nested_Table_-_Convert_text_to_table.html

Feature: Table and Text Conversion in Writer

Background:
Given I have created a new Text Document

Scenario Outline: Convert Table to Text
Given I have a table with data in the document
And I have nested tables if applicable
When I select menu Table to Convert Table to Text
And I choose an option for separate text and confirm
Then the table is converted to text successfully
And I can perform Undo and Redo operations successfully

Examples:
| Scenario |
| AOOTest-701_Nested_Table_-_Convert_Table_to_Text |
| AOOTest-689_Convert_table_to_text |
| AOOTest-709_Convert_table_to_text_in_text_document |

Scenario Outline: Convert Text to Table
Given I have input data separated by blank, tab, or comma
And I have selected the data
And I have nested tables if applicable
When I select menu Table to Convert Text to Table
And I choose an option for separate text according to my input and confirm
Then the text is converted to table successfully
And I can perform Undo and Redo operations successfully

Examples:
| Scenario |
| AOOTest-690_Convert_text_to_table |
| AOOTest-702_Nested_Table_-_Convert_text_to_table |
