# Cluster: 111
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 111
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-680_Change_numbering_type_for_paragraphs_created_by_MS_Office_2003.html
Feature: Change numbering type for paragraphs created by MS Office 2003

Scenario: Test change numbering type for paragraphs created by MS Office 2003 work correctly
Given the sample file is open
When I select Paragraph3 to Paragraph 7
And I select Bullets and Numbering from the context menu
And I switch to the Numbering Type tab and select a different numbering type and click ok
Then all the selected paragraphs apply the new selected numbering type
When I select Paragraph11 to Paragraph 13
And I select Bullets and Numbering from the context menu
And I switch to the Numbering Type tab and select a different numbering type and click ok
Then all the selected paragraphs apply the new selected numbering type
When I select Paragraph16, Paragraph17 and Empty lines after Paragraph17
And I select Bullets and Numbering from the context menu
And I switch to the Numbering Type tab and select a different numbering type and click ok
Then Paragraph16 and Paragraph17 are applied with the new numbering type with values 1 and 2
And I save and close the file
And I reopen the saved file in AOO
Then the file is opened correctly with correct numbering
And I reopen the saved file in MS Office 2003
Then the file is opened correctly
When I open the original sample file in AOO
And I select Paragraph3 and Paragraph 7 using ctrl
And I select Bullets and Numbering from the context menu
And I switch to the Numbering Type tab and select a different numbering type and click ok
Then Paragraph3 number changes to the new numbering type with value 1
When I select Paragraph 17
And I select Bullets and Numbering from the context menu
And I switch to the Numbering Type tab and select a different numbering type and click ok
Then Paragraphs 16-20 change to the new numbering type starting from value 1
And I save and close the file
And I reopen the saved file in AOO
Then the file is opened correctly with correct numbering
And I reopen the saved file in MS Office 2003
Then the file is opened correctly

