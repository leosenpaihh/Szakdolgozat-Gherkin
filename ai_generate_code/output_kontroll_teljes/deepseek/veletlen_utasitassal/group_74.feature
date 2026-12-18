# Csoport: 74
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html
# Teszt: AOOTest-729_Chart_ContextMenu_DataSeries_2.html

Feature: TOC outline level formatting and chart data series context menu

Scenario Outline: Verify outline-level formatting entries in TOC match MS Word 2003
Given AOO is started and sample file "<sampleFile>" is opened
When the TOC on the first page is checked
Then the TOC in AOO is the same as in MS Word 2003
When the file is saved as "<format>"
And the saved file is closed and reopened in AOO
Then the TOC remains the same as in MS Word 2003
Examples:
| sampleFile | format |
| AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html | DOC |
| AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html | ODT |

Scenario: Verify chart data series context menu options
Given a new spreadsheet document is created with data and a chart
And chart title, grid, and data series are added with all chart elements enabled
When a data series is selected
And the context menu is opened by right click
Then the context menu is displayed
When Create Trend Line is selected
Then the trend line dialog is displayed
When changes are made and confirmed
Then a trend line is created for the data series
When the data series is selected and right clicked again
Then Format Trend Line and Delete Trend Line options are shown in the context menu
When Create Trend Line Equation is selected
Then a trend line equation is created
When Create Mean Value Line is selected
Then a mean value line is added
When Format Mean Value Line is selected
Then the format mean value line dialog is displayed
When changes are made and confirmed
Then the mean value line settings are applied
When Create Y Error Bars is selected
Then the Y error bars dialog is displayed
When changes are made and confirmed
Then the Y error bars settings are applied correctly
When Format Y Error Bars is selected
Then the error bars dialog is displayed
When changes are made and confirmed
Then the error bars changes are applied correctly
When Delete Trend Line, Delete Trend Line Equation, Delete Mean Value Line, and Delete Y Error Bars are selected from the context menu respectively
Then each selected element is deleted successfully
