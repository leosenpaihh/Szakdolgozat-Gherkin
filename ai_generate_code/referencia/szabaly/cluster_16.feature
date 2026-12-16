# Cluster: 16
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 16

# Source: AOOTest-313_CoreFunctionFilter-Hide_Filter_Controls.html
    Scenario: AOOTest-313 CoreFunctionFilter-Hide Filter Controls
        Given Input a list of numbers in a column and a label in the first cell of the data range.Then select all of them.
        When Click the menu 'Data -) Filter -) Auto Filter'.
        When Click the menu 'Data -) Filter -) Hide Auto Filter'.
        When Repeat Step2 again
        Then The small icon is shown again.
