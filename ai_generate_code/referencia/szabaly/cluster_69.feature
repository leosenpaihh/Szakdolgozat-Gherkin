# Cluster: 69
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 69

# Source: AOOTest-630_Chart_Bubble_002.html
    Scenario: AOOTest-630 Chart Bubble 002
        Given Create a Text Document and create a chart in it
        When Double click chart enter into edit mode, right click mouse select chart type
        When Select bubble and click Ok
        When Double click chart, from context menu select Chart Data Table
        When Click insert series icon on Data Table
        When Input data in the new insert data series and click OK
        When Repeat step 4
        When Move focus on one data series and click Delete data series icon
        When Click Ok
        When Save this file and reopen
        When Save this file to doc format and reopen both in AOO and MS Office
        Then Open correctly.
