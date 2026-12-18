# Csoport: 50
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-385_Data_-_Validity_-_Criteria_-Decimal_-_equal_00061.html
# Teszt: AOOTest-206_List_Style-Level_7-add_Paragraph_style.html
# Teszt: AOOTest-1785_Animation-Emphasis-Basic-Brush_Color_Effect.html

Feature: Data Validity and List Style Management in Apache OpenOffice

  Background:
    Given the system is running Apache OpenOffice

  Scenario Outline: Validate decimal input for data validity
    Given I select a cell range and click menu 'Data - Validity', select Criteria tab
    And I select 'Decimal' from 'Allow'
    And I select 'Error Alert' tab, check 'Show error message when invalid values are entered', input some messages in 'Error message', click ok
    When I input <input_value> in the range and press 'Enter'
    Then <expected_result>

    Examples:
      | input_value           | expected_result                                         |
      | 0.33333333           | No message dialog                                       |
      | =1/3                 | No message dialog                                       |
      | 0.3                  | A stop message dialog appears                           |
      | 0.333333333         | A stop message dialog appears                           |
      | letters              | A stop message dialog appears                           |

  Scenario: Manage List Style with Added Paragraph Style
    Given I launch Apache OpenOffice, and create a new writer document
    When I input some text, enable "Styles and Formatting" dialog by "F11", and select "List style" from the toolbar at the top of the dialog
    Then many styles will be shown in the style list box
    When I select 'List 4' style
    And I click "modify..." from context menu, and the "Numbering style" dialog pops up
    And I select a different numbering style from the default one from 'Numbering' list box and click "OK" button to close the dialog
    When I select some paragraphs and from 'Styles and Formatting' dialog, double click style 'List 4' to apply the style
    Then the selected paragraphs are set to default numbering
    When I promote paragraphs selected to level 7 by clicking promote button from the toolbar 6 times
    Then the modified numbering is applied to the text successfully
    When I save to odt file and reopen it with AOO, and check the numbering
    Then the text in the document shows same effect as the previous step

  Scenario: Check OOXML support with Brush Color Basic Emphasis Animation Effect
    Given I open the sample document FFCMS2007FFCSD_Animation_35.pptx from svn in MS PowerPoint 2007
    When I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress
