# Cluster: 76
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 76

# Source: AOOTest-297_Chart_DataSeries.html
    Scenario: AOOTest-297 Chart DataSeries
        Given Launch application open the attached sample file in SC
        When Click chart icon on toolbar
        When Select a chart type on Type and click next
        When Click next on data range tab page,
        When On Data series tab page, click Add
        When Select the new added series in Data series tab, Select name in Data ranges tab, click shrink button for 'Range for Name' and select cell C4 on sheet1
        When Click Y-Values in Data Ranges, and click click shrink button for 'Range for Y-Values' and select cell C5:C6 on sheet1
        When Repeat step 4-6 add series using Range 'E4:E8'
        When Repeat step 4-6 add series using Range 'G15:G18'
        When Repeat step 4
        When Select the new added series in Data series tab, Select name in Data ranges tab, click shrink button for 'Range for Name' and select cell J9:J12 on sheet1
        When Select a series(not the first series) and click Up arrow
        When Select a series(not the last series) and click Down arrow
        When Select a series and click remove
        When Click finish
        Then Chart create correctly
