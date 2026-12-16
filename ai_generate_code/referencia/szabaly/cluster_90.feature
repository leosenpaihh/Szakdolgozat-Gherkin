# Cluster: 90
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 90

# Source: AOOTest-300_Chart_Refresh_SC.html
    Scenario: AOOTest-300 Chart Refresh SC
        Given Launch application and create a SC document.
        When Input some data in several columns and rows
        When Select sample data and create a chart
        When Modify the data source
        When Modify the data range
        When Double click chart, enter edit mode
        When From context select chart type
        When Change chart type(among same type, but different chart)
        When Press undo
        When Press redo
        When Repeat step 5-8, but select different chart category
        Then result is correct.

# Source: AOOTest-635_Chart_Refresh.html
    Scenario: AOOTest-635 Chart Refresh
        Given Create a chart in Text Document, from main menu click 'Insert-)Object-)Chart'
        When Select a chart type and click ok
        When Double click the chart, and from context menu select chart data
        When Modify the data, such as insert or delete or row, click Ok
        When Press undo
        When Press redo
        When Double click chart, enter edit mode
        When From context select chart type
        When Change chart type(among same type, but different chart)
        When Press undo
        When Press redo
        When Repeat step 5-8, but select different chart category
        Then result is correct.
