# Csoport: 45
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1839_Animation-Emphasis-Basic-Color_Pluse_Effect.html
# Teszt: AOOTest-1961_Footnotes_Endnotes_chart.html
# Teszt: AOOTest-167_PureText-FontName.html
# Teszt: AOOTest-96_Table-RepeatHeading.html

Feature: OOXML Support Tests

  Background: 
    Given I have an apache.org account to access sample documents

  Scenario: Test Color Pulse Basic Emphasis Animation Effect in AOO
    Given I open the sample document "FFCMS2007FFCSD_Animation_Flicker0010.pptx" in MS PowerPoint 2007
    When I play it by main menu or press F5
    Then I see the animation effect as expected
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Test Footnotes and Endnotes (chart) in AOO
    Given I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" in MS Word 2007
    When I check the bookmark as cross reference in step 1 and step 2
    Then it displays the same between MS Word and AOO Writer

  Scenario: Test Different Font Names in AOO
    Given I open AOO
    When I create a new text document
    Then the document is created successfully
    When I input some text and set the font name as "Times New Roman"
    Then the setting is successful
    When I repeat setting the font name for 18 different fonts
    Then all settings are successful
    When I save to odt, close, and reopen to check the font name of text
    Then it matches the settings made previously
    When I save to doc, close, and reopen to check the font name
    Then it matches the settings made previously
    When I close AOO
    Then it closes successfully

  Scenario: Test Table First Row as Repeat Heading in AOO
    Given I open AOO
    When I create a new writer document
    Then the document is created successfully
    When I insert a table and set the first row as repeating heading
    Then the setting is successful
    When I save to odt, close, and reopen to check the table heading
    Then the first row is a repeat heading as set previously
    When I close AOO
    Then it closes successfully
