# Cluster: 60
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 60

# Source: AOOTest-637_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_OK.html
    Scenario: AOOTest-637 Writer 2D Chart ChartWall AreaTab Via ContextMenu OK
        Given New a Text Document;
        When Go to main menu, select Insert-)Object-)Chart and create 2D chart;
        When Double click on the chart to trigger the Chart Wall dialogue;
        Then The Chart Wall dialogue should pop out;
        When From the drop down combo box for Fill, select color item, then from the color panel, select any color and Click on the OK button;
        Then Verify the selected color will apply to the fill the background of the chart;
        When Click undo/redo from the edit menu;
        Then Verify the undo and redo works correctly;
        When Open the chart wall dialogue again, and select any color;
        Then Verify the color will change according to the selection;
        When Select Gradient from the drop down combo box;
        Then Verify the available options will be listed and checkbox for Automatic is checked;
        When Click undo/redo from the edit menu;
        Then Verify the undo and redo works correctly;
        When Open the chart wall dialogue again, and select any gradient;
        Then Verify the selected gradient will be refreshed;
        When Select Hatching from the Fill Combo box and from the listed item, select anyone from the list;
        Then The selected hatching will refresh in the bottom in the right way;
        When Click undo/redo from the edit menu;
        Then Verify the undo and redo works correctly;
        When Open the chart wall dialogue again, and select any hatching and changes its background color;
        Then Verify changes will be refreshed correctly;
        When Select Bitmap from the Fill drop down combo box; and select any bitmap from the list;
        Then Verify the selected bitmap will be refreshed;
        When Click undo/redo from the edit menu;
        Then Verify the undo and redo works correctly;
        When Reopen the chart wall dialogue and change the properties of the bitmap and hit reset button;
        Then Verify the bitmap will be stored to the initial one;

# Source: AOOTest-636_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_Cancel.html
    Scenario: AOOTest-636 Writer 2D Chart ChartWall AreaTab Via ContextMenu Cancel
        Given New a Text Document;
        When Go to main menu, select Insert-)Object-)Chart and create 2D chart;
        When Double click on the chart to trigger the Chart Wall dialogue;
        Then The Chart Wall dialogue should pop out;
        When From the drop down combo box for Fill, select color item, then from the color panel, select any color and Click on the Cancel button;
        Then Verify the selected color will NOT apply to the background of the chart;
        When Click undo/redo from the edit menu;
        Then Verify the undo and redo works correctly;
        When Open the chart wall dialogue again, and select any color;
        Then Verify the color will change according to the selection;
        When Select Gradient from the drop down combo box;
        Then Verify the available options will be listed and Checkbox for Automatic is checked;
        When Click undo/redo from the edit menu;
        Then Verify the undo and redo works correctly;
        When Open the chart wall dialogue again,and select any gradient;
        Then Verify the selected gradient will be refreshed;
        When Select Hatching from the Fill Combo box and from the listed item, select anyone from the list;
        Then The selected hatching will refresh in the bottom in the right way;
        When Click undo/redo from the edit menu;
        Then Verify the undo and redo works correctly;
        When Open the chart wall dialogue again,and select any hatching and changes its background color;
        Then Verify changes will be refreshed correctly;
        When Select Bitmap from the Fill drop down combo box; and select any bitmap from the list;
        Then Verify the selected bitmap will be refreshed;
        When Click undo/redo from the edit menu;
        Then Verify the undo and redo works correctly;
        When Reopen the chart wall dialogue and change the properties of the bitmap and hit reset button;
        Then Verify the bitmap will be stored to the initial one;
