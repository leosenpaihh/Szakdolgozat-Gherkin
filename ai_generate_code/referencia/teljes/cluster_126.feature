# Cluster: 126
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 126

# Source: AOOTest-643_Writer_Chart_Legend_PositionAndSize_AutoFit.html
    Scenario: AOOTest-643 Writer Chart Legend PositionAndSize AutoFit
        Given New a Text Document;
        When Create a chart with any type in the new created document;
        When Select the legend inside the new created chart;
        Then The Legend could be selected;
        When Right click on the legend
        Then The item 'Position and Size...' inside the pop up context menu;
        When Choose the item 'Position and Size...' item
        Then The 'Position and Size' dialog created correctly;
        When Change the selected point in 'Base Point' to the bottom-left one;
        When Change value inside spin box 'Position Y' to '0'' ' and leave focus from said spin box
        Then The value inside spin box 'Position Y' changed to 0.62
        When Change value inside spin box 'Position X' to '0'' 'and leave focus from said spin box
        Then The value inside spin box 'Position X' changed to 0.81
        When Change the selected point in 'Base Point' to the middle-center one;
        Then The value inside spin box 'Position Y' changed to 0.31
        When Change value inside spin box 'Position Y' to '100'' ' and leave focus from said spin box
        Then The value inside spin box 'Position Y' changed to 3.23
        When Change value inside spin box 'Position X' to '100'' 'and leave focus from said spin box
        Then The value inside spin box 'Position X' changed to 5.90
        When Press the 'Cancel' push button
        Then The dialog closed correctly;

# Source: AOOTest-652_Writer_Chart_Wall_PositionAndSize_AutoFit.html
    Scenario: AOOTest-652 Writer Chart Wall PositionAndSize AutoFit
        Given New a Text Document;
        When Create a chart with any type in the new created document;
        When Select the Wall inside the new created chart;
        Then The Wall could be selected;
        When Right click on the Wall
        Then The item 'Position and Size...' inside the pop up context menu;
        When Choose the item 'Position and Size...' item
        Then The 'Position and Size' dialog created correctly;
        When Change the selected point in 'Base Point' in group 'Position' to the bottom-left one;
        When Change value inside spin box 'Position Y' to '0'' ' and leave focus from said spin box
        Then The value inside spin box 'Position Y' changed to 0.62
        When Change value inside spin box 'Position X' to '0'' 'and leave focus from said spin box
        Then The value inside spin box 'Position X' changed to 0.81
        When Change the selected point in 'Base Point' in group 'Position' to the middle-center one;
        Then The value inside spin box 'Position Y' changed to 0.31
        When Change value inside spin box 'Position Y' to '100'' ' and leave focus from said spin box
        Then The value inside spin box 'Position Y' changed to 3.23
        When Change value inside spin box 'Position X' to '100'' 'and leave focus from said spin box
        Then The value inside spin box 'Position X' changed to 5.90
        When Change the selected point in 'Base Point'in group 'Size' to the bottom-left one;
        When Change value inside spin box 'Width' to '0'' ' and leave focus from said spin box
        Then The value inside spin box 'Width' changed to 0.01;
        When Change value inside spin box 'Height' to '0'' 'and leave focus from said spin box
        Then The value inside spin box 'Width' changed to 0.02;
        When Un-check the check box 'Keep ratio'
        When Change value inside spin box 'Width' to '100'' ' and leave focus from said spin box
        Then The value inside spin box 'Width' changed to 5.71
        When Change value inside spin box 'Height' to '100'' 'and leave focus from said spin box
        Then The value inside spin box 'Height' changed to 5.19
        When Press the 'Cancel' push button
        Then The dialog closed correctly;
