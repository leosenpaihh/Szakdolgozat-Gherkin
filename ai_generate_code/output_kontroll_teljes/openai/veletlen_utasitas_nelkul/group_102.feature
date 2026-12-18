# Csoport: 102
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-395_Data_-_Validity_Time_00041.html
# Teszt: AOOTest-300_Chart_Refresh_SC.html
# Teszt: AOOTest-2043_User_Variable_Input_Field-Enter_Leaving_Input_Fields.html

Feature: Data Validity and User Input Interaction

  Background:
    Given the application is launched

  Scenario: Setting validity rules for a spreadsheet
    When the user creates a new spreadsheet document
    And the user selects the cells for which they want to define a new validity rule
    And the user clicks 'Data - Validity'
    Then the 'Validity' dialog appears
    When the user clicks the 'Criteria' tab page
    And the user clicks the 'Allow' field and selects 'Time'
    And the user clicks 'Data' combo box and selects 'greater than or equal to'
    And the user inputs '8:00' in the 'Value' input field
    And the user clicks 'Input Help' tab page
    And the user enters the title 'Time'
    And the user enters the text of the tip 'greater than or equal to 8:00'
    And the user clicks 'Show input help when cell is selected'
    And the user clicks 'Error Alert' tab page
    And the user clicks 'Action' combo box and selects 'Warning'
    And the user enters the title and the error message
    And the user clicks 'Show error message when invalid values are entered'
    And the user clicks 'OK' button
    And the user clicks another cell
    And the user clicks the cell that defines the validity rule
    Then the title and the text of help are displayed in a yellow tip box
    When the user inputs '7:30' in the cell
    Then the 'Warning' message box appears
    When the user clicks the button 'OK'
    Then the input is accepted
    When the user inputs '6:00' in the cell
    Then the 'Warning' message box appears
    When the user clicks the button 'Cancel'
    Then the input is rejected
    When the user inputs '8:00' in the cell
    Then the input is accepted

  Scenario: Refreshing a chart with data modifications
    When the user creates a SC document
    And the user inputs some data in several columns and rows
    And the user selects sample data and creates a chart
    When the user modifies the data source
    Then the chart is refreshed correctly
    When the user modifies the data range
    Then the chart is refreshed correctly
    When the user double clicks the chart to enter edit mode
    When the user selects the chart type from context
    When the user changes the chart type among the same type but different chart
    Then the chart can change correctly
    When the user presses undo
    Then the undo is performed correctly
    When the user presses redo
    Then the redo is performed correctly
    When the user repeats the steps 5-8 but selects a different chart category
    Then the result is correct
  
  Scenario: Input field interaction
    When the user starts AOO Writer
    Then the startup is successful
    When the user creates a new field via "Create->Field->Others..."
    Then the reference is inserted in Frame successfully
    When the user enters the text in the text area
    Then cursor traveling is possible at the beginning of the Input Field
    When the user places the cursor right behind an Input Field and inserts text
    Then similar cursor traveling is possible at the end of the Input Field
    When the cursor is inside the Input Field
    Then entering and leaving an Input Field is indicated by drawing a bounding rectangle around it
