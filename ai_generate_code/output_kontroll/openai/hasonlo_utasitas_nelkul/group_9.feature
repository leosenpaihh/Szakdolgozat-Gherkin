# Csoport: 9
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-106_PureText-Blink.html
# Teszt: AOOTest-170_PureText-Outline_Effect.html
# Teszt: AOOTest-109_PureText-Emphasis.html
# Teszt: AOOTest-168_PureText-Hidden.html
# Teszt: AOOTest-171_PureText-Position.html
# Teszt: AOOTest-172_PureText-Relief_Effect.html
# Teszt: AOOTest-174_PureText-Shadow.html
# Teszt: AOOTest-175_PureText-Font_Size.html

Feature: Text Effects in AOO

  Background:
    Given I open AOO

  Scenario: Test text blink effect
    When I create a new writer document
    Then the document should be created successfully
    When I insert some text and set blink effect for the text
    Then the setting should be successful
    When I save to odt, close and reopen to check the blink effect
    Then it should be the same as the previous step
    When I save to doc, close and reopen to check the text blink effect
    Then it should be the same as the previous step
    When I close AOO
    Then it should close successfully

  Scenario: Test pure text outline effect
    When I create a new writer document
    Then the document should be created successfully
    When I input some text and set outline effect
    Then the setting should be successful
    When I save to odt, close and reopen to check the text outline effect
    Then it should be the same as the previous step
    When I save to doc, close and reopen to check the text outline effect
    Then it should be the same as the previous step
    When I close AOO
    Then it should close successfully

  Scenario: Test pure text emphasis effect
    When I create a new text document
    Then the document should be created successfully
    When I insert some text and set emphasis effect as ACCENT_ABOVE
    Then the setting should be successful
    When I repeat the previous step for 8 times and set emphasis effect as ACCENT_BELOW, CIRCLE_ABOVE, CIRCLE_BELOW, DISK_ABOVE
    Then the setting should be successful
    When I save to odt, close and reopen to check the emphasis effect
    Then it should be the same as the previous steps
    When I save to doc, close and reopen to check the emphasis effect
    Then it should be the same as the previous steps
    When I close AOO

  Scenario: Test text hidden effect
    When I create a new writer document
    Then the document should be created successfully
    When I input some text and set hidden effect for the text
    Then the setting should be successful
    When I save to odt, close and reopen to check the hidden effect
    Then it should be the same as the previous step
    When I save to doc, close and reopen to check the hidden effect
    Then it should be the same as the previous step
    When I close AOO
    Then it should close successfully

  Scenario: Test pure text position
    When I create a new writer document
    Then the document should be created successfully
    When I input some text and set position as superscript
    Then the setting should be successful
    When I repeat the previous step for 2 times and set pure text position as subscript, normal
    Then the setting should be successful
    When I save to odt, close and reopen to check the pure text position
    Then it should be the same as the previous steps
    When I save to doc, close and reopen to check the pure text position
    Then it should be the same as the previous steps
    When I close AOO
    Then it should close successfully

  Scenario: Test pure text relief effect
    When I create a new writer document
    Then the document should be created successfully
    When I input some text and set relief effect
    Then the setting should be successful
    When I save to odt, close and reopen to check the pure text relief effect
    Then it should be the same as the previous step
    When I save to doc, close and reopen to check the pure text relief effect
    Then it should be the same as the previous step
    When I close AOO
    Then it should close successfully

  Scenario: Test pure text shadow
    When I create a new writer document
    Then the document should be created successfully
    When I input some text and set shadow
    Then the setting should be successful
    When I save to odt, close and reopen to check the shadow setting
    Then it should be the same as the previous step
    When I save to doc, close and reopen to check the shadow setting
    Then it should be the same as the previous step
    When I close AOO
    Then it should close successfully

  Scenario: Test font size
    When I create a new writer document
    Then the document should be created successfully
    When I input some text and set font size for the text
    Then the setting should be successful
    When I save to odt, close and reopen to check the font size
    Then it should be the same as the previous step
    When I save to doc, close and reopen to check the font size
    Then it should be the same as the previous step
    When I close AOO
    Then it should close successfully
