# Cluster: 135
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 135

# Source: AOOTest-645_Writer_Chart_ScaleText.html
    Scenario: AOOTest-645 Writer Chart ScaleText
        Given New a Text Document;
        When Create a chart with any type in the new created document;
        When Check Scale Text button's status in toolbar
        When Toggle the item 'Scale Text'
        When Drag the bottom-right snap point of the chart and make the charter twice bigger
        When Repeat step 3
        When Repeat step 4
        When Repeat step 5
        When undo twice;
        When Repeat step 5
        When Repeat step 3
        When Repeat step 4
        When Undo once and redo once;
        When Repeat step 5
        When Repeat step 3
        Then There is a toggle item 'Scale Text', and it is un-checked;
