# Cluster: 119
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Text Input Field Microsoft Word Binary Filter

Background:
Given AOO Writer is started successfully

Scenario Outline: Verify Input Field behavior and export to MS Office
Given I create a new field via Create->Field->Others
And I select the Type as "Input field"
And I provide the help tip text as "<HelpText>"
And I click Insert and OK
Then the reference should be inserted in the frame successfully
When I save the document as a .doc file
And I open the document in MS Office
Then the Input Field should be exported as a "<ExpectedFieldType>"

Examples:
| HelpText | ExpectedFieldType |
|          | FORMTEXT field    |
| Tip text | FILLIN field      |