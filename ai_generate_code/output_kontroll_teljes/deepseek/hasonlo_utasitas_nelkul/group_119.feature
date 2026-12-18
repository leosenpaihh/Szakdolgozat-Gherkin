# Csoport: 119
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-2047_Text_Input_Field-Microsoft_Word_binary_filter_2.html
# Teszt: AOOTest-2040_Text_Input_Field-Microsoft_Word_binary_filter.html

Feature: Text Input Field Microsoft Word binary filter

Scenario: AOOTest-2047 Input Field export and import behavior
Given the user starts AOO Writer successfully
When the user creates a new field by "Create->Field->Others..."
Then the reference was inserted in Frame successfully
When the user saves as .doc file, opens and checks input field in MS Office
Then in general Input Fields will be exported as Microsoft Word FORMTEXT fields
When imported Microsoft Word FILLIN fields are saved as .doc file, opened and checked in MS Office
Then these will be exported as Microsoft Word FILLIN fields unless the Input Field's help text or tooltip text is filled

Scenario: AOOTest-2040 Input Field with help tip export and import behavior
Given the user starts AOO Writer successfully
When the user creates a new field by "Create->Field->Others...", switches to Functions Tab, selects "Input field" in the Type list area, types the text to display as a help tip when resting the mouse pointer over the field, clicks Insert button, and clicks OK button
Then the reference was inserted in Frame successfully
When the user saves as .doc file, opens and checks input field in MS Office
Then in general Input Fields will be exported as Microsoft Word FORMTEXT fields
When imported Microsoft Word FILLIN fields are saved as .doc file, opened and checked in MS Office
Then these will be exported as Microsoft Word FILLIN fields unless the Input Field's help text or tooltip text is filled
