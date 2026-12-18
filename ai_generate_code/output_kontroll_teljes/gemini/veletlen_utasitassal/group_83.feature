# Csoport: 83
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-700_Nested_Table_-_Column_Width.html
# Teszt: AOOTest-745_Adjust_chart_Chart_type_Net.html
# Teszt: AOOTest-1774_Font.html
# Teszt: AOOTest-755_CoreFunctionFilter-Auto_Filter-user-defined_data.html
# Teszt: AOOTest-1887_Comments_font_size.html

Feature: OpenOffice Functional Testing

Scenario: Nested Table Column Width
Given a new text document is created
When a table is created and another table is inserted into a cell
And data is input in the inner table
And the user selects Table, AutoFit, Column Width
Then the Column width dialog pops up
When the width is modified and the user clicks OK
Then the width is set correctly

Scenario: Adjust chart type Net
Given a spreadsheet document with sample data is created
When the user selects a data range and inserts a chart
And the user double-clicks the chart to enter edit mode
And the user clicks Layout, Chart Type
Then the Chart Type dialog pops up
When the user checks Net in the left panel
Then the Net type is displayed in the right panel
When the user selects a type in the type list
Then the chart changes to the selected Net type
When the user checks the option Stack series and chooses On top or Percent
Then the chart changes to the setting
When the user clicks OK
And the document is saved, closed, and re-opened
Then the chart setting is not lost

Scenario Outline: Check OOXML document compatibility
Given a sample document <file> is opened in <source_app>
When the document is opened in AOO
Then it can be opened successfully
And the display in AOO is the same as in <source_app>

Examples:
| file | source_app |
| MS2007FFCSC_CellStyle_Font.xlsx | MS Excel 2007 |
| FFCMS2007FFCSW_Comment_fontsize0000.docx | MS Word 2007 |

Scenario: Auto Filter with user-defined data
Given a spreadsheet document is created
When a list of numbers with a label is input in a column and selected
And the user clicks Data, Filter, Auto Filter
Then a small icon button is added at the top right corner of the first cell
When the user clicks the icon button and selects a specific data item
Then only the row containing that specific data is shown
