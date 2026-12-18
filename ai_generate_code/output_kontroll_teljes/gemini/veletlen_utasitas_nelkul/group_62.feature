# Csoport: 62
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-352_1M_Rows_Data-Subtotals.html
# Teszt: AOOTest-695_Create_Table_with_Column_Header_in_Frame.html

Feature: Data Subtotals and Table Creation in Frames

Scenario: Subtotals for large data range
Given I have a spreadsheet with data from row 1048560 to 1048570 including column labels
And I select the area containing the data
When I click Data Subtotals
Then the Subtotals dialog appears
And I select the column in the Group By box
And I select the columns in the Calculate subtotals for box
And I select the function in the Use function box
And I click the OK button
Then the subtotal result is displayed in hierarchy according to the group options

Scenario: Create Table with Column Header in Frame
Given I have a new text document
And I insert a new frame
When I select Table Insert Table
Then the Create Table dialog pops up
When I check the Column Header check box
And I change Columns and Rows to 5
And I check Repeats at the top of each page
And I change The first n rows to 2
And I click the OK button
Then the Create Table dialog closes and the table is created in the frame
When I input some string in the first two rows
Then the string style is Bold and the alignment is Center
When I perform Undo and Redo operations
Then the operations are performed correctly
