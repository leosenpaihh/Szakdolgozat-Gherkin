# Cluster: 16
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 16

# Source: AOOTest-313_CoreFunctionFilter-Hide_Filter_Controls.html
    Scenario: AOOTest-313 CoreFunctionFilter-Hide Filter Controls
        Given Input a list of numbers in a column and a label in the first cell of the data range.Then select all of them.
        When Click the menu 'Data -) Filter -) Auto Filter'.
        Then A small icon button is added at the top right corner of the first cell of the list.
        When Click the menu 'Data -) Filter -) Hide Auto Filter'.
        Then The small icon button is hidden.
        When Repeat Step2 again
        Then The small icon is shown again.
