# Cluster: 95
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-403_FunctionSelect_multiple_cell_range_00090.html
Feature: Function Select Multiple Cell Range

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully

  Scenario: Selecting multiple cell range
    When the user clicks on "Data-)Validity..."
    Then the "Validity" dialog should pop up
    When the user switches to the "Criteria" tab, selects "Cell range" from "Allow", and puts mouse focus into "Value" edit
    Then the Validity-Reference Dialog should present as a modaless dialog
    When the user clicks on the cell ranges outside the dialog, presses the mouse left button, and drags the mouse over the target cell range "$A.$C$12:$E$15"
    Then the hover indication should show as a red solid line
    When the user releases the mouse left button after completing the selection of the target cell range
    Then the hover indication should show as a blue solid line
    When the user switches back to the "Validity" dialog and clicks the "OK" button in the dialog
    Then a msgbox should pop up

    Examples:
      | Importance  |
      | Manual      |

# Source: AOOTest-404_FunctionUse_mouse_pick_up_date_area_00091.html
Feature: Mouse Pick Up Date Area Functionality

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully

  Scenario: Validity dialog interactions
    When I click 'Data-)Validity...'
    Then the 'Validity' dialog should pop up

    When I switch to the 'Criteria' tab
    And I select 'Cell range' from 'Allow'
    And I put mouse focus into 'Value' Field
    Then the Validity-Reference Dialog should present as a modeless dialog

    When I click the cell ranges outside the dialog
    And I press the mouse left button and drag mouse slips over the target cell range "$A.$C$12:$E$15"
    Then the hover indicate shows as the red solid line

    When I release the mouse left button when complete the selection of the target cell
    Then the hover indicate shows as the blue solid line

    When I keep the mouse cursor outside the 'Validity' dialog
    And I press the mouse left button and drag mouse slips over the other cell range "$A.$H$8:$I$11"
    Then the hover indicate shows as the red solid line

    When I release the mouse left button when complete the selection of the target cell
    Then the hover indicate shows as the blue solid line

    Then the importance is noted as 'Manual'

