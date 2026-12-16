# Cluster: 60
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 60

# Source: AOOTest-637_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_OK.html
    Scenario: AOOTest-637 Writer 2D Chart ChartWall AreaTab Via ContextMenu OK
        Given New a Text Document;
        When Go to main menu, select Insert-)Object-)Chart and create 2D chart;
        When Double click on the chart to trigger the Chart Wall dialogue;
        When From the drop down combo box for Fill, select color item, then from the color panel, select any color and Click on the OK button;
        When Click undo/redo from the edit menu;
        When Open the chart wall dialogue again, and select any color;
        When Select Gradient from the drop down combo box;
        When Click undo/redo from the edit menu;
        When Open the chart wall dialogue again, and select any gradient;
        When Select Hatching from the Fill Combo box and from the listed item, select anyone from the list;
        When Click undo/redo from the edit menu;
        When Open the chart wall dialogue again, and select any hatching and changes its background color;
        When Select Bitmap from the Fill drop down combo box; and select any bitmap from the list;
        When Click undo/redo from the edit menu;
        When Reopen the chart wall dialogue and change the properties of the bitmap and hit reset button;
        Then Verify the bitmap will be stored to the initial one;

# Source: AOOTest-636_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_Cancel.html
    Scenario: AOOTest-636 Writer 2D Chart ChartWall AreaTab Via ContextMenu Cancel
        Given New a Text Document;
        When Go to main menu, select Insert-)Object-)Chart and create 2D chart;
        When Double click on the chart to trigger the Chart Wall dialogue;
        When From the drop down combo box for Fill, select color item, then from the color panel, select any color and Click on the Cancel button;
        When Click undo/redo from the edit menu;
        When Open the chart wall dialogue again, and select any color;
        When Select Gradient from the drop down combo box;
        When Click undo/redo from the edit menu;
        When Open the chart wall dialogue again,and select any gradient;
        When Select Hatching from the Fill Combo box and from the listed item, select anyone from the list;
        When Click undo/redo from the edit menu;
        When Open the chart wall dialogue again,and select any hatching and changes its background color;
        When Select Bitmap from the Fill drop down combo box; and select any bitmap from the list;
        When Click undo/redo from the edit menu;
        When Reopen the chart wall dialogue and change the properties of the bitmap and hit reset button;
        Then Verify the bitmap will be stored to the initial one;
