# Cluster: 51
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 51

# Source: AOOTest-644_Writer_Chart_Legend_PositionAndSize_DLG_UNDO_REDO.html
    Scenario: AOOTest-644 Writer Chart Legend PositionAndSize DLG UNDO REDO
        Given New a Text Document;
        When Create a chart with any type in the new created document;
        When Select the legend inside the new created chart;
        When Right click on the legend
        When Choose the item 'Position and Size...' item
        When Change value inside spin box 'Position X' to '4'
        When Change value inside spin box 'Position Y' to '2'
        When Press the 'Reset' push button;
        When Change the selected point in 'Base Point' to the middle-center one;
        When Repeat step 6-7;
        When Press the 'OK' push button
        When Choose item by Main Menu Format-)Position and Size...
        When Press the 'Cancel' push button
        When Press short cut key 'CTRL'+Z
        When Choose item by Main Menu Edit-)Redo
        Then The modifications undone in 14 should be redone;

# Source: AOOTest-653_Writer_Chart_Wall_PositionAndSize_DLG_UNDO_REDO.html
    Scenario: AOOTest-653 Writer Chart Wall PositionAndSize DLG UNDO REDO
        Given New a Text Document;
        When Create a chart with any type in the new created document;
        When Select the Wall inside the new created chart;
        When Right click on the Wall
        When Choose the item 'Position and Size...' item
        When Change value inside spin box 'Position X' to '4'
        When Change value inside spin box 'Position Y' to '2'
        When Change value inside spin box 'Width' to '4'
        When Press the 'Reset' push button;
        When Change the selected point in 'Base Point' to the middle-center one;
        When Repeat step 6-8;
        When Press the 'OK' push button
        When Choose item by Main Menu-)Format-)Position and Size...
        When Press the 'Cancel' push button
        When Press short cut key 'CTRL'+Z
        When Choose item by Main Menu-)Edit-)Redo
        Then The modifications undone in 15 should be redone;
