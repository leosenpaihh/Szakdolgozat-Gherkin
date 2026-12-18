# Cluster: 164
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 164
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-72_TOCSettings.html
Feature: Verify TOC settings compatibility between AOO and MS Word 2003

Background:
Given I have downloaded the sample TOC files locally

Scenario Outline: Verify TOC consistency across formats and applications
Given I start AOO and open sample file "<filename>"
Then the sample file opens successfully
And the TOC in the first page matches the appearance in MS Word 2003
When I save the file as "<format>"
Then the save operation is successful
And I close the saved file
And I reopen the saved file in AOO
Then the TOC in AOO matches the appearance in MS Word 2003
But if the format is "DOC" I reopen the saved file in MS Word 2003 and the TOC displays correctly

Examples:
| filename | format |
| TOCSettings-1.doc | DOC |
| TOCSettings-1.doc | ODT |

