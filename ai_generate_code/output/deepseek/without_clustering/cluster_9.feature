# Cluster: 9
# AI: DEEPSEEK
# Tesztesetek száma: 8

# Source: AOOTest-106_PureText-Blink.html
Feature: PureText Blink effect

  Scenario: Verify text blink effect in Writer document saved as ODT and DOC
    Given Open AOO
    When new a writer document
    Then new successfully
    When insert some text and set blink effect fot text
    Then setting successfully
    When save to odt,close and reopen to check to text blink effect
    Then same with step 2
    When save to doc,close and reopen to check text blink effect
    Then same with step 2
    When close AOO
    Then close successfully

# Source: AOOTest-170_PureText-Outline_Effect.html
Feature: Pure Text Outline Effect

  Scenario: Verify pure text outline effect in Writer document
    Given AOO is open
    When I create a new Writer document
    Then a new document is created successfully
    When I input some text and set outline effect
    Then the outline effect is set successfully
    When I save to odt, close and reopen to check the text outline effect
    Then the text outline effect is the same as in step 2
    When I save to doc, close and reopen to check the text outline effect
    Then the text outline effect is the same as in step 2
    When I close AOO
    Then AOO closes successfully

# Source: AOOTest-109_PureText-Emphasis.html
Feature: Pure Text Emphasis Effect

Scenario: Test set pure text emphasis effect and verify after saving
Given Open AOO
When new a text document
Then new successfully
When insert some text and set emphasis effect as ACCENT_ABOVE
Then setting successfully
When repeat step 2 for 8 times,and set emphasis effect as ACCENT_BELOW,CIRCLE_ABOVE,CIRCLE_BELOW,DISK_ABOVE,
Then setting successfully
When save to odt,close and reopen to check the emphasis effect
Then same with setting in step 2&3
When save to doc,close and reopen to check the emphasis effect
Then same with setting in step 2&3
When close AOO
Then

# Source: AOOTest-168_PureText-Hidden.html
Feature: Hidden text effect in Writer documents

  Scenario: Verify hidden text effect after saving and reopening in ODT and DOC formats
    Given open AOO
    When new a writer document
    Then new successfully
    When input some text, and set hidden effect for the text
    Then setting successfully
    When save to odt, close and reopen to check the hidden effect
    Then same with setting in step 2
    When save to doc, close and reopen to check the hidden effect
    Then same with setting in step 2
    When close AOO
    Then close successfully

# Source: AOOTest-171_PureText-Position.html
Feature: Test pure text position in writer document

Scenario: Verify pure text position settings are preserved after saving and reopening
Given AOO is open
When I create a new writer document
Then the new document is created successfully
When I input some text and set position as superscript
Then the position setting is successful
When I repeat the text input and position setting 2 times and set pure text position as subscript and normal
Then the position setting is successful
When I save to odt, close and reopen to check the pure text position
Then the position is the same as setting in previous steps
When I save to doc, close and reopen to check the pure text position
Then the position is the same as setting in previous steps
When I close AOO
Then AOO closes successfully

# Source: AOOTest-172_PureText-Relief_Effect.html
Feature: Pure Text Relief Effect

  Scenario: Test pure text relief effect
    Given open AOO
    When new a writer document
    Then new successfully
    When input some text,and set relief effect
    Then setting successfully
    When save to odt,close and reopen to check the pure text relief effect
    Then same with setting in step 2
    When save to doc,close and reopen to check the pure text relief effect
    Then same with setting in step 2
    When close AOO
    Then close successully

# Source: AOOTest-174_PureText-Shadow.html
Feature: Pure text shadow settings

  Scenario: Test pure text shadow in a writer document
    Given open AOO
    When new a writer document
    Then new successfully
    When input some text, and set shadow
    Then setting successfully
    When save to odt, close and reopen to check the shadow setting
    Then same with setting in step2
    When save to doc, close and reopen to check the shadow setting
    Then same with setting in step 2
    When close AOO
    Then close successfully

# Source: AOOTest-175_PureText-Font_Size.html
Feature: Font Size Setting Test

  Scenario: Test setting font size and saving to ODT and DOC formats
    Given open AOO
    When new a writer document
    Then new successfully
    When input some text,and set font size for the text
    Then setting successfully
    When save to odt,close and reopen to check the font size
    Then same with setting in step 2
    When save to doc,close and reopen to check the font size
    Then same with setting in step 2
    When close AOO
    Then close successfully

