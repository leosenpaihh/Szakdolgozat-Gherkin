# Cluster: 23
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 6

Feature: Cluster 23

# Source: AOOTest-648_Writer_Chart_Title_Format_DLG_Borders.html
    Scenario: AOOTest-648 Writer Chart Title Format DLG Borders
        Given New a Text Document;
        When Create a chart with any type in the new created document;
        When Chose item via Main Menu-)Insert-)Titles...
        Then The dialog 'Titles' show up correctly;
        When Input 'This case' in the input field 'Title'
        When Press push button 'OK'
        Then The dialog closed correctly;
        When Pick up the new created title, and right click on it
        Then The context menu show up correctly;
        When Chose item 'Format Title...'
        Then The dialog 'Main Title' show up correctly;
        When switch to tab page 'Borders'
        When Chose '2 dots 1 dash' in list box 'Style'
        When Chose 'Yellow Green 3' in color picker
        When Input '0.3' in Spin box 'Width'
        When Input '50%' in Spin box 'Transparency'
        When Press push button 'Reset'
        Then All the changes given in step 5-8 should be discard;
        When Repeat step 8-12
        When Press push button 'OK'
        Then The dialog 'Main Title' closed correctly;
        When Chose item via Main Menu-)Layout-)Format Selection...
        Then The Dialog 'Main Title'' should be show up correctly;
        When Press push button 'Cancel'
        Then The dialog 'Main Title' closed correctly;

# Source: AOOTest-649_Writer_Chart_Title_Format_DLG_Font.html
    Scenario: AOOTest-649 Writer Chart Title Format DLG Font
        Given New a Text Document;
        When Create a chart with any type in the new created document;
        When Chose item via Main Menu-)Insert-)Titles...
        Then The dialog 'Titles' show up correctly;
        When Input 'This case' in the input field 'X axis'
        When Press push button 'OK'
        Then The dialog closed correctly;
        When Pick up the new created title, and right click on it
        Then The context menu show up correctly;
        When Chose item 'Format Title...'
        Then The dialog 'X Axis Title' show up correctly;
        When Switch to tab page 'Font'
        When Chose 'Candara' in list box 'Font'
        When Chose 'Bold Italic' in list box 'Style'
        When Chose '15' in the list box 'Size'
        When Press push button 'Reset'
        Then All the changes given in step 9-11 should be discard;
        When Repeat step 9-11,
        When Press push button 'OK'
        Then The dialog 'X Axis Title' closed correctly;
        When Chose item via Main Menu-)Format-)Format Selection...
        Then The Dialog 'X Axis Title' should be show up correctly;
        When Press push button 'Cancel'
        Then The dialog 'X Axis Title' closed correctly;

# Source: AOOTest-651_Writer_Chart_Title_Format_DLG_Transparency.html
    Scenario: AOOTest-651 Writer Chart Title Format DLG Transparency
        Given New a Text Document;
        When Create a chart with any type in the new created document;
        When Chose item via Main Menu-)Insert-)Titles...
        Then The dialog 'Titles' show up correctly;
        When Input 'This case' in the input field 'Y axis'
        When Press push button 'OK'
        Then The dialog closed correctly;
        When Pick up the new created title, and right click on it
        Then The context menu show up correctly;
        When Chose item 'Format Title...'
        Then The dialog 'Y Axis Title' show up correctly;
        When Chose tab page 'Area'
        When Chose any item in the list box 'Fill' except 'none'
        When Switch to tab page 'Transparency'
        When Chose combo box 'Transparency'
        Then The spin box after it should be enabled;
        When Input 75% inside the spin box
        When Press push button 'Reset'
        Then The Combo box selection restore to 'No transparency';
        When Chose 'Radial' in list box 'Type'
        When Select '15%' in the list box 'Center X'
        When Select '30%' in the list box 'Cewnt Y'
        When Select '10%'in the list box 'Border'
        When Select '50%' in the list box 'Start value'
        When Select '0%' in the list box 'End value'
        When Press push button 'OK'
        Then The dialog 'Y Axis Title' closed correctly;
        When Chose item via Main Menu-)Format-)Format Selection...
        Then The Dialog 'Y Axis Title' should be show up correctly;
        When Press push button 'Cancel'
        Then The dialog 'Y Axis Title' closed correctly;

