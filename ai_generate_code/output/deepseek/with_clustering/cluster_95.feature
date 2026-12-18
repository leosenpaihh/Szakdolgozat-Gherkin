# Cluster: 95
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Validity cell range selection

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully

  Scenario Outline: Select cell range via mouse drag in Validity dialog
    When the user clicks 'Data->Validity...'
    Then the 'Validity' dialog pops up
    When the user switches to the 'Criteria' tab and selects 'Cell range' from 'Allow'
    And the user puts mouse focus into the 'Value' edit
    Then the Validity-Reference dialog should be presented as a modeless dialog
    When the user clicks outside the dialog, presses the mouse left button, and drags over the target cell range "<first_range>"
    Then the hover indicator shows as a red solid line
    When the user releases the mouse left button to complete the selection
    Then the hover indicator shows as a blue solid line
    And the user switches back to the 'Validity' dialog and clicks 'OK'
    Then a message box pops up

    Examples:
      | first_range        |
      | $A.$C$12:$E$15     |

  Scenario Outline: Select multiple cell ranges via mouse drag in Validity dialog
    When the user clicks 'Data->Validity...'
    Then the 'Validity' dialog pops up
    When the user switches to the 'Criteria' tab and selects 'Cell range' from 'Allow'
    And the user puts mouse focus into the 'Value' field
    Then the Validity-Reference dialog should be presented as a modeless dialog
    When the user clicks outside the dialog, presses the mouse left button, and drags over the target cell range "<first_range>"
    Then the hover indicator shows as a red solid line
    When the user releases the mouse left button to complete the selection
    Then the hover indicator shows as a blue solid line
    When the user keeps the mouse cursor outside the 'Validity' dialog, presses the mouse left button, and drags over another cell range "<second_range>"
    Then the hover indicator shows as a red solid line
    When the user releases the mouse left button to complete the selection
    Then the hover indicator shows as a blue solid line

    Examples:
      | first_range    | second_range       |
      | $A.$C$12:$E$15 | $A.$H$8:$I$11      |