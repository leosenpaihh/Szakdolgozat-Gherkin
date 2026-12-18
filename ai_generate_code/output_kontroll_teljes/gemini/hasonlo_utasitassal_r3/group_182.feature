# Csoport: 182
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-166_PureText-Locale.html
# Teszt: AOOTest-169_PureText-Hyperlink.html

Feature: Document format compatibility and persistence

Background:
Given AOO is open

Scenario Outline: Verify document format preservation and content integrity
Given I create a new writer document
When I save the document as <format>, close, and reopen it
Then the document content should be <expectation>
And I close AOO

Examples:
| format | expectation |
| odt | same with default setting |
| doc | same with default setting |

Scenario Outline: Verify hyperlink and locale persistence across formats
Given I create a new writer document
When I save the document as <format>, close, and reopen it
Then the <attribute> should be <value>
And I close AOO

Examples:
| format | attribute | value |
| odt | locale | default launge:en |
| doc | locale | default language:en |
