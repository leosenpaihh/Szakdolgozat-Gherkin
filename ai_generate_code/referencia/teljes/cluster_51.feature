# Cluster: 51
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 51

# Source: AOOTest-644_Writer_Chart_Legend_PositionAndSize_DLG_UNDO_REDO.html
    Scenario: AOOTest-644 Writer Chart Legend PositionAndSize DLG UNDO REDO
        Given New a Text Document;
        When Create a chart with any type in the new created document;
        When Select the legend inside the new created chart;
        Then The Legend could be selected;
        When Right click on the legend
        Then The item 'Position and Size...' inside the pop up context menu;
        When Choose the item 'Position and Size...' item
        Then The 'Position and Size' dialog created correctly;
        When Change value inside spin box 'Position X' to '4'
        When Change value inside spin box 'Position Y' to '2'
        When Press the 'Reset' push button;
        Then All changes in step 6-7 return to initial values;
        When Change the selected point in 'Base Point' to the middle-center one;
        When Repeat step 6-7;
        When Press the 'OK' push button
        Then The dialog closed correctly;
        When Choose item by Main Menu Format-)Position and Size...
        Then The 'Position and Size' dialog created correctly;
        When Press the 'Cancel' push button
        Then The dialog closed correctly;
        When Press short cut key 'CTRL'+Z
        Then The modifications in step 11 should be undone;
        When Choose item by Main Menu Edit-)Redo
        Then The modifications undone in 14 should be redone;

# Source: AOOTest-653_Writer_Chart_Wall_PositionAndSize_DLG_UNDO_REDO.html
    Scenario: AOOTest-653 Writer Chart Wall PositionAndSize DLG UNDO REDO
        Given New a Text Document;
        When Create a chart with any type in the new created document;
        When Select the Wall inside the new created chart;
        Then The Wall could be selected;
        When Right click on the Wall
        Then The item 'Position and Size...' inside the pop up context menu;
        When Choose the item 'Position and Size...' item
        Then The 'Position and Size' dialog created correctly;
        When Change value inside spin box 'Position X' to '4'
        When Change value inside spin box 'Position Y' to '2'
        When Change value inside spin box 'Width' to '4'
        Then The value inside spin box 'Height' should be changed to 2.28
        When Press the 'Reset' push button;
        Then All changes in step 6-8 return to initial values;
        When Change the selected point in 'Base Point' to the middle-center one;
        When Repeat step 6-8;
        When Press the 'OK' push button
        Then The dialog closed correctly;
        When Choose item by Main Menu-)Format-)Position and Size...
        Then The 'Position and Size' dialog created correctly;
        When Press the 'Cancel' push button
        Then The dialog closed correctly;
        When Press short cut key 'CTRL'+Z
        Then The modifications in step 10-11 should be undone;
        When Choose item by Main Menu-)Edit-)Redo
        Then The modifications undone in 15 should be redone;
