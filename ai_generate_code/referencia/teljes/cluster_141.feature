# Cluster: 141
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 141

# Source: AOOTest-301_Chart_Wizard_SC.html
    Scenario: AOOTest-301 Chart Wizard SC
        Given Launch application and create a SC document.
        When Input some data in several columns and rows
        When Select the data, and click menu 'insert-)Chart' or Create chart icon on tool bar
        When Random select a Chart type and a chart
        When Click Next
        Then Switched to data range tab
        When Click Next on Data range tab
        Then Switched to Data series
        When On data series tab, Click Add button
        Then A data series added correctly like below
        When Click shrink button for 'Range for Name' and select a data source
        Then Selected correctly
        When Select a exist data series and click Remove button
        Then Data series removed correctly
        When Click Up arrow on data series tab
        Then The selected data series can move up correctly
        When Click Down arrow on data series tab
        Then The selected data series can move up correctly
        When Click Next on Data series tab
        Then Switched to chart elements tab
        When Input content for edit text on this dialog
        Then Input correctly
        When Select other radio box for the display Legend, such as top, bottom
        Then Select correctly
        When Click Finish
        Then Chart create correctly according above settings.
