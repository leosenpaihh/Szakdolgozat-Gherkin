# Cluster: 95
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Cell Range Selection in Validity Dialog

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully
    
  Scenario Outline: Select cell range in validity dialog
    When <action1>
    Then <result1>
    When <action2>
    Then <result2>
    When <action3>
    Then <result3>
    When <action4>
    Then <result4>
    When <action5>
    Then <result5>
    
  Examples:
    | action1                                                  | result1                                                |
    | Click 'Data-)Validity...'                               | 'Validity' dialog pop up.                             |
    | Switch to 'Criteria' tab, select 'Cell range' from 'Allow' then put mouse focus into 'Value' edit | The Validity-Reference Dialog should presentation as a modaless dialog. |
    | Click the cell ranges outside the dialog, press mouse left button, and drag mouse slips over the target cell range (eg: “$A.$C$12:$E$15”) | Hover indicate show as the red solid line             |
    | Release mouse left button when complete the selection of the target cell range. | Hover indicate show as the blue solid line            |
    | Switch back to 'Validity' dialog, and then click 'OK' button in the dialog  | Msgbox pop up                                         |
    
  Examples:
    | action1                                                  | result1                                                |
    | Click 'Data-)Validity...'                               | 'Validity' dialog pop up.                             |
    | Switch to 'Criteria' tab, select 'Cell range' from 'Allow' then put mouse focus into 'Value' Field | The Validity-Reference Dialog should presentation as a modeless dialog. |
    | Click the cell ranges outside the dialog, press mouse left button, and drag mouse slips over the target cell range (eg: “$A.$C$12:$E$15”) | Hover indicate show as the red solid line             |
    | Release mouse left button when complete the selection of the target cell. | Hover indicate show as the blue solid line            |
    | Keeping mouse cursor outside the 'Validity' dialog, press mouse left button, and drag mouse slips over other cell range (eg: “$A.$H$8:$I$11”) | Hover indicate show as the red solid line             |
    | Release mouse left button when complete the selection of the target cell. | Hover indicate show as the blue solid line            |