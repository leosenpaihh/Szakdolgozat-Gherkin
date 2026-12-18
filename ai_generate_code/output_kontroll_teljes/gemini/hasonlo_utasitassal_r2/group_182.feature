# Csoport: 182
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-166_PureText-Locale.html
# Teszt: AOOTest-169_PureText-Hyperlink.html

Feature: Document compatibility and persistence testing

Background:
Given AOO is open

Scenario Outline: Verify document format persistence
Given I create a new writer document
When I save the document as <format>, close, and reopen it
Then the document content remains consistent with the default settings
And I close AOO

Examples:
| format |
| odt    |
| doc    |

Scenario Outline: Verify hyperlink and locale persistence
Given I create a new writer document
When I perform <action>
Then the document displays <result>
And I close AOO

Examples:
| action                                                      | result             |
| save to odt,close and reopen to check the pure text hyperlink | default launge:en  |
| save to doc,close and reopen to check the pure text hyperlink | default language:en |
