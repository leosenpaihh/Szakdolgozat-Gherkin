# Cluster: 8
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 12

Feature: Cluster 8

# Source: AOOTest-743_Adjust_chart_Chart_type_Line_Smooth_lines.html
    Scenario: AOOTest-743 Adjust chart Chart type Line Smooth lines
        Given Click Layout-)Chart Type.
        Then Chart Type dialog pops up.
        When Check 'Line' in left panel.
        Then Line type is displayed in right panel.
        When Select one type in type list:
        Then The chart changes to the selected Line type.
        When Check the option 'Smooth lines' then click button Properties.
        Then Smooth Lines dialog pops up.
        When Check 'Cubic spline' or 'B-Spline' and adjust Resolution and Data points order then click OK.
        Then Smooth lines properties is saved.
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-742_Adjust_chart_Chart_type_Column_Normal.html
    Scenario: AOOTest-742 Adjust chart Chart type Column Normal
        Given Click Layout-)Chart Type.
        Then Chart Type dialog pops up.
        When Check Column in left panel.
        Then Column type is displayed in right panel.
        When Select one type in type list:
        Then The chart changes to the selected normal type.
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-739_Adjust_chart_Chart_type_Bar_Normal.html
    Scenario: AOOTest-739 Adjust chart Chart type Bar Normal
        Given Click Layout-)Chart Type.
        Then Chart Type dialog pops up.
        When Check 'Bar' in left panel.
        Then Bar type is displayed in right panel.
        When Select one type in type list:
        Then The chart changes to the selected normal type.
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-741_Adjust_chart_Chart_type_Column_3D.html
    Scenario: AOOTest-741 Adjust chart Chart type Column 3D
        Given Click Layout-)Chart Type.
        Then Chart Type dialog pops up.
        When Check Column in left panel.
        Then Column type is displayed in right panel.
        When Select one type in type list:
        Then The chart changes to the selected 3D type.
        When Change the 3D Look to Simple or Realistic.
        Then The chart changes to the setting.
        When Change the 3D Look Shape:
        Then The chart changes to the setting.
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-748_Adjust_chart_Chart_type_XYScatter.html
    Scenario: AOOTest-748 Adjust chart Chart type XYScatter
        Given Click Layout-)Chart Type.
        Then Chart Type dialog pops up.
        When Check 'XY(Scatter)' in left panel.
        Then XY(Scatter) type is displayed in right panel.
        When Select one type in type list:
        Then The chart changes to the selected XY(Scatter) type.
        When Check the option 'Smooth lines' then click button Properties.
        Then Smooth Lines dialog pops up.
        When Check 'Cubic spline' or 'B-Spline' and adjust Resolution and Data points order then click OK.
        Then Smooth lines properties is saved.
        When Check or Uncheck the option 'Sort by X values'.
        Then Chart changes to the setting.
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-746_Adjust_chart_Chart_type_Pie.html
    Scenario: AOOTest-746 Adjust chart Chart type Pie
        Given Click Layout-)Chart Type.
        Then Chart Type dialog pops up.
        When Check 'Pie' in left panel.
        Then Pie type is displayed in right panel.
        When Select one type in type list:
        Then The chart changes to the selected Pie type.
        When Check the option '3D Look'.
        Then The chart changes to the setting.
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-745_Adjust_chart_Chart_type_Net.html
    Scenario: AOOTest-745 Adjust chart Chart type Net
        Given Click Layout-)Chart Type.
        Then Chart Type dialog pops up.
        When Check 'Net' in left panel.
        Then Net type is displayed in right panel.
        When Select one type in type list:
        Then The chart changes to the selected Net type.
        When Check the option 'Stack series' then choose 'On top' or 'Percent'.
        Then The chart changes to the setting.
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-738_Adjust_chart_Chart_type_Bar_3D_Look.html
    Scenario: AOOTest-738 Adjust chart Chart type Bar 3D Look
        Given Click Layout-)Chart Type.
        Then Chart Type dialog pops up.
        When Check 'Bar' in left panel.
        Then Bar type is displayed in right panel.
        When Select one type in type list:
        Then The chart changes to the selected 3D type.
        When Change the 3D Look to Simple or Realistic.
        Then The chart changes to the setting.
        When Change the 3D Look Shape:
        Then The chart changes to the setting.
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-737_Adjust_chart_Chart_type_Area.html
    Scenario: AOOTest-737 Adjust chart Chart type Area
        Given Click Layout-)Chart Type.
        Then Chart Type dialog pops up.
        When Check 'Area' in left panel.
        Then Area type is displayed in right panel.
        When Select one type in type list in right panel:
        Then The chart changes to the selected Area type.
        When Check the option '3D Look'.
        Then The chart changes to the setting.
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-740_Adjust_chart_Chart_type_Column_and_Line.html
    Scenario: AOOTest-740 Adjust chart Chart type Column and Line
        Given Click Layout-)Chart Type.
        Then Chart Type dialog pops up.
        When Check Column and Line in left panel.
        Then Column and Line type is displayed in right panel.
        When Select one type in type list:
        Then The chart changes to the selected Column and Line type.
        When Change the Number of lines.
        Then The chart changes to the setting.
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-747_Adjust_chart_Chart_type_Stock.html
    Scenario: AOOTest-747 Adjust chart Chart type Stock
        Given Click Layout-)Chart Type.
        Then Chart Type dialog pops up.
        When Check 'Stock' in left panel.
        Then Stock type is displayed in right panel.
        When Select one type in type list:
        Then The chart changes to the selected stock type.
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-744_Adjust_chart_Chart_type_Line_Stack_series.html
    Scenario: AOOTest-744 Adjust chart Chart type Line Stack series
        Given Click Layout-)Chart Type.
        Then Chart Type dialog pops up.
        When Check 'Line' in left panel.
        Then Line type is displayed in right panel.
        When Select one type in type list:
        Then The chart changes to the selected Line type.
        When Check the option 'Stack series' then choose 'On top' or 'Percent'.
        Then The chart changes to the setting correctly.
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.
