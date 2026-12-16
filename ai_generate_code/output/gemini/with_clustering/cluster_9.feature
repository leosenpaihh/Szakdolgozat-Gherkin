# Cluster: 9
# AI: GEMINI
# Tesztesetek száma: 8

Feature: Pure Text Formatting Persistence

  Background:
    Given Open AOO
    And A new writer document is created

  Scenario Outline: Verify text formatting persistence in document files
    When I input some text and set the <effect>
    And I save the document to "odt", close it, and reopen it to verify the <effect>
    And I save the document to "doc", close it, and reopen it to verify the <effect>
    Then Close AOO successfully

    Examples:
      | effect          |
      | blink effect    |
      | outline effect  |
      | hidden effect   |
      | relief effect   |
      | shadow setting  |
      | font size       |

  Scenario: Verify text emphasis effect persistence
    When I input some text and set emphasis effect as "ACCENT_ABOVE"
    And I set emphasis effect as "ACCENT_BELOW", "CIRCLE_ABOVE", "CIRCLE_BELOW", "DISK_ABOVE"
    And I save the document to "odt", close it, and reopen it to verify the emphasis effect
    And I save the document to "doc", close it, and reopen it to verify the emphasis effect
    Then Close AOO successfully

  Scenario: Verify text position persistence
    When I input some text and set position as "superscript"
    And I set position as "subscript", "normal"
    And I save the document to "odt", close it, and reopen it to verify the pure text position
    And I save the document to "doc", close it, and reopen it to verify the pure text position
    Then Close AOO successfully