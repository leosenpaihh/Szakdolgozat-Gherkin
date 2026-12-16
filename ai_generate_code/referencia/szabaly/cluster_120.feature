# Cluster: 120
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 120

# Source: AOOTest-797_SW_Chart_Hierarchical_axis.html
    Scenario: AOOTest-797 SW Chart Hierarchical axis
        Given New a sw document
        When Create a chart in this document
        When Double click the new created chart, enter into edit mode
        When Right click mouse, from context menu select Chart data table
        When Mouse hover on this icon
        When Click the icon insert Text Comumn
        When Insert some data in new insert category
        When Click Ok
        When Enter edit mode again, select chart data from context menu
        When Delete the new insert category in step6 and click Ok
        When Press ctrl+Z
        When Save this file to odt format and reopen
        When Save this file to doc format and reopen both in AOO and MS office
        Then Reopen correctly
