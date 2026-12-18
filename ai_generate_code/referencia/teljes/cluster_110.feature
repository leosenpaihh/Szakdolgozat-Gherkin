# Cluster: 110
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 110

# Source: AOOTest-694_Create_Table_in_a_frame.html
    Scenario: AOOTest-694 Create Table in a frame
        Given New a Text Document ,create a frame by menu Insert-)Frame
        When Move cursor in the frame, create a table
        Then A table is inserted in the section
        When Modify some table properties, such as border, column width, text properties, formatting
        Then Successfully
        When Insert row/column
        Then Successfully
        When Undo twice
        Then Undo successfully
