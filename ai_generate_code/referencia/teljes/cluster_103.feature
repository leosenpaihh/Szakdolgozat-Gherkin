# Cluster: 103
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 103

# Source: AOOTest-686_Calculating_Across_Tables.html
    Scenario: AOOTest-686 Calculating Across Tables
        Given New a SW
        When Insert two tables, and type numbers in a few cells in both tables.
        Then insert successfully
        When Place your cursor in an empty cell in one of the tables.
        When Press F2.
        When In the Formula Bar, enter the function that you want to perform, for example, =SUM.
        When Click in a cell containing a number, press the plus sign (+), and then click in a different cell containing a number.
        When Press Enter.
        Then The result should be correctly
