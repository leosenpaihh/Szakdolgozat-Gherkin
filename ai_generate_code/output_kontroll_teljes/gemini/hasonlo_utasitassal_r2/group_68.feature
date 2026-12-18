# Csoport: 68
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-177_PureText-StrikeThrough.html
# Teszt: AOOTest-176_PureText-Spacing.html
# Teszt: AOOTest-179_PureText-Underline.html

Feature: Text Formatting Persistence in AOO Writer

Background:
Given AOO is open
And a new writer document is created

Scenario Outline: Verify text formatting persistence after saving and reopening
Given I input text and set the <format_type> to <style_value>
When I save the document as <format_extension>
And I close and reopen the document
Then the <format_type> should remain <style_value>
And I close AOO

Examples:
| format_type    | style_value | format_extension |
| strikethrough  | BOLD        | odt              |
| strikethrough  | DONTKNOW    | odt              |
| strikethrough  | DOUBLE      | odt              |
| strikethrough  | NONE        | odt              |
| strikethrough  | SINGLE      | odt              |
| strikethrough  | SLASH       | odt              |
| strikethrough  | X           | odt              |
| strikethrough  | BOLD        | doc              |
| strikethrough  | DONTKNOW    | doc              |
| strikethrough  | DOUBLE      | doc              |
| strikethrough  | NONE        | doc              |
| strikethrough  | SINGLE      | doc              |
| strikethrough  | SLASH       | doc              |
| strikethrough  | X           | doc              |
| spacing        | condensed   | odt              |
| spacing        | expanded    | odt              |
| spacing        | normal      | odt              |
| spacing        | condensed   | doc              |
| spacing        | expanded    | doc              |
| spacing        | normal      | doc              |
| underline      | DOUBLE      | odt              |
| underline      | WAVE        | odt              |
| underline      | SMALLWAVE   | odt              |
| underline      | SINGLE      | odt              |
| underline      | NONE        | odt              |
| underline      | LONGDASH    | odt              |
| underline      | DOUBLEWAVE  | odt              |
| underline      | DOUBLE      | doc              |
| underline      | WAVE        | doc              |
| underline      | SMALLWAVE   | doc              |
| underline      | SINGLE      | doc              |
| underline      | NONE        | doc              |
| underline      | LONGDASH    | doc              |
| underline      | DOUBLEWAVE  | doc              |
