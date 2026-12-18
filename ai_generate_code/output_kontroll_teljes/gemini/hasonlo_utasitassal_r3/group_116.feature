# Csoport: 116
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-98_Table-Alignment_and_Margin_with_Page.html
# Teszt: AOOTest-97_Table-Shadow.html

Feature: Table properties preservation in OpenOffice Writer

Background:
Given AOO is opened
And a new writer document is created

Scenario Outline: Set and verify table alignment and margin properties
When I insert a table and set table alignment to <alignment> with spacing <spacing>
Then the table alignment and spacing should be set successfully
And after saving to ODT, closing, and reopening the document, the table properties remain unchanged
And I close AOO

Examples:
| alignment | spacing |
| manual | left, right, above, below |
| automatic | N/A |
| center | N/A |
| left | N/A |
| right | N/A |
| from left | N/A |

Scenario Outline: Set and verify table shadow properties
When I insert a table and set shadow width, color, and location to <location>
Then the table shadow settings should be set successfully
And after saving to ODT, closing, and reopening the document, the table shadow settings remain unchanged
And I close AOO

Examples:
| location |
| bottom right |
| bottom left |
| top right |
| top left |
| none |
