# Cluster: 8
# AI: OPENAI
# Tesztesetek száma: 12

# Source: AOOTest-743_Adjust_chart_Chart_type_Line_Smooth_lines.html
Feature: Chart Type Adjustment

  Background:
    Given the application is launched
    And a new document is created
    And the following data is input:
      | Item       | Units | Counts | Total    |
      | Binders    | 3.00  | 38     | 114.00   |
      | Desk       | 5.00  | 47     | 235.00   |
      | PEN        | 8.00  | 34     | 272.00   |
      | Pen Sets   | 12.00 | 15     | 180.00   |
      | Pencils    | 1.00  | 55     | 55.00    |

  Scenario: Change chart type to smooth lines
    When a range from the data is selected
    And "Insert" is clicked
    And "Chart" is selected
    And "Finish" is clicked
    And the chart is displayed
    And the chart is double-clicked to enter edit mode
    Then "Layout" is clicked
    And "Chart Type" is selected
    Then the Chart Type dialog pops up
    When "Line" is checked in the left panel
    Then the line type is displayed in the right panel
    When a line type is selected from the list
    Then the chart changes to the selected line type
    When the "Smooth lines" option is checked and "Properties" is clicked
    Then the Smooth Lines dialog pops up
    When "Cubic spline" or "B-Spline" is checked
    And Resolution and Data points order are adjusted
    And "OK" is clicked
    Then the smooth lines properties are saved
    When "OK" is clicked
    And the document is saved and closed
    And the document is re-opened
    Then the chart setting is not lost

# Source: AOOTest-742_Adjust_chart_Chart_type_Column_Normal.html
Feature: Adjust Chart Type to Column Normal

  Background:
    Given I launch the application
    And I create a new document
    And I input the following data:
      | Item         | Units | Counts | Total   |
      | Binders      | 3.00  | 38     | 114.00  |
      | Desk         | 5.00  | 47     | 235.00  |
      | PEN          | 8.00  | 34     | 272.00  |
      | Pen Sets     | 12.00 | 15     | 180.00  |
      | Pencils      | 1.00  | 55     | 55.00   |

  Scenario: Change chart type to Column Normal
    When I select a range from the data
    And I click Insert - Chart
    And I click the Finish button
    Then a chart is created on the selected range
    When I double-click the chart to enter chart edit mode
    And I click Layout - Chart Type
    Then the Chart Type dialog pops up
    And I check Column in the left panel
    Then the Column type is displayed in the right panel
    When I select one type in the type list
    Then the chart changes to the selected normal type
    When I click OK
    And I save and close the document
    And I re-open the document
    Then the chart setting is not lost

# Source: AOOTest-739_Adjust_chart_Chart_type_Bar_Normal.html
Feature: Adjust Chart Type to Bar

  Background:
    Given I launch the application
    And I create a new document
    And I input the following data:
      | Item        | Units | Counts | Total     |
      | Binders     | 3.00  | 38     | 114.00    |
      | Desk        | 5.00  | 47     | 235.00    |
      | PEN         | 8.00  | 34     | 272.00    |
      | Pen Sets    | 12.00 | 15     | 180.00    |
      | Pencils     | 1.00  | 55     | 55.00     |

  Scenario: Create and modify a chart
    When I select a range from the data
    And I click Insert and then Chart
    And I click the Finish button
    Then a chart is created on the selected range
    When I double-click the chart to enter edit mode
    And I click Layout and then Chart Type
    Then the Chart Type dialog pops up
    When I check 'Bar' in the left panel
    Then Bar type is displayed in the right panel
    When I select one type in the type list
    Then the chart changes to the selected normal type
    When I click OK
    And I save and close the document
    And I re-open the document
    Then the chart setting is not lost

# Source: AOOTest-741_Adjust_chart_Chart_type_Column_3D.html
Feature: Adjust Chart Type to Column 3D

  Background:
    Given I launch the application
    And I create a new document
    And I input data with the following details:
      | Item        | Units | Counts | Total    |
      | Binders     | 3.00  | 38     | 114.00   |
      | Desk        | 5.00  | 47     | 235.00   |
      | PEN         | 8.00  | 34     | 272.00   |
      | Pen Sets    | 12.00 | 15     | 180.00   |
      | Pencils     | 1.00  | 55     | 55.00    |

  Scenario: Changing chart type to 3D Column
    When I select a range from the data
    And I click Insert -> Chart
    And I click the Finish button
    And I double-click the chart to enter chart edit mode
    Then I click Layout -> Chart Type
    And I see the Chart Type dialog
    And I check Column in the left panel
    Then the Column type is displayed in the right panel
    When I select one 3D type from the type list
    Then the chart changes to the selected 3D type
    When I change the 3D Look to Simple
    Then the chart changes to the selected setting
    When I change the 3D Look Shape
    Then the chart changes to the selected setting
    When I click OK
    And I save and close the document
    And I re-open the document
    Then the chart setting is not lost

