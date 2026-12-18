# Cluster: 135
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 135

# Source: AOOTest-645_Writer_Chart_ScaleText.html
    Scenario: AOOTest-645 Writer Chart ScaleText
        Given New a Text Document;
        When Create a chart with any type in the new created document;
        When Check Scale Text button's status in toolbar
        Then There is a toggle item 'Scale Text', and it is un-checked;
        When Toggle the item 'Scale Text'
        When Drag the bottom-right snap point of the chart and make the charter twice bigger
        Then All the text context in side the chart including 'axis para', 'Title', 'Formula of trend line' and 'Legend' resized synchronized with the resize of chart;
        When Repeat step 3
        Then There is a toggle item 'Scale Text', and it is checked;
        When Repeat step 4
        When Repeat step 5
        Then All the text context in side the chart including 'axis para', 'Title', 'Formula of trend line' and 'Legend' should not be resized;
        When undo twice;
        When Repeat step 5
        Then All the text context in side the chart including 'axis para', 'Title', 'Formula of trend line' and 'Legend' resized synchronized with the resize of chart;
        When Repeat step 3
        Then There is a toggle item 'Scale Text', and it is checked;
        When Repeat step 4
        When Undo once and redo once;
        When Repeat step 5
        Then All the text context in side the chart including 'axis para', 'Title', 'Formula of trend line' and 'Legend' should not be resized;
        When Repeat step 3
        Then There is a toggle item 'Scale Text', and it is un-checked;
