# Csoport: 9
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-106_PureText-Blink.html
# Teszt: AOOTest-170_PureText-Outline_Effect.html
# Teszt: AOOTest-109_PureText-Emphasis.html
# Teszt: AOOTest-168_PureText-Hidden.html
# Teszt: AOOTest-171_PureText-Position.html
# Teszt: AOOTest-172_PureText-Relief_Effect.html
# Teszt: AOOTest-174_PureText-Shadow.html
# Teszt: AOOTest-175_PureText-Font_Size.html

Feature: Pure Text Formatting Effects

Scenario: Set text blink effect and verify persistence
  Given open AOO
  When new a writer document
  Then new successfully
  When insert some text and set blink effect for text
  Then setting successfully
  When save to odt, close and reopen to check the text blink effect
  Then same with step 2
  When save to doc, close and reopen to check text blink effect
  Then same with step 2
  When close AOO
  Then close successfully

Scenario: Set pure text outline effect and verify persistence
  Given open AOO
  When new a writer document
  Then new successfully
  When input some text and set outline effect
  Then setting successfully
  When save to odt, close and reopen to check the text outline effect
  Then same with setting in step 2
  When save to doc, close and reopen to check the text outline effect
  Then same with setting in step 2
  When close AOO
  Then close successfully

Scenario: Set pure text emphasis effect and verify persistence
  Given open AOO
  When new a text document
  Then new successfully
  When insert some text and set emphasis effect as ACCENT_ABOVE
  Then setting successfully
  When repeat step 2 for 8 times and set emphasis effect as ACCENT_BELOW, CIRCLE_ABOVE, CIRCLE_BELOW, DISK_ABOVE
  Then setting successfully
  When save to odt, close and reopen to check the emphasis effect
  Then same with setting in step 2 and 3
  When save to doc, close and reopen to check the emphasis effect
  Then same with setting in step 2 and 3
  When close AOO
  Then close successfully

Scenario: Set text hidden effect and verify persistence
  Given open AOO
  When new a writer document
  Then new successfully
  When input some text and set hidden effect for the text
  Then setting successfully
  When save to odt, close and reopen to check the hidden effect
  Then same with setting in step 2
  When save to doc, close and reopen to check the hidden effect
  Then same with setting in step 2
  When close AOO
  Then close successfully

Scenario: Set pure text position and verify persistence
  Given open AOO
  When new a writer document
  Then new successfully
  When input some text and set position as superscript
  Then setting successfully
  When repeat step 2 for 2 times and set pure text position as subscript, normal
  Then setting successfully
  When save to odt, close and reopen to check the pure text position
  Then same with setting in step 2 and 3
  When save to doc, close and reopen to check the pure text position
  Then same with setting in step 2 and 3
  When close AOO
  Then close successfully

Scenario: Set pure text relief effect and verify persistence
  Given open AOO
  When new a writer document
  Then new successfully
  When input some text and set relief effect
  Then setting successfully
  When save to odt, close and reopen to check the pure text relief effect
  Then same with setting in step 2
  When save to doc, close and reopen to check the pure text relief effect
  Then same with setting in step 2
  When close AOO
  Then close successfully

Scenario: Set pure text shadow and verify persistence
  Given open AOO
  When new a writer document
  Then new successfully
  When input some text and set shadow
  Then setting successfully
  When save to odt, close and reopen to check the shadow setting
  Then same with setting in step 2
  When save to doc, close and reopen to check the shadow setting
  Then same with setting in step 2
  When close AOO
  Then close successfully

Scenario: Set font size and verify persistence
  Given open AOO
  When new a writer document
  Then new successfully
  When input some text and set font size for the text
  Then setting successfully
  When save to odt, close and reopen to check the font size
  Then same with setting in step 2
  When save to doc, close and reopen to check the font size
  Then same with setting in step 2
  When close AOO
  Then close successfully
