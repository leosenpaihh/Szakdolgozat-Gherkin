# Cluster: 141
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 141

# Source: AOOTest-301_Chart_Wizard_SC.html
    Scenario: AOOTest-301 Chart Wizard SC
        Given Launch application and create a SC document.
        When Input some data in several columns and rows
        When Select the data, and click menu 'insert-)Chart' or Create chart icon on tool bar
        When Random select a Chart type and a chart
        When Click Next
        When Click Next on Data range tab
        When On data series tab, Click Add button
        When Click shrink button for 'Range for Name' and select a data source
        When Select a exist data series and click Remove button
        When Click Up arrow on data series tab
        When Click Down arrow on data series tab
        When Click Next on Data series tab
        When Input content for edit text on this dialog
        When Select other radio box for the display Legend, such as top, bottom
        When Click Finish
        Then Chart create correctly according above settings.
