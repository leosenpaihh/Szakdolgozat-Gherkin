# Csoport: 119
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-2047_Text_Input_Field-Microsoft_Word_binary_filter_2.html
# Teszt: AOOTest-2040_Text_Input_Field-Microsoft_Word_binary_filter.html

Feature: Text Input Field Microsoft Word Binary Filter

Background:
Given AOO Writer is started successfully

Scenario Outline: Verify Input Field behavior and export to Microsoft Word
Given a new field is created via "Create->Field->Others..."
And the user performs the following configuration: <configuration>
Then the reference is inserted in the frame successfully
When the document is saved as a .doc file and opened in MS Office
Then Input Fields are exported as Microsoft Word FORMTEXT fields
But if the Input Field has help text or tooltip text filled, imported Microsoft Word FILLIN fields are exported as Microsoft Word FILLIN fields

Examples:
| configuration |
| Default Input Field |
| Select "Input field" in the Type list area, type the help tip text, click Insert button, and click OK button |
