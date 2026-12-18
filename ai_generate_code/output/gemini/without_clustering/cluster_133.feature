# Cluster: 133
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-107_PureText-Character_Color.html
Feature: Test text character color in AOO Writer

Background:
Given AOO is open
And a new writer document is created

Scenario: Verify character color after saving to different formats
When I insert some text and set the character color
And I save to odt, close and reopen to check the character color
Then the character color remains the same as step 2
And I save to doc, close and reopen to check the character color
Then the character color remains the same as step 2
And I close AOO

# Source: AOOTest-105_PureText-Bakground_color.html
Feature: Test text background color in OpenOffice Writer

Background:
Given Open AOO
And a new writer document

Scenario: Verify text background color persistence across different file formats
When I insert some text and set background color
Then the setting is successful
And I save to odt, close and reopen to check the text background color
Then the background color is the same as the original setting
And I save to doc, close and reopen to check the text background color
Then the background color is the same as the original setting
And I close AOO
Then AOO closes successfully

