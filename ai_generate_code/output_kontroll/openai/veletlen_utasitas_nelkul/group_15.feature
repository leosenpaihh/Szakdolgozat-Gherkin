# Csoport: 15
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-96_Table-RepeatHeading.html
# Teszt: AOOTest-1823_Animation-Emphasis-Basic-Line_Color_Effect.html
# Teszt: AOOTest-1825_Columns_two_and_left.html

Feature: Table Repeat Heading Functionality

  Background: 
    Given I have Open AOO

  Scenario: Test set table first row as repeat heading
    When I create a new writer document
    Then the document is new successfully
    And I insert a table, and set the first row as repeating heading
    Then it is set successfully
    And I save to odt, close, and reopen to check the table heading
    Then the table first row is repeat heading as step 2
    And I close AOO
    Then it is closed successfully


Feature: Animation Emphasis Basic Line Color Effect

  Background: 
    Given I need an apache.org account to get the sample document

  Scenario: Check OOXML support for Line Color Basic Emphasis Animation Effect
    When I open the sample document FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx in MS PowerPoint 2007
    And I play it by main menu or press F5
    Then I see the animation effect 
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress


Feature: OOXML Support for Columns

  Background: 
    Given I need an apache.org account to get the sample document

  Scenario: Check OOXML support with feature Columns (two and left)
    When I open the sample document FFCMS2007FFCSW_Columns_paragraph0000.docx in MS Word 2007
    Then I see the attached screenshot of the document
    When I open it in AOO
    Then it can be opened successfully
    When I check the following column presets in step 1 and step 2
    Then the display in step 2 is the same with display in step 1
    And it displays the same between MS Word and AOO Writer
