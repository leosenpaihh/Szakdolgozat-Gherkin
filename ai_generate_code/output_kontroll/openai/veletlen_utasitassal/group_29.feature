# Csoport: 29
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-701_Nested_Table_-_Convert_Table_to_Text.html
# Teszt: AOOTest-1909_Animation-Emphasis-Basic-Style_Emphasis_Effect.html
# Teszt: AOOTest-364_Data-Subtotals_Function_Varsample.html
# Teszt: AOOTest-1972_Footnotes_Endnotes_StartAt.html
# Teszt: AOOTest-674_Apply_Bullets_from_toolbar.html
# Teszt: AOOTest-1812_Multiple_properties.html
# Teszt: AOOTest-1787_Animation-Emphasis-Basic-Object_Color_Effect.html
# Teszt: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html
# Teszt: AOOTest-106_PureText-Blink.html

Feature: AOO Test Cases

  Background:
    Given the user has an apache.org account for sample documents

  Scenario Outline: Testing various features in AOO
    Given the user opens the sample document "<sample_document>"
    When the user performs the action "<action>"
    Then the result should be "<expected_result>"

    Examples:
      | sample_document                                                           | action                                                                                       | expected_result                                                                |
      | FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx                           | Open it in AOO                                                                              | It can be opened successfully                                                  |
      | FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx                           | Play it by main menu (or press F5)                                                         | It displays same between MS PowerPoint and AOO Impress                        |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx                              | Open it in AOO                                                                              | It can be opened successfully                                                  |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx                              | Check the bookmark as cross reference                                                       | It displays same between MS Word and AOO Writer                                |
      | FFCMS2007FFCSD_Animation_45.pptx                                          | Open it in AOO                                                                              | It can be opened successfully                                                  |
      | FFCMS2007FFCSD_Animation_45.pptx                                          | Play it by main menu (or press F5)                                                         | It displays same between MS PowerPoint and AOO Impress                        |
      | <none>                                                                     | Launch application then create a spreadsheet document                                       | <none>                                                                        |
      | <none>                                                                     | Input some data then click Data-)Sort in main menu                                         | Sort dialog pops up.                                                           |
      | <none>                                                                     | Select an item in 'Sort by' list and choose 'Ascending' then click OK                      | Verify data is sorted by the selected item ascending.                         |
      | <none>                                                                     | Undo * Redo for several times                                                                | Work correctly.                                                                |
      | <none>                                                                     | Save and close document                                                                      | <none>                                                                        |
      | <none>                                                                     | Re-open document and select the data and click Data-)Sort again                           | <none>                                                                        |
      | <none>                                                                     | In Sort dialog, change another item in 'Sort by' list and choose 'Descending' and click OK | Verify data is sorted by the selected item descending.                        |

  Scenario: Multi properties check in AOO
    Given the user opens the sample documents from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/multiple_properties/"
    When the user checks the character styles in step 1 and step 2
    Then the display in step 2 should be the same with display in step 1

  Scenario: Nested Table to Text
    Given the user creates a new text document
    When the user creates a table, creates another table in a cell, and inputs some data in it
    And the user focuses the inner table and selects menu Table-)Convert -)Table to Text
    Then the Convert Table to Text dialog should pop up
    When the user chooses an option for separate text and clicks OK
    Then the conversion should be successful
    And the user can Undo/Redo successfully

  Scenario: Applying Bullets from toolbar
    Given the user creates a new text document
    When the user inputs some paragraphs and ensures the Context Sensitive bar is shown
    And the user moves the cursor in one paragraph and clicks the Bullets icon from the toolbar
    Then the default Bullets style should be applied to the paragraph
    When the user clicks the Bullets icon from the toolbar again
    Then the Bullets style should be removed
    When the user selects multiple paragraphs and clicks the Bullets icon from the toolbar
    Then the default Bullets style should be applied to the paragraphs
    When the user clicks the Bullets icon from the toolbar again
    Then the default Bullets styles should be removed

  Scenario: Testing Pure Text Blink effect
    Given the user opens AOO
    When the user creates a new writer document
    And the user inserts some text and sets blink effect for the text
    Then the setting should be successful
    When the user saves to odt, closes, and reopens to check the text blink effect
    Then it should match the original setting
    When the user saves to doc, closes, and reopens to check the text blink effect
    Then it should match the original setting
    And the user closes AOO successfully