# Source: AOOTest-748_Adjust_chart_Chart_type_XYScatter.html
Feature: Adjust chart to XY Scatter type

  Background:
    Given the application is launched
    And a sc document is created
    And the following data is input:
      | Item         | Units | Counts | Total    |
      | Binders      | 3.00  | 38     | 114.00   |
      | Desk         | 5.00  | 47     | 235.00   |
      | PEN          | 8.00  | 34     | 272.00   |
      | Pen Sets     | 12.00 | 15     | 180.00   |
      | Pencils      | 1.00  | 55     | 55.00    |

  Scenario: Change chart type to XY Scatter
    When a range from the data is selected
    And the Insert menu is clicked
    And the Chart option is selected
    And the Finish button is clicked
    Then a chart is created on the selected range
    When the chart is double-clicked
    And the Layout menu is accessed
    And the Chart Type option is selected
    Then the Chart Type dialog pops up
    When 'XY(Scatter)' is checked in the left panel
    Then XY(Scatter) type is displayed in the right panel
    When one type from the type list is selected
    Then the chart changes to the selected XY(Scatter) type
    When the 'Smooth lines' option is checked
    And the Properties button is clicked
    Then the Smooth Lines dialog pops up
    When 'Cubic spline' or 'B-Spline' is checked 
    And Resolution and Data points order are adjusted
    And OK is clicked
    Then the smooth lines properties are saved
    When the 'Sort by X values' option is checked or unchecked
    Then the chart changes to the setting
    When OK is clicked
    When the document is saved and closed
    And then re-opened
    Then the chart setting is not lost

# Source: AOOTest-746_Adjust_chart_Chart_type_Pie.html
Feature: Adjust Chart Type to Pie

  Background:
    Given Launch Applications and create a document
    And input data with the following items:
      | Item       | Units | Counts | Total   |
      | Binders    | 3.00  | 38     | 114.00  |
      | Desk       | 5.00  | 47     | 235.00  |
      | PEN        | 8.00  | 34     | 272.00  |
      | Pen Sets   | 12.00 | 15     | 180.00  |
      | Pencils    | 1.00  | 55     | 55.00   |

  Scenario: Change chart type to Pie and verify settings
    When I select a range from the data and click Insert -> Chart
    And I click the Finish button
    And I double-click the chart to enter chart edit mode
    Then I click Layout -> Chart Type
    And I see the Chart Type dialog pop up
    And I check 'Pie' in the left panel
    Then Pie type is displayed in the right panel
    And I select one type in the type list
    Then the chart changes to the selected Pie type
    And I check the option '3D Look'
    Then the chart changes to the setting
    And I click OK
    And I save and close the document
    When I re-open the document
    Then the chart setting is not lost

# Source: AOOTest-745_Adjust_chart_Chart_type_Net.html
Feature: Adjust chart type to Net

  Background:
    Given the application is launched
    And a new document is created
    And the following data is input:
      | Item       | Units | Counts | Total   |
      | Binders    | 3.00  | 38     | 114.00  |
      | Desk       | 5.00  | 47     | 235.00  |
      | PEN        | 8.00  | 34     | 272.00  |
      | Pen Sets   | 12.00 | 15     | 180.00  |
      | Pencils    | 1.00  | 55     | 55.00   |

  Scenario: Change chart type to Net
    When a range is selected from the data
    And "Insert" is clicked
    And "Chart" is selected
    And the "Finish" button is clicked
    And the chart is created on the selected range
    And the chart is double-clicked to enter edit mode
    Then "Layout" menu is clicked
    And "Chart Type" is selected
    Then the Chart Type dialog pops up
    When "Net" is checked in the left panel
    Then Net type is displayed in the right panel
    When a type is selected from the type list
    Then the chart changes to the selected Net type
    When the option "Stack series" is checked and "On top" or "Percent" is chosen
    Then the chart changes to the setting
    When "OK" is clicked
    And the document is saved and closed
    And the document is re-opened
    Then the chart setting is not lost

# Source: AOOTest-738_Adjust_chart_Chart_type_Bar_3D_Look.html
Feature: Adjust Chart Type to Bar 3D Look

  Background:
    Given the application is launched
    And a new document is created
    And the following data is input:
      | Item        | Units | Counts | Total    |
      | Binders     | 3.00  | 38     | 114.00   |
      | Desk        | 5.00  | 47     | 235.00   |
      | PEN         | 8.00  | 34     | 272.00   |
      | Pen Sets    | 12.00 | 15     | 180.00   |
      | Pencils     | 1.00  | 55     | 55.00    |

  Scenario: Adjust chart to 3D Bar type
    When a range is selected from the data
    And the "Insert" menu is clicked
    And "Chart" is selected
    And the "Finish" button is clicked
    And the chart enters edit mode
    Then the "Layout" menu is clicked
    And "Chart Type" is selected
    Then the Chart Type dialog pops up
    And "Bar" is checked in the left panel
    Then a Bar type is displayed in the right panel
    When one type is selected from the list
    Then the chart changes to the selected 3D type
    When the 3D Look is changed to "Simple" or "Realistic"
    Then the chart changes to the setting
    When the 3D Look Shape is changed
    Then the chart changes to the setting
    When "OK" is clicked
    And the document is saved and closed
    And the document is re-opened
    Then the chart setting is not lost