# Source: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html
    Scenario: AOOTest-650 Writer Chart Title Format DLG FontEffects
        Given New a text document;
        When Create a chart with any type in the new created document;
        When Chose item via Main Menu-)Insert-)Titles...
        Then The dialog 'Titles' show up correctly;
        When Input 'This case' in the input field 'Y axis'
        When Press push button 'OK'
        Then The dialog closed correctly;
        When Pick up the new created title, and right click on it
        Then The context menu show up correctly;
        When Chose item 'Format Title...'
        Then The dialog 'Y Axis Title' show up correctly;
        When Switch to tab page 'Font Effects'
        When Select 'Yellow Green 3' in color picker 'Font Color'
        When Select 'Dash' in List box 'Overlining'
        Then The Color picker 'Overline color' should be enabled;
        When Select 'Pink 3' in color picker 'Overline Color'
        When Select 'Bold' in list box 'Strike through'
        When Select 'Long Dash' in the list box 'Underlining'
        Then The Color picker 'Underline color' should be enabled;
        When Select 'Purple' in the color picker 'Underline color'
        When Press push button 'Reset'
        Then All the modifications in step 9-14 were disabled;
        When Repeat step 9-14
        When Press push button 'OK'
        Then The dialog 'Y Axis Title' closed correctly;
        When Chose item via Main Menu-)Format-)Format Selection...
        Then The Dialog 'Y Axis Title' should be show up correctly;
        When Press push button 'Cancel'
        Then The dialog 'Y Axis Title' closed correctly;

# Source: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html
    Scenario: AOOTest-646 Writer Chart Title Format DLG Alignment
        Given New a Text Document;
        When Create a chart with any type in the new created document;
        When Chose item via Main Menu-)Insert-)Titles...
        Then The dialog 'Titles' show up correctly;
        When Input 'This case' in the input field 'X axis' in Secondary Axes
        When Press push button 'OK'
        Then The dialog closed correctly;
        When Pick up the new created title, and right click on it
        Then The context menu show up correctly;
        When Chose item 'Format Title...'
        Then The dialog 'Secondary X Axis Title' show up correctly;
        When switch to tab page 'Alignment'
        When Input '135' in the spin box 'Degrees'
        When Press push button 'Reset'
        Then The modification in step 9 was dropped;
        When Check the check box 'Vertically stacked'
        When Press push button 'OK'
        Then The dialog 'Secondary X Axis Title' closed correctly;
        When Chose item via Main Menu-)Format-)Format Selection...
        Then The Dialog 'Secondary X Axis Title'' should be show up correctly;
        When Press push button 'Cancel'
        Then The dialog 'Secondary X Axis Title' closed correctly;

# Source: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html
    Scenario: AOOTest-647 Writer Chart Title Format DLG Area
        Given New a Text Document;
        When Create a chart with any type in the new created document;
        When Chose item via Main Menu-)Insert-)Titles...
        Then The dialog 'Titles' show up correctly;
        When Input 'This case' in the input field 'SubTitle'
        When Press push button 'OK'
        Then The dialog closed correctly;
        When Pick up the new created title, and right click on it
        Then The context menu show up correctly;
        When Chose item 'Format Title...'
        Then The dialog 'Subtitle' show up correctly;
        When switch to tab page 'Area'
        When Chose 'Color' in the list box in group 'Fill'
        Then A color picker of area show up correctly;
        When Chose 'Yellow Green 3' in color picker
        When Press push button 'Reset'
        Then The list box restore to 'none'
        When Chose 'Hatching' in the list box in group 'Fill'
        Then The hatching list box show up correctly;
        When Select item 'Blue crossed 45 degrees'
        When Check the check box 'Background color'
        Then the color picker below the check box was enabled;
        When select 'Turquoise 2' in the color picker
        When Press push button 'OK'
        Then The dialog 'Subtitle' closed correctly;
        When Chose item via Main Menu-)Format-)Format Selection...
        Then The Dialog 'Subtitle'' should be show up correctly;
        When Press push button 'Cancel'
        Then The dialog 'Subtitle' closed correctly;
