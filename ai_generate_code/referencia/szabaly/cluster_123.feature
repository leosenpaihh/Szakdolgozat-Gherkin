# Cluster: 123
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 123

# Source: AOOTest-699_Formula_input_line_open_close.html
    Scenario: AOOTest-699 Formula input line open close
        Given New a Text Document
        When Press F2
        When Press F2 again
        When Select menu Table-)Formula Input Line
        When Select menu Table-)Formula Input Line again
        When Insert a table, make sure the cursor is in the table
        When Make sure the Context sensitive bar is shown.
        When Click the Cancel button on Formula bar
        When Press '=' in the table
        When Press ESC
        Then Formula bar is closed