# Source: AOOTest-737_Adjust_chart_Chart_type_Area.html
Feature: Chart Type Adjustment

  Background: 
    Given the application is launched
    And a new document is created
    And the following data is inputted:
      | Item        | Units | Counts | Total   |
      | Binders     | 3.00  | 38     | 114.00  |
      | Desk        | 5.00  | 47     | 235.00  |
      | PEN         | 8.00  | 34     | 272.00  |
      | Pen Sets    | 12.00 | 15     | 180.00  |
      | Pencils     | 1.00  | 55     | 55.00   |

  Scenario: Change chart type to Area
    When a range of data is selected
    And "Insert" is clicked
    And "Chart" is selected
    And "Finish" button is clicked
    Then a chart is created on the selected range
    When the chart is double-clicked
    Then I should see "Layout" and "Chart Type" option
    When "Chart Type" is clicked
    Then the Chart Type dialog pops up
    When "Area" is checked in the left panel
    Then Area type is displayed in the right panel
    When one type is selected in the type list in the right panel
    Then the chart changes to the selected Area type
    When the option "3D Look" is checked
    Then the chart changes to the setting
    When "OK" is clicked
    Then the chart setting should be applied
    When the document is saved and closed
    And the document is re-opened
    Then the chart setting is not lost

# Source: AOOTest-740_Adjust_chart_Chart_type_Column_and_Line.html
Feature: Adjust chart Chart type to Column and Line

  Background:
    Given I launch the application
    And I create a new document
    And I input data 
      | Item        | Units | Counts | Total     |
      | Binders     | 3.00  | 38     | 114.00    |
      | Desk        | 5.00  | 47     | 235.00    |
      | PEN         | 8.00  | 34     | 272.00    |
      | Pen Sets    | 12.00 | 15     | 180.00    |
      | Pencils     | 1.00  | 55     | 55.00     |

  Scenario: Change chart type to Column and Line
    When I select a range from the data
    And I click Insert -> Chart
    And I click the Finish button
    And I double-click the chart to enter chart edit mode
    Then I click Layout -> Chart Type
    Then the Chart Type dialog pops up
    And I check Column and Line in the left panel
    Then Column and Line type is displayed in the right panel
    When I select one type in the type list
    Then the chart changes to the selected Column and Line type
    When I change the number of lines
    Then the chart changes to the new setting
    When I click OK
    And I save and close the document
    And I re-open the document
    Then the chart setting is not lost

# Source: AOOTest-747_Adjust_chart_Chart_type_Stock.html
Feature: Adjust chart to Stock type

  Background: 
    Given the application is launched
    And a document is created with the following data:
      | Item        | Units | Counts | Total   |
      | Binders     | 3.00  | 38     | 114.00  |
      | Desk        | 5.00  | 47     | 235.00  |
      | PEN         | 8.00  | 34     | 272.00  |
      | Pen Sets    | 12.00 | 15     | 180.00  |
      | Pencils     | 1.00  | 55     | 55.00   |

  Scenario: Creating a Stock type chart
    When a range is selected from the data
    And the "Create-Chart" button is clicked
    And the "Finish" button is clicked
    Then a chart is created on the selected range
    When the chart is double-clicked to enter edit mode
    And the “Layout-Chart Type” option is clicked
    Then the Chart Type dialog pops up
    When 'Stock' is checked in the left panel
    Then Stock type is displayed in the right panel
    When a stock type is selected from the type list
    Then the chart changes to the selected stock type
    When the "OK" button is clicked
    And the document is saved and closed
    And the document is reopened
    Then the chart setting is not lost

# Source: AOOTest-744_Adjust_chart_Chart_type_Line_Stack_series.html
Feature: Adjust Chart Type to Line Stack Series

  Background:
    Given the application is launched
    And a new document is created
    And the following data is input:
      | Item        | Units | Counts | Total    |
      | Binders     | 3.00  | 38     | 114.00   |
      | Desk        | 5.00  | 47     | 235.00   |
      | PEN         | 8.00  | 34     | 272.00   |
      | Pen Sets    | 12.00 | 15     | 180.00   |
      | Pencils     | 1.00  | 55     | 55.00    |

  Scenario: Create and adjust a chart
    When a range is selected from the data
    And the Insert menu is clicked
    And the Finish button is clicked
    Then a chart is created on the selected range
    When the chart is double-clicked to enter edit mode
    Then the Layout menu is clicked on
    And the Chart Type dialog pops up
    And 'Line' is checked in the left panel
    Then the line type is displayed in the right panel
    When one type from the type list is selected
    Then the chart changes to the selected Line type
    When the option 'Stack series' is checked and 'On top' or 'Percent' is chosen
    Then the chart changes to the setting correctly
    When OK is clicked
    And the document is saved and closed
    And the document is re-opened
    Then the chart setting is not lost

