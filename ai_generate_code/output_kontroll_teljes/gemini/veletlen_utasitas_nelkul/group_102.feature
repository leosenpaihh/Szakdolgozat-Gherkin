# Csoport: 102
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-395_Data_-_Validity_Time_00041.html
# Teszt: AOOTest-300_Chart_Refresh_SC.html
# Teszt: AOOTest-2043_User_Variable_Input_Field-Enter_Leaving_Input_Fields.html

Feature: Data Validity and Field Management

Scenario: AOOTest-395 Data Validity Time
Given I launch the application and create a new spreadsheet document
When I select the cells to define a new validity rule
And I click Data and Validity
And I click the Criteria tab page
And I select Time in the Allow field
And I select greater than or equal to in the Data combo box
And I input 8:00 in the Value input field
And I click the Input Help tab page
And I enter the title Time
And I enter the text greater than or equal to 8:00 in the tip
And I click Show input help when cell is selected
And I click the Error Alert tab page
And I select Warning in the Action combo box
And I enter the title and the error message
And I click Show error message when invalid values are entered
And I click the OK button
And I click another cell
And I click the cell that define validity rule
Then the title and the text of help is displayed in a yellow tip box
When I input 7:30 in the cell
Then the Warning message box appears
When I click the OK button
Then the input is accepted
When I input 6:00 in the cell
Then the Warning message box appears
When I click the Cancel button
Then the input is rejected
When I input 8:00 in the cell
Then the input is accepted

Scenario: AOOTest-300 Chart Refresh
Given I launch the application and create a SC document
And I input some data in several columns and rows
And I select sample data and create a chart
When I modify the data source
Then the chart is refreshed correctly
When I modify the data range
Then the chart is refreshed correctly
When I double click the chart to enter edit mode
And I select chart type from context
And I change the chart type
Then the chart is changed correctly
When I press undo
Then the undo is performed correctly
When I press redo
Then the redo is performed correctly
When I select a different chart category
Then the result is correct

Scenario: AOOTest-2043 User Variable Input Field
Given I open AOO
And I start AOO Writer
When I create a new field by selecting Create, Field, Others
Then the reference is inserted in the Frame successfully
When I enter the text in the text area
Then cursor traveling is possible at the beginning of the Input Field
And cursor traveling is possible at the end of the Input Field
When the cursor is inside the Input Field
Then entering and leaving an Input Field is indicated by a bounding rectangle around the Input Field
