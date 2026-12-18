# Csoport: 5
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html
# Teszt: AOOTest-651_Writer_Chart_Title_Format_DLG_Transparency.html
# Teszt: AOOTest-269_AOO4.0Drag_and_move_data_from_row_column_header_bar_-_formula_not_lost.html
# Teszt: AOOTest-734_Chart_ContextMenu_MeanValue_Line.html

Feature: Apache OpenOffice Chart and Data Functionality

  Scenario: Create a Column Chart using existing table data in Writer
    Given I have a new Writer document
    And I have created a table with data
    When I select the table
    And I navigate to Insert then Object then Chart
    Then the Chart Wizard dialog should appear
    When I modify the data in the table
    Then the chart should refresh correctly

  Scenario: Format Chart Title Transparency in Writer
    Given I have a new Text Document
    And I have created a chart in the document
    When I navigate to Insert then Titles
    And I set the Y axis title to "This case"
    And I close the Titles dialog
    And I right click on the new title and choose Format Title
    And I go to the Area tab and select a fill type
    And I switch to the Transparency tab
    And I select "Radial" in the Type list box
    And I set transparency to 75%
    And I press Reset
    Then the transparency should restore to No transparency
    When I set the following transparency options:
      | Center X | Center Y | Border | Start value | End value |
      | 15%      | 30%      | 10%    | 50%         | 0%        |
    And I press OK
    Then the Y Axis Title dialog should close
    When I navigate to Format then Format Selection
    Then the Y Axis Title dialog should appear
    When I press Cancel
    Then the Y Axis Title dialog should close

  Scenario Outline: Drag and move data with formulas in Spreadsheet
    Given I have a new Spreadsheet document
    And I have input data and created formulas in cells
    When I drag and move <selection_type> to a new position
    Then the <selection_type> should be moved to the new position correctly
    When I undo the move
    Then the move should be undone successfully
    When I redo the move
    Then the move should be redone successfully

    Examples:
      | selection_type |
      | row/column     |
      | rows/columns   |

  Scenario: Chart Context Menu Mean Value Line operations
    Given I have a new spreadsheet document with chart data
    And I have added chart elements including title and grid
    When I select a data series and open the context menu
    And I select Create Mean Value Line
    Then a Mean Value Line should be created
    When I select the mean value line and open the context menu
    And I select Format Mean Value Line
    Then the Format Mean Value Line dialog should appear
    When I make changes and click OK
    Then changes should be applied to the mean value line
    When I open the context menu for the mean value line again
    And I select Data Range
    Then the Data Range dialog should appear
    When I modify the data range
    Then the chart should update with the changes
