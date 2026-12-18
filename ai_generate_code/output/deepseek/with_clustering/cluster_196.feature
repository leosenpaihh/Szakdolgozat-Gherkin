# Cluster: 196
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Table formatting tests

  Scenario: Set table content vertical alignment
    Given AOO is open
    When I create a new text document
    Then the new document is created successfully
    When I insert a table and set table content vertical alignment as bottom
    Then the setting is applied successfully
    When I repeat the previous step twice and set table content vertical alignment as center and top
    Then the settings are applied successfully
    When I save to odt, close and reopen the document to check the table vertical alignment
    Then the table vertical alignment is the same as in step 2 and 3
    When I save to doc, close and reopen the document to check the table vertical alignment
    Then the table vertical alignment is the same as in step 2 and 3
    When I close AOO
    Then AOO is closed successfully

  Scenario: Set table background with graphic
    Given AOO is open
    When I create a new writer document
    Then the new document is created successfully
    When I insert a table and set a table background with graphic and set graphic location type as position_left bottom
    Then the setting is applied successfully
    When I repeat the previous step 10 times and change graphic location as position_left middle, position_left top, position_middle middle, position_middle top, position_middle bottom, position_right top, position_right middle, position_right bottom, area, title every time
    Then the settings are applied successfully
    When I save to odt, close and reopen the document to check the 11 tables background graphic setting
    Then the tables background graphic setting is the same as in step 3
    When I close AOO
    Then AOO is closed successfully