# Cluster: 87
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 87

# Source: AOOTest-326_Verify_function_and_Check_menu_Auto_Fill_-_Standard_Filter.html
    Scenario: AOOTest-326 Verify function and Check menu Auto Fill - Standard Filter
        Given Select all the cells which contain data.
        When Click the menu 'Data -) Filter -) Standard Filter'
        Then Pop up 'Standard Filter' dialog
        When Set 'Field name is Number' ; 'Condition is = ' and 'Value is 1' then click 'OK' button
        Then Selected values should be displayed correctly.
        When Check main menu 'Edit -) Fill -) Sequence'
        Then The menu should be disabled.
        When Change the Value '1' to '2', then using mouse drag to do auto fill, make sure that cover cell of the second row
        Then it will use copy mode , the cell of the second row is also changed to '2'
        When Instant filter Column 'Number' ,make sure that display all the data
        Then all the values should be displayed, and 'Number = 3' should not be changed.
        When Check main menu 'Edit -) Fill -) Sequence'
        Then The menu should be enabled.
        When Undo and Redo several times
        Then Undo and Redo work well
