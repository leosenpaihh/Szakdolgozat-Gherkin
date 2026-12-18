# Cluster: 76
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 76

# Source: AOOTest-297_Chart_DataSeries.html
    Scenario: AOOTest-297 Chart DataSeries
        Given Launch application open the attached sample file in SC
        When Click chart icon on toolbar
        When Select a chart type on Type and click next
        When Click next on data range tab page,
        Then Switch to data series tab correctly
        When On Data series tab page, click Add
        Then A series added correctly
        When Select the new added series in Data series tab, Select name in Data ranges tab, click shrink button for 'Range for Name' and select cell C4 on sheet1
        Then C4 select correctly, data series name change to value of cell c4 -- it's Name
        When Click Y-Values in Data Ranges, and click click shrink button for 'Range for Y-Values' and select cell C5:C6 on sheet1
        When Repeat step 4-6 add series using Range 'E4:E8'
        Then Result is correctly
        When Repeat step 4-6 add series using Range 'G15:G18'
        Then Result is correctly
        When Repeat step 4
        When Select the new added series in Data series tab, Select name in Data ranges tab, click shrink button for 'Range for Name' and select cell J9:J12 on sheet1
        Then Series name display as
        When Select a series(not the first series) and click Up arrow
        Then Series could move to up correctly
        When Select a series(not the last series) and click Down arrow
        Then Series could move to down correctly
        When Select a series and click remove
        Then Remove correctly
        When Click finish
        Then Chart create correctly
