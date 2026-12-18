# Csoport: 32
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
# Teszt: AOOTest-1990_Animation-Extrance-Shape_Out_Direction_Diamond_Shape_Effect.html
# Teszt: AOOTest-338_Sort_Criteria_Sort_second_by.html
# Teszt: AOOTest-635_Chart_Refresh.html

Feature: Spreadsheet Text Cell Properties Number Format and Related Features

Scenario: Apply and modify number format codes with decimal places and significant digits
Given a new spreadsheet is created
And a decimal is entered into a cell and the cell is selected
When the Format Cells dialog is opened and the Numbers tab is active
Then Category should be General by default
And Format code field should be disabled
When the category is changed
Then the category is changed and default format in format list is selected
And related format code displays in Format code field
When a customized format code using placeholders is entered into Format code field
Then the customized format code is entered and preview in preview field updates properly
When the customized format code is not duplicated with any pre-defined one and Add is clicked
Then new format is added into format list of related category
When OK is clicked
Then new format is properly applied
When steps 2 to 7 are repeated several times
Then the same result is expected
Given a decimal is entered into a cell and the cell is selected
When a customized format is applied via dialog
Then specific format is properly applied
When steps 9 and 10 are repeated several times
Then the same result is expected
When Undo and Redo are performed several times
Then Undo and redo perform properly
And customized format codes are not removed when undo is performed
When the file is saved and closed
And the file is opened
Then the file is saved properly

Scenario Outline: Verify customized number format code results
Given a decimal is entered into a cell and the cell is selected
When the Format Cells dialog is opened and the Numbers tab is active
And the format code "<format_code>" is entered into Format code field
And OK is clicked
Then the number "<number>" is displayed as "<displayed>"
Examples:
| format_code | number | displayed |
| ####.#;-000.0 | 3456.78 | 3456.8 |
| ####.#;-000.0 | 20.02 | 20 |
| ####.#;-000.0 | -1 | -001.0 |
| ####.#;-000.0 | -12345.234 | -12345.2 |
| #.000 | 9.9 | 9.900 |
| #.000 | 10.2345 | 10.235 |
| #.0# | 3 | 3.0 |
| #.0# | 1234.567 | 1234.57 |
| # ???/??? | 5.75 | 5 3/4 |
| # ???/??? | 6.3 | 6 3/10 |
| #.##;(0.##);0.0 | 0.5 | .5 |
| #.##;(0.##);0.0 | 10.2 | 10.2 |
| #.##;(0.##);0.0 | -.5 | (0.5) |
| #.##;(0.##);0.0 | -3 | (3.) |
| #.##;(0.##);0.0 | 0 | 0.0 |

Scenario: Verify OOXML PowerPoint shape out direction diamond entrance animation
Given the sample document FFCMS2007FFCSD_Animation_Diamond0020.pptx from MS PowerPoint 2007 is opened in MS PowerPoint 2007 and played
When the sample document is opened in AOO
Then it can be opened successfully
When it is played by main menu or by pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

Scenario: Sort data by second criterion
Given the application is launched and a spreadsheet document is created
And some data is entered and Data > Sort is clicked in the main menu
Then the Sort dialog pops up
When an item is selected in Sort by list and Ascending is chosen and OK is clicked
Then data is sorted by the selected item ascending
When Undo and Redo are performed several times
Then they work correctly
When the document is saved and closed
And the document is re-opened and the data is selected and Data > Sort is clicked again
When another item is selected in Then by list and Descending is chosen and OK is clicked
Then data is sorted first by the selected item in step 3 ascending and then sorted second by the selected item in step 7 descending

Scenario: Refresh chart after modifying chart data
Given a chart is created in a text document from main menu by Insert > Object > Chart
When a chart type is selected and OK is clicked
Then the chart is created correctly
When the chart is double-clicked and chart data is selected from the context menu
Then the chart data dialog pops up
When the data is modified by inserting or deleting a row and OK is clicked
Then the chart is refreshed correctly
When undo is pressed
Then undo works correctly
When redo is pressed
Then redo works correctly
When the chart is double-clicked to enter edit mode
And chart type is selected from the context menu
And the chart type is changed among the same type but different chart
Then the chart changes correctly
When undo is pressed
Then undo works correctly
When redo is pressed
Then redo works correctly
When steps 5 to 8 are repeated but a different chart category is selected
Then the result is correct
