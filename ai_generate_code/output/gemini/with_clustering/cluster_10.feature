# Cluster: 10
# AI: GEMINI
# Tesztesetek száma: 5

Feature: Table and Text Conversion

Background:
Given a new Text Document is open

Scenario Outline: Convert tables and text
Given a table exists <context>
When I perform action <action> to <target>
Then the <dialog> appears
And I choose an option to <operation>
And the <result> is successful
And the action is reversible via Undo/Redo

Examples:
| context | action | target | dialog | operation | result |
| inner table | Convert | Table to Text | Table to Text | separate text | Table to Text |
| standard table | Convert | Table to Text | Table to Text | separate text | Table to Text |
| standard text | Convert | Text to Table | Text to Table | separate text | Text to Table |
| standard table | Convert | Table to Text | Table to Text | separate text | Table to Text |
| inner table text | Convert | Text to Table | Text to Table | separate text | Text to Table |