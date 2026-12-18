# Cluster: 198
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Input Field Cursor Traveling and Interaction

Background:
Given the AOO Writer is started successfully

Scenario Outline: Interact with Input Fields
Given a new field is created using <field_type>
And the text is entered in the text area
Then cursor traveling is possible at the beginning of the Input Field
And the cursor can be placed behind the Input Field to insert text
And similar cursor traveling is possible at the end of the Input Field
When the cursor is inside the Input Field
Then the Input Field is indicated by a bounding rectangle

Examples:
| field_type |
| Input field |
| User variable |