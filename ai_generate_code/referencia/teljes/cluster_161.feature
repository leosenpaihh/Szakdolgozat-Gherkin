# Cluster: 161
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 161

# Source: AOOTest-634_Chart_NetFilled_003.html
    Scenario: AOOTest-634 Chart NetFilled 003
        Given Create a Text Document and create a chart
        When Double click chart enter into edit mode, from context menu select chart type
        When On chart type dialog select Net - Filled and click Ok
        Then Show as below
        When Repeat step 2, on chart type dialog select Net - Filled and check on check box Stack Series click Ok
        Then Chart show as below
        When Repeat step 4, and check on Percent
        Then Chart show as below
        When Save this file to odt and doc format respectively and reopen in AOO
        Then Chart show correctly
        When Open doc format file in MS Office
        Then Chart show correctly
