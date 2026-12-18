# Cluster: 132
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 132

# Source: AOOTest-685_Calculate.html
    Scenario: AOOTest-685 Calculate
        Given New a SW ,create a table, input '12+23' in cells
        Then Successfully
        When Select the input strings '12+23' and then Click 'Tool-)Calculate'
        When Move focus into the next cell and then Press 'Ctrl+V' to paste it
        Then The content should be 35
        When Undo/Redo some times
        Then Undo/Redo successfully
