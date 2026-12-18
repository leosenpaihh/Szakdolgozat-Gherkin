# Cluster: 71
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 71

# Source: AOOTest-395_Data_-_Validity_Time_00041.html
    Scenario: AOOTest-395 Data - Validity Time 00041
        Given Select the cells for which you want to define a new validity rule.
        When Click 'Data -) Validity'.
        Then The 'Validity' dialog appears.
        When Click the 'Criteria' tab page.
        When Click the 'Allow' field and select 'Time' .
        When Click 'Data' combo box and select the item 'greater than or equal to'.
        When Input '8:00' value to 'Value' input field.
        When Click 'Input Help' tab page.
        Then The 'Input Help' page is selected.
        When Enter the title 'Time'.
        When Enter the text of the tip 'greater than or equal to 8:00'.
        When Click 'Show input help when cell is selected'.
        When Click 'Error Alert' tab page.
        When Click 'Action' combo box and select 'Warning'.(Select 'Warning' or 'Information' to display a dialog in which the entry can either be canceled (the cell value will be retained) or accepted (even if the new value violates the validity rule)).
        When Enter the title and the error message.
        When Click 'Show error message when invalid values are entered' check box.
        When Click 'OK' button.
        When Click another cell.
        When Click the cell that define validity rule.
        Then The title and the text of help is displayed in a yellow tip box.
        When Input '7:30' value in the cell.
        Then The 'Warning' message box appears.
        When Click the button 'OK'.
        Then The input is accepted.
        When Input '6:00' value in the cell.
        Then The 'Warning' message box appears.
        When Click the button 'Cancel'.
        Then The input is rejected.
        When Input '8:00' value in the cell.
        Then The input is accepted.

# Source: AOOTest-391_Data_-_Validity_-_Text_Length_00103.html
    Scenario: AOOTest-391 Data - Validity - Text Length 00103
        Given Select a cell between row 32001 and row 65536.
        When Click 'Data -) Validity'.
        Then The 'Validity' dialog appears.
        When Click the 'Criteria' tab page.
        Then The 'Criteria' page is selected.
        When Click the 'Allow' field and select the item 'Text Length'.
        When Click 'Data' combo box and select the item 'less than'.
        Then The 'Maximum' field appears.
        When Input '10' value to 'Value' input field.
        When Click 'Input Help' tab page.
        When Enter the title and the text of the tip.
        When Click 'Show input help when cell is selected'.
        When Click 'Error Alert' tab page.
        When Click 'Action' combo box and select 'Information'.
        Then Select 'Warning' or 'Information' to display a dialog in which the entry can either be canceled (the cell value will be retained) or accepted (even if the new value violates the validity rule).
        When Enter the title and the error message.
        When Click 'Show error message when invalid values are entered' check box.
        When Click 'OK' button.
        Then The title and the text of the help is displayed in a yellow tip box.
        When Click another cell.
        Then the tip disappear.
        When Click the cell that defines validity rule again.
        Then The title and the text of the help is displayed in a yellow tip box.
        When Input a string which length )10 into the cell.
        Then The 'Information' message box appears.
        When Click the button 'OK'.
        Then The input is accepted.
        When Input 'hijklmnopqrst' value in the cell.
        Then The 'Information' message box appears.
        When Click the button 'Cancel'.
        Then The input is canceled.
        When Input a string which length (10 into the same cell.
        Then The input is accepted.
        When Input a number '10' into the same cell.
        Then The input is accepted.
