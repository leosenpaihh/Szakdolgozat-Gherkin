# Cluster: 114
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 114

# Source: AOOTest-642_Writer_Chart_AutomaticLayout.html
    Scenario: AOOTest-642 Writer Chart AutomaticLayout
        Given New a Text Document;
        When Create a chart with any type in the new created document;
        When Drag the Legend onto the top-left corner;
        When Resize the Wall into 1/4 size of it's original size;
        When Drag the wall onto the bottom-right corner;
        When Click Automatic Layout toolbar
        Then The modified layout of chart return to the default setting
