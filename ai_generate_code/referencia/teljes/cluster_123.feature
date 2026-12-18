# Cluster: 123
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 123

# Source: AOOTest-699_Formula_input_line_open_close.html
    Scenario: AOOTest-699 Formula input line open close
        Given New a Text Document
        When Press F2
        Then Formula bar is shown at the top of document area
        When Press F2 again
        Then Formula bar is closed
        When Select menu Table-)Formula Input Line
        Then Formula bar is shown at the top of document area
        When Select menu Table-)Formula Input Line again
        Then Formula bar is closed
        When Insert a table, make sure the cursor is in the table
        When Make sure the Context sensitive bar is shown.
        Then Formula bar is shown at the top of document area
        When Click the Cancel button on Formula bar
        Then Formula bar is closed
        When Press '=' in the table
        Then Formula bar is shown at the top of document area
        When Press ESC
        Then Formula bar is closed
