# Csoport: 83
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-700_Nested_Table_-_Column_Width.html
# Teszt: AOOTest-745_Adjust_chart_Chart_type_Net.html
# Teszt: AOOTest-1774_Font.html
# Teszt: AOOTest-755_CoreFunctionFilter-Auto_Filter-user-defined_data.html
# Teszt: AOOTest-1887_Comments_font_size.html

Feature: Spreadsheet functionality tests

  Scenario: Nested table column width adjustment
    Given a spreadsheet document is open
    When the user creates a new text document
    And inserts a table
    And inserts another table in a cell
    And inputs some data in the inner table
    And selects menu Table - AutoFit - Column Width
    Then the Column width dialog pops up
    When the user modifies the width and clicks OK
    Then the width is set correctly

  Scenario: Adjust chart type to Net
    Given the application is launched
    And a spreadsheet document is created with data
    When the user selects a range from the data and clicks Insert - Chart
    And clicks Finish to create a chart on the selected range
    And double-clicks the chart to enter chart edit mode
    And clicks Layout - Chart Type
    Then the Chart Type dialog pops up
    When the user checks Net in the left panel
    Then Net type is displayed in the right panel
    When the user selects one type in the type list
    Then the chart changes to the selected Net type
    When the user checks the option Stack series and chooses On top or Percent
    Then the chart changes to the setting
    When the user clicks OK
    And saves and closes the document then re-opens it
    Then the chart setting is not lost

  Scenario: OOXML cell style font support
    Given the sample document MS2007FFCSC_CellStyle_Font.xlsx is opened in MS Excel 2007
    When the user opens it in AOO
    Then it can be opened successfully
    And the font attributes display the same between MS Excel and AOO Calc

  Scenario: Auto filter with user-defined data
    Given a spreadsheet document is created
    When the user inputs a list of numbers in a column and a label in the first cell of the data range
    And selects all of them
    And clicks the menu Data - Filter - Auto Filter
    Then a small icon button is added at the top right corner of the first cell of the list
    When the user clicks the icon button and selects a specific data in the popped list box
    Then only the row that contains that specific data is shown

  Scenario: OOXML comments font size support
    Given the sample document FFCMS2007FFCSW_Comment_fontsize0000.docx is opened in MS Word 2007
    When the user opens it in AOO
    Then it can be opened successfully
    And the font size of text in comment displays the same between MS Word and AOO Writer
