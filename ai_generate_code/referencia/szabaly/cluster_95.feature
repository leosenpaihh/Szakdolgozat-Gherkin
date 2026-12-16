# Cluster: 95
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 95

# Source: AOOTest-403_FunctionSelect_multiple_cell_range_00090.html
    Scenario: AOOTest-403 FunctionSelect multiple cell range 00090
        Given Launch application
        When New a SC document.
        When Click 'Data-)Validity...'.
        When Switch to 'Criteria' tab,select 'Cell range' from 'Allow' then put mouse focus into 'Value' edit
        When Click the cell ranges outside the dialog,press mouse left button, and drag mouse slips over the target cell range(eg:“$A.$C$12:$E$15” )
        When Release mouse left button when complete the selection of the target cell range.
        When Switch back to 'Validity' dialog,and then click 'OK' button in the dialog
        Then Msgbox pop up

# Source: AOOTest-404_FunctionUse_mouse_pick_up_date_area_00091.html
    Scenario: AOOTest-404 FunctionUse mouse pick up date area 00091
        Given Launch application
        When New a SC document.
        When Click 'Data-)Validity...'.
        When Switch to 'Criteria' tab,select 'Cell range' from 'Allow' then put mouse focus into 'Value' Field
        When Click the cell ranges outside the dialog,press mouse left button, and drag mouse slips over the target cell range(eg:“$A.$C$12:$E$15” )
        When Release mouse left button when complete the selection of the target cell.
        When Keeping mouse cursor outside the 'Validity' dialog, press mouse left button, and drag mouse slips over other cell range(eg:“$A.$H$8:$I$11” )
        When Release mouse left button when complete the selection of the target cell.
        Then Hover indicate show as the blue solid line
