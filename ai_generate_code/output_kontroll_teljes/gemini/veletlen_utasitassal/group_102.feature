# Csoport: 102
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-395_Data_-_Validity_Time_00041.html
# Teszt: AOOTest-300_Chart_Refresh_SC.html
# Teszt: AOOTest-2043_User_Variable_Input_Field-Enter_Leaving_Input_Fields.html

Feature: Spreadsheet Data Validity and Chart Functionality

  Background:
    Given the application is launched

  Scenario: Define validity rule for time input in spreadsheet
    Given a new spreadsheet document is created
    When the user selects a range of cells
    And navigates to Data - Validity
    And sets the criteria to allow Time greater than or equal to "8:00"
    And enables Input Help with title "Time" and text "greater than or equal to 8:00"
    And sets Error Alert action to "Warning" with a custom message
    And clicks OK
    Then the input help is displayed when selecting the cell
    When the user inputs "7:30"
    And clicks OK on the warning dialog
    Then the input is accepted
    When the user inputs "6:00"
    And clicks Cancel on the warning dialog
    Then the input is rejected
    When the user inputs "8:00"
    Then the input is accepted

  Scenario Outline: Refresh chart after modifying data or type
    Given a new spreadsheet document is created
    And the user inputs data and creates a chart
    When the user modifies the "<modification_type>"
    Then the chart is refreshed correctly
    When the user enters chart edit mode
    And changes the chart to "<chart_type>"
    Then the chart changes correctly
    When the user performs undo
    Then the operation is undone correctly
    When the user performs redo
    Then the operation is redone correctly

    Examples:
      | modification_type | chart_type |
      | data source       | same type  |
      | data range        | new type   |

  Scenario: Verify cursor behavior for user input fields in Writer
    Given the application is running
    And a new document is created
    When the user inserts a new input field via Insert Fields Others
    And enters text into the field
    Then cursor traveling is enabled at the beginning and end of the field
    When the cursor is inside the input field
    Then a bounding rectangle is drawn around the input field
