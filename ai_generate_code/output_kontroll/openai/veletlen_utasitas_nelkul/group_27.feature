# Csoport: 27
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1826_Columns_left.html
# Teszt: AOOTest-1838_Animation-Emphasis-Basic-Pluse_Effect.html
# Teszt: AOOTest-167_PureText-FontName.html
# Teszt: AOOTest-171_PureText-Position.html

Feature: OOXML Support Tests

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Check OOXML(MS Word) support with feature Columns (left) in AOO
    Given I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx in MS Word 2007
    When I check the character styles in AOO
    Then it can be opened successfully
    And it displays the same between MS Word and AOO Writer

  Scenario: Check OOXML(MS PowerPoint) support with feature Pluse Basic Emphasis Animation Effect in AOO
    Given I open the sample document FFCMS2007FFCSD_Animation_FlashBulb0010.pptx in MS PowerPoint 2007
    When I play the presentation
    Then it can be opened successfully
    And it displays the same between MS PowerPoint and AOO Impress

  Scenario: Test different font names in AOO
    Given I open AOO
    When I create a new text document
    And I input some text and set the font name as Times New Roman
    And I repeat this for 18 different font names
    And I save to odt, close, and reopen to check the font name
    Then it should be the same with the settings
    And I save to doc, close, and reopen to check the font name
    Then it should be the same with the settings
    When I close AOO
    Then it should close successfully

  Scenario: Test pure text position in AOO
    Given I open AOO
    When I create a new writer document
    And I input some text and set the position as superscript
    And I repeat this for 2 different text positions
    And I save to odt, close, and reopen to check the pure text position
    Then it should be the same with the settings
    And I save to doc, close, and reopen to check the pure text position
    Then it should be the same with the settings
    When I close AOO
    Then it should close successfully
