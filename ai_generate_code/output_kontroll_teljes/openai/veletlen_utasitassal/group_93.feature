# Csoport: 93
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-288_Extend_Text__Cell_Properties_Numbers_Percent.html
# Teszt: AOOTest-1957_Animation-Extrance-Shape_Out_Direction_Circle_Shape_Effect.html
# Teszt: AOOTest-1869_Comments_font_position.html

Feature: Cell Properties and Animation Effects

  Background: 
    Given I have access to the required sample documents

  Scenario Outline: Verify text cell properties application and modification
    Given I create a new spreadsheet
    When I input a decimal into a cell
    And I enter the 'Format Cells' dialog and active the Numbers tab
    Then the category should be General as default
    When I change the category to Percent
    Then the category should be changed, and the default percent format should be selected
    And the preview in the preview field should update properly
    When I click the OK button
    Then the default percent format should be applied properly
    When I repeat changing the category and format options
    Then the specific percent format should be applied properly
    When I input a decimal into another cell and repeat the steps
    Then the format should be applied properly
    When I select the two cells
    And I enter the 'Format Cells' dialog and active the Numbers tab
    Then the category should be General
    When I change the category to Percent and specify a format
    And I click OK
    Then the specific percent format should be applied to the selected cells
    When I undo several times and then redo several times
    Then the undo and redo should perform properly
    When I save and close the file
    And I open the file
    Then the file should be saved properly

  Scenario Outline: Check OOXML support for shape out direction circle animation effect
    Given I open the sample document <document> in MS PowerPoint 2007
    When I play it via the main menu
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it via the main menu
    Then it displays the same between MS PowerPoint and AOO Impress

  Examples:
    | document                                         |
    | FFCMS2007FFCSD_Animation_Circle0020.pptx        |

  Scenario Outline: Check OOXML support for comments font position
    Given I open the sample documents <document1> and <document2> in MS Word 2007
    When I open it in AOO
    Then it can be opened successfully
    When I check the font position of text in comments
    Then it displays the same between MS Word and AOO Writer

  Examples:
    | document1                                       | document2                                       |
    | FFCMS2007FFCSW_Comment_fontposition0000.docx | FFCMS2007FFCSW_Comment_fontposition0001.docx |
