# Csoport: 9
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-106_PureText-Blink.html
# Teszt: AOOTest-170_PureText-Outline_Effect.html
# Teszt: AOOTest-109_PureText-Emphasis.html
# Teszt: AOOTest-168_PureText-Hidden.html
# Teszt: AOOTest-171_PureText-Position.html
# Teszt: AOOTest-172_PureText-Relief_Effect.html
# Teszt: AOOTest-174_PureText-Shadow.html
# Teszt: AOOTest-175_PureText-Font_Size.html

Feature: OpenOffice Writer Text Effects Persistence

Background:
Given Open AOO is open

Scenario: AOOTest-106_PureText-Blink
Given I create a new writer document
When I insert some text and set blink effect for text
And I save to odt, close and reopen to check to text blink effect
And I save to doc, close and reopen to check text blink effect
Then I close AOO

Scenario: AOOTest-170_PureText-Outline_Effect
Given I create a new writer document
When I input some text and set outline effect
And I save to odt, close and reopen to check the text outline effect
And I save to doc, close and reopen to check the text outline effect
Then I close AOO

Scenario: AOOTest-109_PureText-Emphasis
Given I create a new text document
When I insert some text and set emphasis effect as ACCENT_ABOVE
And I repeat step 2 for 8 times, and set emphasis effect as ACCENT_BELOW, CIRCLE_ABOVE, CIRCLE_BELOW, DISK_ABOVE
And I save to odt, close and reopen to check the emphasis effect
And I save to doc, close and reopen to check the emphasis effect
Then I close AOO

Scenario: AOOTest-168_PureText-Hidden
Given I create a new writer document
When I input some text, and set hidden effect for the text
And I save to odt, close and reopen to check the hidden effect
And I save to doc, close and reopen to check the hidden effect
Then I close AOO

Scenario: AOOTest-171_PureText-Position
Given I create a new writer document
When I input some text, and set position as superscript
And I repeat step 2 for 2 times, and setting pure text position as subscript, normal
And I save to odt, close and reopen to check the pure text position
And I save to doc, close and reopen to check the pure text position
Then I close AOO

Scenario: AOOTest-172_PureText-Relief_Effect
Given I create a new writer document
When I input some text, and set relief effect
And I save to odt, close and reopen to check the pure text relief effect
And I save to doc, close and reopen to check the pure text relief effect
Then I close AOO

Scenario: AOOTest-174_PureText-Shadow
Given I create a new writer document
When I input some text, and set shadow
And I save to odt, close and reopen to check the shadow setting
And I save to doc, close and reopen to check the shadow setting
Then I close AOO

Scenario: AOOTest-175_PureText-Font_Size
Given I create a new writer document
When I input some text, and set font size for the text
And I save to odt, close and reopen to check the font size
And I save to doc, close and reopen to check the font size
Then I close AOO
