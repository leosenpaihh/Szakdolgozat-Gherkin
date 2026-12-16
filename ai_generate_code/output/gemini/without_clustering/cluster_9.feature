# Cluster: 9
# AI: GEMINI
# Tesztesetek száma: 8

# Source: AOOTest-106_PureText-Blink.html
Feature: Test text blink effect in AOO Writer

  Background:
    Given Open AOO
    And new a writer document

  Scenario: Test text blink effect
    When insert some text and set blink effect fot text
    Then setting successfully
    And save to odt,close and reopen to check to text blink effect
    And same with step 2
    And save to doc,close and reopen to check text blink effect
    And same with step 2
    And close AOO
    Then close successfully

# Source: AOOTest-170_PureText-Outline_Effect.html
Feature: Pure Text Outline Effect

  Background:
    Given open AOO

  Scenario Outline: Test set pure text outline effect
    Given new a writer document
    When iinput some text and set outline effect
    Then save to <format>, close and reopen to check the text outline effect
    And close AOO

    Examples:
      | format |
      | odt    |
      | doc    |

# Source: AOOTest-109_PureText-Emphasis.html
Feature: Pure Text Emphasis Effect

  Background:
    Given Open AOO
    And new a text document

  Scenario Outline: Test set pure text emphasis effect
    When insert some text and set emphasis effect as <effect>
    Then setting successfully

    Examples:
      | effect |
      | ACCENT_ABOVE |
      | ACCENT_BELOW |
      | CIRCLE_ABOVE |
      | CIRCLE_BELOW |
      | DISK_ABOVE |
      | DISK_BELOW |
      | SQUARE_ABOVE |
      | SQUARE_BELOW |

  Scenario: Verify emphasis effect after saving to ODT
    When save to odt, close and reopen to check the emphasis effect
    Then same with setting in step 2&3

  Scenario: Verify emphasis effect after saving to DOC
    When save to doc, close and reopen to check the emphasis effect
    Then same with setting in step 2&3
    And close AOO

# Source: AOOTest-168_PureText-Hidden.html
Feature: AOOTest-168 Pure Text Hidden

  Background:
    Given I open AOO

  Scenario: Test set text hidden
    Given I create a new writer document
    When I input some text and set hidden effect for the text
    Then the setting is successful
    And I save to odt, close and reopen to check the hidden effect
    And the result is the same with setting
    And I save to doc, close and reopen to check the hidden effect
    And the result is the same with setting
    And I close AOO

# Source: AOOTest-171_PureText-Position.html
Feature: Pure Text Position

Background:
Given open AOO

Scenario: Test set pure text position
Given new a writer document
When input some text and set position as superscript
And repeat step 2 for 2 times and setting pure text position as subscript normal
Then save to odt close and reopen to check the pure text position
And save to doc close and reopen to check the pure text position
And close AOO

# Source: AOOTest-172_PureText-Relief_Effect.html
Feature: Test pure text relief effect

Background:
Given open AOO

Scenario Outline: Check pure text relief effect
Given new a writer document
And input some text, and set relief effect
When <action>
Then <result>
And close AOO

Examples:
| action | result |
| save to odt, close and reopen to check the pure text relief effect | same with setting in step 2 |
| save to doc, close and reopen to check the pure text relief effect | same with setting in step 2 |

# Source: AOOTest-174_PureText-Shadow.html
Feature: Pure text shadow verification

  Background:
    Given I open AOO
    And I create a new writer document

  Scenario: Test set pure text shadow
    When I input some text and set shadow
    Then the setting should be applied successfully
    And I save to odt and close and reopen to check the shadow setting
    Then the shadow setting should be the same as the original setting
    And I save to doc and close and reopen to check the shadow setting
    Then the shadow setting should be the same as the original setting
    And I close AOO

# Source: AOOTest-175_PureText-Font_Size.html
Feature: Pure Text Font Size Verification

  Background:
    Given I open AOO

  Scenario: Verify font size persists across file formats
    Given I create a new writer document
    When I input text and set the font size
    Then the font size setting should be successful
    And I save to odt, close and reopen the document
    Then the font size should be the same as the setting
    And I save to doc, close and reopen the document
    Then the font size should be the same as the setting
    And I close AOO

