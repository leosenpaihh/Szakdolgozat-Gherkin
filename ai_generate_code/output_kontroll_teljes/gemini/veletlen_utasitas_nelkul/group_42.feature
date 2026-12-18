# Csoport: 42
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1882_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Effect.html
# Teszt: AOOTest-386_Data_-_Validity_-_Criteria_-Text_length_-greater_than_or_equal_00065.html

Feature: Apache OpenOffice Animation and Data Validity Testing

Scenario: Verify OOXML Spin CounterClockwise Direction emphasis effect
Given I have access to the SVN repository
When I open the sample document FFCMS2007FFCSD_Animation_Spin0100.pptx in AOO Impress
Then the document opens successfully
And playing the presentation displays the same animation effect as MS PowerPoint 2007

Scenario: Verify Data Validity Text length criteria
Given a new spreadsheet is created
When I select a cell range and navigate to Data - Validity
And I select Text length from Allow criteria
And I configure the Error Alert tab with a custom error message
And I input 15 letters into the cell range
Then no error message dialog appears
When I input 10 letters into the cell range
Then no error message dialog appears
When I input 9 letters into the cell range
Then a stop message dialog appears
And the input is not accepted upon pressing Enter
When I input a blank space into the cell range
Then a stop message dialog appears
And the input is not accepted upon pressing Enter
