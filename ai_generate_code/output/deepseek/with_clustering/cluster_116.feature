# Cluster: 116
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Table formatting settings in Writer

  Background:
    Given AOO is open

  Scenario Outline: Set table alignment and margin with page
    Given a new writer document is created successfully
    When I insert a table and set table alignment as "<alignment>" and set left, right, below, and above spacing to page
    And I repeat the table alignment setting for 5 times with table alignment as "<auto_alignment>"
    And I save to odt, close and reopen the document
    Then the table alignment and spacing to margin is the same as the setting
    And I close AOO successfully
    Examples:
      | alignment | auto_alignment |
      | manual    | automatic      |
      | left      | center         |
      | right     | left           |
      | below     | right          |
      | above     | from left      |

  Scenario Outline: Set table shadow
    Given a new writer document is created successfully
    When I insert a table and set table shadow with shadow width, shadow color, and shadow location as "<shadow_location>"
    And I repeat the shadow setting for 4 times with shadow location as "<repeat_shadow_location>"
    And I save to odt, close and reopen the document
    Then the table shadow setting is the same as the setting
    And I close AOO successfully
    Examples:
      | shadow_location | repeat_shadow_location |
      | bottom right    | bottom left            |
      | bottom right    | top right              |
      | bottom right    | top left               |
      | bottom right    | none                   |