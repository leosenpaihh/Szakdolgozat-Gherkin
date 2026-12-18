# Cluster: 93
# AI: GEMINI
# Tesztesetek száma: 3

Feature: Table of Contents management

Background:
Given I have a new text document

Scenario Outline: Manage Table of Contents protection and levels
Given I input <paragraphs> paragraphs
And I apply Heading 1 to 10 styles to the paragraphs
When I insert a Table of Contents with title "<title>" and "Protected against manual changes" unchecked
Then the Table of Contents is inserted with 10 levels
When I edit the Table of Contents and set "Protected against manual changes" checked and "Evaluate to level" to <level>
Then I cannot modify the Table of Contents content

Examples:
| paragraphs | title | level |
| 10 | TOC Title | 5 |

Scenario: Filter Table of Contents by Index marks
Given I input 3 paragraphs
And I create index entries for the paragraphs using Insert Indexes and Tables Entries
When I insert a Table of Contents with "Index marks" unchecked
Then the Table of Contents is inserted and the 3 paragraphs are not included
When I edit the Table of Contents and check "Index marks"
Then the Table of Contents is inserted and the 3 paragraphs are included

Scenario: Filter Table of Contents by Outline
Given I input 3 paragraphs
And I apply Heading 1 to 3 styles to the paragraphs
When I insert a Table of Contents with "Outline" unchecked
Then the Table of Contents is inserted and the 3 paragraphs are not included
When I edit the Table of Contents and check "Outline"
Then the Table of Contents is inserted and the 3 paragraphs are included