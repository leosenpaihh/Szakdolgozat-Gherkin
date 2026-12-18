# Csoport: 62
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-352_1M_Rows_Data-Subtotals.html
# Teszt: AOOTest-695_Create_Table_with_Column_Header_in_Frame.html

Feature: Data Manipulation and Table Creation

Scenario: Calculate subtotals for large data ranges
  Given I have input data from row 1048560 to 1048570 including column labels
  When I select the data range
  And I navigate to Data - Subtotals
  And I select the group by column
  And I select the columns to calculate subtotals for
  And I select the function to calculate subtotals
  And I click the OK button
  Then the subtotal result is displayed in hierarchy

Scenario: Create a table with column headers in a frame
  Given a new text document with a new frame
  When I select Table - Insert - Table
  And I check the Column Header box
  And I set columns and rows to 5
  And I check the Repeats at the top of each page box
  And I set the first rows to 2
  And I click the OK button
  Then the table is created in the frame
  When I input strings in the first two rows
  Then the string style is Bold and alignment is Center
  When I perform Undo and Redo actions
  Then the document performs Undo and Redo correctly
