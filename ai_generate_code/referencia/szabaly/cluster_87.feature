# Cluster: 87
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 87

# Source: AOOTest-326_Verify_function_and_Check_menu_Auto_Fill_-_Standard_Filter.html
    Scenario: AOOTest-326 Verify function and Check menu Auto Fill - Standard Filter
        Given Select all the cells which contain data.
        When Click the menu 'Data -) Filter -) Standard Filter'
        When Set 'Field name is Number' ; 'Condition is = ' and 'Value is 1' then click 'OK' button
        When Check main menu 'Edit -) Fill -) Sequence'
        When Change the Value '1' to '2', then using mouse drag to do auto fill, make sure that cover cell of the second row
        When Instant filter Column 'Number' ,make sure that display all the data
        When Check main menu 'Edit -) Fill -) Sequence'
        When Undo and Redo several times
        Then Undo and Redo work well
