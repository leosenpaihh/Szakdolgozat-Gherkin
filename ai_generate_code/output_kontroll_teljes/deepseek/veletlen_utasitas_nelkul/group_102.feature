# Csoport: 102
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-395_Data_-_Validity_Time_00041.html
# Teszt: AOOTest-300_Chart_Refresh_SC.html
# Teszt: AOOTest-2043_User_Variable_Input_Field-Enter_Leaving_Input_Fields.html

Feature: Data Validity Time Restriction

  Scenario: Validation allows users to guide users through data entry in spreadsheet by restricting cells to receive specific values and ranges
    Given Launch application and create a new spreadsheet document
    When Select the cells for which you want to define a new validity rule
    And Click 'Data -) Validity'
    Then The 'Validity' dialog appears
    When Click the 'Criteria' tab page
    And Click the 'Allow' field and select 'Time'
    And Click 'Data' combo box and select the item 'greater than or equal to'
    And Input '8:00' value to 'Value' input field
    And Click 'Input Help' tab page
    Then The 'Input Help' page is selected
    When Enter the title 'Time'
    And Enter the text of the tip 'greater than or equal to 8:00'
    And Click 'Show input help when cell is selected'
    And Click 'Error Alert' tab page
    And Click 'Action' combo box and select 'Warning'
    And Enter the title and the error message
    And Click 'Show error message when invalid values are entered' check box
    And Click 'OK' button
    And Click another cell
    And Click the cell that define validity rule
    Then The title and the text of help is displayed in a yellow tip box
    When Input '7:30' value in the cell
    Then The 'Warning' message box appears
    When Click the button 'OK'
    Then The input is accepted
    When Input '6:00' value in the cell
    Then The 'Warning' message box appears
    When Click the button 'Cancel'
    Then The input is rejected
    When Input '8:00' value in the cell
    Then The input is accepted

Feature: Chart Refresh

  Scenario: Chart refreshes correctly when data source and data range are modified
    Given Launch application and create a SC document
    When Input some data in several columns and rows
    And Select sample data and create a chart
    And Modify the data source
    Then Chart refreshed correctly
    When Modify the data range
    Then Chart refreshed correctly
    When Double click chart, enter edit mode
    And From context select chart type
    And Change chart type(among same type, but different chart)
    Then Chart can change correctly
    When Press undo
    Then Undo correctly
    When Press redo
    Then Redo correctly
    When Repeat step 5-8, but select different chart category
    Then result is correct

Feature: User Variable Input Field Enter Leaving Input Fields

  Scenario: Entering and leaving an Input Field is indicated to the user by drawing a bounding rectangle around the Input Field
    Given Open AOO
    When Start AOO Writer
    Then Start Successfully
    When Create a new field by "Create->Field->Others..."
    Then The reference was inserted in Frame successfully
    When Enter the text in the text area
    Then Cursor traveling is possible at the beginning of the Input Field
    When The cursor can be placed right behind an Input Field and text can be inserted behind the Input Field
    Then Similar cursor traveling is possible at the end of the Input Field
    When When the cursor is inside the Input Field
    Then Entering and Leaving an Input Field will be indicated to the user by drawing a bounding rectangle around the Input Field
