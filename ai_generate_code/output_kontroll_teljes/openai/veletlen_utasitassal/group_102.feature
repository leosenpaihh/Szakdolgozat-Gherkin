# Csoport: 102
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-395_Data_-_Validity_Time_00041.html
# Teszt: AOOTest-300_Chart_Refresh_SC.html
# Teszt: AOOTest-2043_User_Variable_Input_Field-Enter_Leaving_Input_Fields.html

Feature: Data Validity and Input Field Management

  Background:
    Given the application is launched

  Scenario Outline: Data validity rules configuration
    When I create a new spreadsheet document
    And I select the cells for which I want to define a new validity rule
    And I click 'Data -> Validity'
    Then the 'Validity' dialog appears
    And I click the 'Criteria' tab page
    And I click the 'Allow' field and select 'Time'
    And I click 'Data' combo box and select 'greater than or equal to'
    And I input '<value>' value to 'Value' input field
    And I click 'Input Help' tab page
    And I enter the title '<title>'
    And I enter the text of the tip '<tip>'
    And I click 'Show input help when cell is selected'
    And I click 'Error Alert' tab page
    And I click 'Action' combo box and select 'Warning'
    And I enter the title and the error message
    And I click 'Show error message when invalid values are entered'
    And I click 'OK' button
    And I click another cell
    And I click the cell that defines validity rule
    Then the title and the text of help is displayed in a yellow tip box
    When I input '<input_value>' value in the cell
    Then the '<expected_message>' appears
    And I click the button '<button>'
    Then the input is '<input_status>'

  Examples:
    | value | title  | tip                       | input_value | expected_message     | button  | input_status |
    | 8:00  | Time   | greater than or equal to 8:00 | 7:30       | Warning              | OK      | accepted     |
    | 8:00  | Time   | greater than or equal to 8:00 | 6:00       | Warning              | Cancel  | rejected     |
    | 8:00  | Time   | greater than or equal to 8:00 | 8:00       | None                 | OK      | accepted     |

  Scenario Outline: Chart refresh validation
    When I create a SC document
    And I input some data in several columns and rows
    And I select sample data and create a chart
    And I modify the data source
    Then the chart refreshed correctly
    And I modify the data range
    Then the chart refreshed correctly
    And I double click chart to enter edit mode
    And I select chart type from context
    And I change chart type among the same type but different chart
    Then the chart can change correctly
    And I press undo
    Then undo correctly
    And I press redo
    Then redo correctly
    And I repeat step 5-8 but select different chart category
    Then the result is correct

  Examples:
    |           |                     |
    |           |                     |

  Scenario: User variable input field management
    When I start AOO Writer
    Then start Successfully
    And I create a new field by "Create->Field->Others..."
    Then the reference was inserted in Frame successfully
    And I enter text in the text area
    Then cursor traveling is possible at the beginning of the Input Field
    And the cursor can be placed right behind an Input Field and text can be inserted behind the Input Field
    Then similar cursor traveling is possible at the end of the Input Field
    When the cursor is inside the Input Field
    Then entering and leaving an Input Field will be indicated by drawing a bounding rectangle around the Input Field
