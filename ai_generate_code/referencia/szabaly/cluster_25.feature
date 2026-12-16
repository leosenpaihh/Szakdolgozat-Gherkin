# Cluster: 25
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 25

# Source: AOOTest-640_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_Cancel.html
    Scenario: AOOTest-640 Writer 2D Chart ChartWall TransparencyTab Via ContextMenu Cancel
        Given New a Text Document;
        When Go to main menu, select Insert-)Object-)Chart and create 2D chart;
        When Double click on the chart to trigger the Chart Wall dialogue;
        When Go to Area tab and select color from drop down combo box from Fill; then go to Transparency tab;
        When From the Transparency mode, select no transparency;
        When Select transparency radio box and change its value by up/down arrow, from 0% to 100%;
        When Select gradient radio button and change the type, CenterX CenterY, Angle, Border, Start Value and End Value for the area;
        When Repeat step4 to step7 for Gradient;
        When Repeat step4 to step7 for Hatching;
        When Repeat step4 to step7 for Bitmap;
        When Click on the CANCEL button of the dialogue;
        When Click undo/redo from the edit menu;
        Then Verify the undo and redo works correctly;

# Source: AOOTest-641_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_OK.html
    Scenario: AOOTest-641 Writer 2D Chart ChartWall TransparencyTab Via ContextMenu OK
        Given New a Text Document;
        When Go to main menu, select Insert-)Object-)Chart and create 2D chart;
        When Double click on the chart to trigger the Chart Wall dialogue;
        When Go to Area tab and select color from drop down combo box from Fill; then go to Transparency tab;
        When From the Transparency mode, select no transparency;
        When Select transparency radio box and change its value by up/down arrow, from 0% to 100%,
        When Select gradient radio button and change the type, CenterX CenterY, Angle, Border, Start Value and End Value for the area;
        When Repeat step4 to step7 for Gradient;
        When Repeat step4 to step7 for Hatching;
        When Repeat step4 to step7 for Bitmap;
        When Click on the OK button of the dialogue;
        When Click undo/redo from the edit menu;
        Then Verify the undo and redo works correctly;
