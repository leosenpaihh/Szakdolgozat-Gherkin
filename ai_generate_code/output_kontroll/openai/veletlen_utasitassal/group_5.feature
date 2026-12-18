# Csoport: 5
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1814_Text_direction.html
# Teszt: AOOTest-690_Convert_text_to_table.html
# Teszt: AOOTest-1770_Border.html
# Teszt: AOOTest-337_Sort_Criteria_Sort_first_by.html

Feature: Check OOXML and Table functionalities in AOO

  Background: 
    Given Need apache.org account to get sample document

  Scenario Outline: Validate OOXML support for <feature>
    Given Open the sample document <document> in <application>
    When Open it in AOO
    Then It can be opened successfully
    And Check the following <attributes> to see display in AOO is the same with <application>      
    Then It displays same between <application> and AOO Writer

    Examples:
      | feature       | document                                                              | application   | attributes                          |
      | Text direction| https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/text_direction/ | MS Word 2007  | character styles                   |
      | Border        | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/MS2007FFCSC_CellStyle_Border.xlsx | MS Excel 2007 | border attributes                  |

  Scenario: Convert text to table
    Given New a Text Document and input some data separated by blank, tab or comma
    When Select these data
    And Select menu Table - Convert - Text to Table
    Then Convert Text to Table dialog pops up
    When Choose an option for separating text according to your input and click OK
    Then Convert Text to Table Successfully
    And Undo/Redo
    Then Successfully

  Scenario: Sort criteria in a spreadsheet
    Given Launch application and create a sc document
    When Input some data and click Data - Sort in the main menu
    Then Sort dialog pops up
    When Select an item in 'Sort by' list, choose 'Ascending', and click OK
    Then Verify data is sorted by the selected item ascending
    And Undo/Redo for several times
    Then Work correctly
    When Save and close the document
    And Re-open the document, select the data, and click Data - Sort again
    When Change another item in 'Sort by' list to 'Descending' and click OK
    Then Verify data is sorted by the selected item descending
