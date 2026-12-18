# Csoport: 182
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-166_PureText-Locale.html
# Teszt: AOOTest-169_PureText-Hyperlink.html

Feature: AOO Pure Text and Hyperlink Verification

Background:
Given AOO is open

Scenario: AOOTest-166 PureText Locale
Given a new writer document
When I save to odt, close and reopen to check the locale
Then the setting should be same with default setting
And I save to doc, close and reopen to check the locale
Then the setting should be same with default setting
And close AOO successfully

Scenario: AOOTest-169 PureText Hyperlink
Given a new writer document
When I save to odt, close and reopen to check the pure text hyperlink
Then the default language should be en
And I save to doc, close and reopen to check the pure text hyperlink
Then the default language should be en
And close AOO successfully
