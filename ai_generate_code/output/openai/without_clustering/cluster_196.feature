# Cluster: 196
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-103_Table-Table_Content_Vertical_Alignment.html
Feature: Table Content Vertical Alignment

  Background:
    Given the application is open

  Scenario: Set table content vertical alignment
    When I create a new text document
    Then the document should be created successfully

    When I insert a table and set table content vertical alignment as bottom
    Then the setting should be successful

    When I repeat the previous step for 2 times and set table content vertical alignment as center, top
    Then the setting should be successful

    When I save the document as ODT
    And I close and reopen the document
    Then the table vertical alignment should be the same as previously set

    When I save the document as DOC
    And I close and reopen the document
    Then the table vertical alignment should be the same as previously set

    When I close the application
    Then the application should close successfully

# Source: AOOTest-94_Table-Background_Graphic.html
Feature: Test setting table background with graphic

  Background:
    Given Open AOO

  Scenario: Save and check table background graphic
    When New a writer document
    Then new successfully
    And Insert a table, and set a table background with graphic, and set graphic location type as position_left bottom
    Then setting successfully
    And repeat step 2 for 10 times and change graphic location as position_left middle, position_left top, position_middle middle, position_middle top, position_middle bottom, position_right top, position_right middle, position_right bottom, area, title every time
    Then setting successfully
    When save to odt, close and reopen to check the 11 tables background graphic setting
    Then the tables background graphic setting is same with step 3
    And close AOO
    Then close successfully

