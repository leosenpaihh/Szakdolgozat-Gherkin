# Cluster: 90
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 90

# Source: AOOTest-300_Chart_Refresh_SC.html
    Scenario: AOOTest-300 Chart Refresh SC
        Given Launch application and create a SC document.
        When Input some data in several columns and rows
        When Select sample data and create a chart
        When Modify the data source
        Then Chart refreshed correctly
        When Modify the data range
        Then Chart refreshed correctly
        When Double click chart, enter edit mode
        When From context select chart type
        When Change chart type(among same type, but different chart)
        Then Chart can change correctly
        When Press undo
        Then Undo correctly
        When Press redo
        Then Redo correctly
        When Repeat step 5-8, but select different chart category
        Then result is correct.

# Source: AOOTest-635_Chart_Refresh.html
    Scenario: AOOTest-635 Chart Refresh
        Given Create a chart in Text Document, from main menu click 'Insert-)Object-)Chart'
        When Select a chart type and click ok
        Then Chart created correctly
        When Double click the chart, and from context menu select chart data
        Then Chart data dialog pop up
        When Modify the data, such as insert or delete or row, click Ok
        Then Chart refreshed correctly
        When Press undo
        Then Undo correctly
        When Press redo
        Then Redo correctly
        When Double click chart, enter edit mode
        When From context select chart type
        When Change chart type(among same type, but different chart)
        Then Chart can change correctly
        When Press undo
        Then Undo correctly
        When Press redo
        Then Redo correctly
        When Repeat step 5-8, but select different chart category
        Then result is correct.
