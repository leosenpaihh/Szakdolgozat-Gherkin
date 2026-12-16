# Cluster: 8
# Referencia: szabalyalapu
# Tesztesetek száma: 12

Feature: Cluster 8

# Source: AOOTest-743_Adjust_chart_Chart_type_Line_Smooth_lines.html
    Scenario: AOOTest-743 Adjust chart Chart type Line Smooth lines
        Given Click Layout-)Chart Type.
        When Check 'Line' in left panel.
        When Select one type in type list:
        When Check the option 'Smooth lines' then click button Properties.
        When Check 'Cubic spline' or 'B-Spline' and adjust Resolution and Data points order then click OK.
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-742_Adjust_chart_Chart_type_Column_Normal.html
    Scenario: AOOTest-742 Adjust chart Chart type Column Normal
        Given Click Layout-)Chart Type.
        When Check Column in left panel.
        When Select one type in type list:
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-739_Adjust_chart_Chart_type_Bar_Normal.html
    Scenario: AOOTest-739 Adjust chart Chart type Bar Normal
        Given Click Layout-)Chart Type.
        When Check 'Bar' in left panel.
        When Select one type in type list:
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-741_Adjust_chart_Chart_type_Column_3D.html
    Scenario: AOOTest-741 Adjust chart Chart type Column 3D
        Given Click Layout-)Chart Type.
        When Check Column in left panel.
        When Select one type in type list:
        When Change the 3D Look to Simple or Realistic.
        When Change the 3D Look Shape:
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-748_Adjust_chart_Chart_type_XYScatter.html
    Scenario: AOOTest-748 Adjust chart Chart type XYScatter
        Given Click Layout-)Chart Type.
        When Check 'XY(Scatter)' in left panel.
        When Select one type in type list:
        When Check the option 'Smooth lines' then click button Properties.
        When Check 'Cubic spline' or 'B-Spline' and adjust Resolution and Data points order then click OK.
        When Check or Uncheck the option 'Sort by X values'.
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-746_Adjust_chart_Chart_type_Pie.html
    Scenario: AOOTest-746 Adjust chart Chart type Pie
        Given Click Layout-)Chart Type.
        When Check 'Pie' in left panel.
        When Select one type in type list:
        When Check the option '3D Look'.
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-745_Adjust_chart_Chart_type_Net.html
    Scenario: AOOTest-745 Adjust chart Chart type Net
        Given Click Layout-)Chart Type.
        When Check 'Net' in left panel.
        When Select one type in type list:
        When Check the option 'Stack series' then choose 'On top' or 'Percent'.
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-738_Adjust_chart_Chart_type_Bar_3D_Look.html
    Scenario: AOOTest-738 Adjust chart Chart type Bar 3D Look
        Given Click Layout-)Chart Type.
        When Check 'Bar' in left panel.
        When Select one type in type list:
        When Change the 3D Look to Simple or Realistic.
        When Change the 3D Look Shape:
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-737_Adjust_chart_Chart_type_Area.html
    Scenario: AOOTest-737 Adjust chart Chart type Area
        Given Click Layout-)Chart Type.
        When Check 'Area' in left panel.
        When Select one type in type list in right panel:
        When Check the option '3D Look'.
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-740_Adjust_chart_Chart_type_Column_and_Line.html
    Scenario: AOOTest-740 Adjust chart Chart type Column and Line
        Given Click Layout-)Chart Type.
        When Check Column and Line in left panel.
        When Select one type in type list:
        When Change the Number of lines.
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-747_Adjust_chart_Chart_type_Stock.html
    Scenario: AOOTest-747 Adjust chart Chart type Stock
        Given Click Layout-)Chart Type.
        When Check 'Stock' in left panel.
        When Select one type in type list:
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.

# Source: AOOTest-744_Adjust_chart_Chart_type_Line_Stack_series.html
    Scenario: AOOTest-744 Adjust chart Chart type Line Stack series
        Given Click Layout-)Chart Type.
        When Check 'Line' in left panel.
        When Select one type in type list:
        When Check the option 'Stack series' then choose 'On top' or 'Percent'.
        When Click OK.
        When Save and close document then re-open.
        Then The chart setting is not lost.
