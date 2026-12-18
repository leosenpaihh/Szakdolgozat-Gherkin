# Cluster: 69
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 69

# Source: AOOTest-630_Chart_Bubble_002.html
    Scenario: AOOTest-630 Chart Bubble 002
        Given Create a Text Document and create a chart in it
        When Double click chart enter into edit mode, right click mouse select chart type
        When Select bubble and click Ok
        Then Bubble chart create correctly
        When Double click chart, from context menu select Chart Data Table
        Then Pop up chart data dialog
        When Click insert series icon on Data Table
        Then A data series is inserted
        When Input data in the new insert data series and click OK
        Then New data series is added correctly
        When Repeat step 4
        When Move focus on one data series and click Delete data series icon
        Then Data series delete correctly (X-Values, Y-Values, Bubble Sizes are all delete)
        When Click Ok
        Then Chart update correctly
        When Save this file and reopen
        Then Open correctly
        When Save this file to doc format and reopen both in AOO and MS Office
        Then Open correctly.
