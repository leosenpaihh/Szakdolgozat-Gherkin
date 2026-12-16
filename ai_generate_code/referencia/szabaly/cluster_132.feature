# Cluster: 132
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 132

# Source: AOOTest-685_Calculate.html
    Scenario: AOOTest-685 Calculate
        Given New a SW ,create a table, input '12+23' in cells
        When Select the input strings '12+23' and then Click 'Tool-)Calculate'
        When Move focus into the next cell and then Press 'Ctrl+V' to paste it
        When Undo/Redo some times
        Then Undo/Redo successfully
