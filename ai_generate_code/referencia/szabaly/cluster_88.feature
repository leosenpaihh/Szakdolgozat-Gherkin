# Cluster: 88
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 88

# Source: AOOTest-639_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_OK.html
    Scenario: AOOTest-639 Writer 2D Chart ChartWall BordersTab Via ContextMenu OK
        Given New a Text Document;
        When Go to main menu, select Insert-)Object-)Chart and create 2D chart;
        When Double click on the chart to trigger the Chart Wall dialogue and go borders tab;
        When In the line property dialogue, select any one style from the styles drop down combo box;
        When In the color drop down combo box, select any color;
        When In the width drop down combo box, click on the up/down arrow to increase/reduce the width for the border;
        When Set the value for transparency, such as 0%,35%,50%,75% and 100%
        When Repeat the step4 to step7 several times.
        When Click on the OK button from the dialogue
        When Click undo and redo from the edit menu
        Then Verify undo and redo work correctly

# Source: AOOTest-638_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_Cancel.html
    Scenario: AOOTest-638 Writer 2D Chart ChartWall BordersTab Via ContextMenu Cancel
        Given New a Text Document;
        When Go to main menu, select Insert-)Object-)Chart and create 2D chart;
        When Double click on the chart to trigger the Chart Wall dialogue;
        When In the line property dialogue, select any one style from the styles drop down combo box;
        When In the color drop down combo box, select any color;
        When In the width drop down combo box, click on the up/down arrow to increase/reduce the width for the border;
        When Set the value for transparency, such as 0%,35%,50%,75% and 100%
        When Repeat the step4 to step7 several times.
        When Click on the CANCEL button from the dialogue
        When Click undo and redo from the edit menu
        Then Verify undo and redo work correctly
