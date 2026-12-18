# Csoport: 83
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-700_Nested_Table_-_Column_Width.html
# Teszt: AOOTest-745_Adjust_chart_Chart_type_Net.html
# Teszt: AOOTest-1774_Font.html
# Teszt: AOOTest-755_CoreFunctionFilter-Auto_Filter-user-defined_data.html
# Teszt: AOOTest-1887_Comments_font_size.html

Feature: Nested Table Column Width
  Scenario: Adjust column width of a nested table
    Given a new text document is created
    When a table is created and another table is inserted in a cell with data in the inner table
    And the menu Table - AutoFit - Column Width is selected
    Then the Column width dialog pops up
    When the width is modified and OK is clicked
    Then the width is set correctly

Feature: Adjust Chart Type Net
  Scenario: Modify chart type to Net
    Given the application is launched and a spreadsheet document is created with data
    When a range from the data is selected and Insert - Chart is clicked
    And the Finish button is clicked and a chart is created on the selected range
    And the chart is double-clicked to enter chart edit mode
    When Layout - Chart Type is clicked
    Then the Chart Type dialog pops up
    When Net is checked in the left panel
    Then Net type is displayed in the right panel
    When one type is selected in the type list
    Then the chart changes to the selected Net type
    When Stack series is checked and On top or Percent is chosen
    Then the chart changes to the setting
    When OK is clicked
    And the document is saved, closed, and re-opened
    Then the chart setting is not lost

Feature: OOXML MS Excel Cell Style Font Support
  Scenario: Verify font attributes in cell style between MS Excel and AOO Calc
    Given the sample document MS2007FFCSC_CellStyle_Font.xlsx is opened in MS Excel 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the font attributes display the same between MS Excel and AOO Calc

Feature: Core Function Filter Auto Filter User Defined Data
  Scenario: Filter user-defined data with Auto Filter
    Given a spreadsheet document is created
    When a list of numbers is entered in a column and a label in the first cell of the data range and all of them are selected
    And the menu Data - Filter - Auto Filter is clicked
    Then a small icon button is added at the top right corner of the first cell of the list
    When the icon button is clicked and a specific data is selected in the popped list box
    Then only the row containing that specific data is shown

Feature: OOXML MS Word Comments Font Size Support
  Scenario: Verify comment font size between MS Word and AOO Writer
    Given the sample document FFCMS2007FFCSW_Comment_fontsize0000.docx is opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the font size of text in comment displays the same between MS Word and AOO Writer
