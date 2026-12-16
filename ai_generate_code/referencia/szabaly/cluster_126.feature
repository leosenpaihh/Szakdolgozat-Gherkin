# Cluster: 126
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 126

# Source: AOOTest-643_Writer_Chart_Legend_PositionAndSize_AutoFit.html
    Scenario: AOOTest-643 Writer Chart Legend PositionAndSize AutoFit
        Given New a Text Document;
        When Create a chart with any type in the new created document;
        When Select the legend inside the new created chart;
        When Right click on the legend
        When Choose the item 'Position and Size...' item
        When Change the selected point in 'Base Point' to the bottom-left one;
        When Change value inside spin box 'Position Y' to '0'' ' and leave focus from said spin box
        When Change value inside spin box 'Position X' to '0'' 'and leave focus from said spin box
        When Change the selected point in 'Base Point' to the middle-center one;
        When Change value inside spin box 'Position Y' to '100'' ' and leave focus from said spin box
        When Change value inside spin box 'Position X' to '100'' 'and leave focus from said spin box
        When Press the 'Cancel' push button
        Then The dialog closed correctly;

# Source: AOOTest-652_Writer_Chart_Wall_PositionAndSize_AutoFit.html
    Scenario: AOOTest-652 Writer Chart Wall PositionAndSize AutoFit
        Given New a Text Document;
        When Create a chart with any type in the new created document;
        When Select the Wall inside the new created chart;
        When Right click on the Wall
        When Choose the item 'Position and Size...' item
        When Change the selected point in 'Base Point' in group 'Position' to the bottom-left one;
        When Change value inside spin box 'Position Y' to '0'' ' and leave focus from said spin box
        When Change value inside spin box 'Position X' to '0'' 'and leave focus from said spin box
        When Change the selected point in 'Base Point' in group 'Position' to the middle-center one;
        When Change value inside spin box 'Position Y' to '100'' ' and leave focus from said spin box
        When Change value inside spin box 'Position X' to '100'' 'and leave focus from said spin box
        When Change the selected point in 'Base Point'in group 'Size' to the bottom-left one;
        When Change value inside spin box 'Width' to '0'' ' and leave focus from said spin box
        When Change value inside spin box 'Height' to '0'' 'and leave focus from said spin box
        When Un-check the check box 'Keep ratio'
        When Change value inside spin box 'Width' to '100'' ' and leave focus from said spin box
        When Change value inside spin box 'Height' to '100'' 'and leave focus from said spin box
        When Press the 'Cancel' push button
        Then The dialog closed correctly;
