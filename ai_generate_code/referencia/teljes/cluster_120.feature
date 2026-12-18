# Cluster: 120
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 120

# Source: AOOTest-797_SW_Chart_Hierarchical_axis.html
    Scenario: AOOTest-797 SW Chart Hierarchical axis
        Given New a sw document
        When Create a chart in this document
        When Double click the new created chart, enter into edit mode
        When Right click mouse, from context menu select Chart data table
        Then Pop up dialog, check there is a icon Insert Category
        When Mouse hover on this icon
        Then Tooltip show 'Insert Text Column'
        When Click the icon insert Text Comumn
        Then A new category is insert
        When Insert some data in new insert category
        Then Input correctly
        When Click Ok
        Then Check X Axis like below
        When Enter edit mode again, select chart data from context menu
        When Delete the new insert category in step6 and click Ok
        Then Category is delete correctly and chart is update
        When Press ctrl+Z
        Then undo correctly
        When Save this file to odt format and reopen
        Then Reopen correctly
        When Save this file to doc format and reopen both in AOO and MS office
        Then Reopen correctly
