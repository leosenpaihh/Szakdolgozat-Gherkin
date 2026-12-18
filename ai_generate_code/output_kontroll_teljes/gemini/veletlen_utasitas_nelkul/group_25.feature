# Csoport: 25
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-652_Writer_Chart_Wall_PositionAndSize_AutoFit.html
# Teszt: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html

Feature: Writer Chart Wall Position and Size AutoFit

Scenario: Verify Chart Wall Position and Size adjustments
Given a new Text Document
And a chart of any type is created
When the Wall inside the chart is selected
And the user right clicks on the Wall
Then the item Position and Size appears in the context menu
When the user chooses the item Position and Size
Then the Position and Size dialog is displayed
When the user selects the bottom-left point in Base Point within Position
And the user sets Position Y to 0 and leaves the focus
Then the Position Y value is 0.62
When the user sets Position X to 0 and leaves the focus
Then the Position X value is 0.81
When the user selects the middle-center point in Base Point within Position
Then the Position Y value is 0.31
When the user sets Position Y to 100 and leaves the focus
Then the Position Y value is 3.23
When the user sets Position X to 100 and leaves the focus
Then the Position X value is 5.90
When the user selects the bottom-left point in Base Point within Size
And the user sets Width to 0 and leaves the focus
Then the Width value is 0.01
When the user sets Height to 0 and leaves the focus
Then the Width value is 0.02
When the user un-checks the Keep ratio check box
And the user sets Width to 100 and leaves the focus
Then the Width value is 5.71
When the user sets Height to 100 and leaves the focus
Then the Height value is 5.19
And the user presses the Cancel button
Then the dialog closes correctly

Feature: Create Column Chart from Table Data in Writer

Scenario: Create a column chart using existing table data
Given Apache OpenOffice is launched and a text document is created
And a table is created in the document
When the user selects the table
And the user clicks menu Insert then Object then Chart
Then the Chart Wizard dialog appears
When the user modifies the data in the table
Then the chart refreshes correctly
