# Cluster: 45
# AI: OPENAI
# Tesztesetek száma: 4

Feature: Text Cell Properties Modification

  Background:
    Given AOO is installed under a certain locale
    And AOO is launched

  Scenario Outline: Verify <property> cell properties can be applied/modified properly
    When New a spreadsheet
    Then New spreadsheet is created
    When Input texts into a cell, then select the cell
    When Enter <dialog> dialog then active <tab> tab page
    When Select an option from <option list>, then click OK button
    Then <expected result>
    When Repeat steps 3 and 4 several times, try different <options>
    Then Ditto
    When Select a cell range which covers the cell mentioned in step 2
    Then Cells are selected
    When Check <property> in Text and Cell Properties dialog
    Then <check result>
    When Select an option from <property>, then click OK button
    Then Specific <property> should be applied properly to contents in all selected cells
    When Undo several times, then redo several times
    Then Undo and redo should perform properly
    When Save and close file
    When Re-open the file and check
    Then File should be saved properly

  Examples:
    | property    | dialog              | tab      | option list          | expected result                                    | options           | check result                                                            |
    | Alignment   | Format Cells       | Alignment| reference edge       | Specific option should be applied                | different options  | None option is selected if there are more than one reference edge options |
    | Effects     | Format Cells       | Font Effects| strikethrough list| Preview in preview field should update, and strikethrough is applied properly | different strikethroughs | Strikethrough is blank if there are more than one strikethroughs in selected range |
    | Horizontal Alignment | Text and Cell Properties | Alignment| Horizontal list   | Contents in cell are horizontally aligned        | different options  | Horizontal alignment is blank if there are more than one horizontal alignments in selected range |
    | Text direction | Text and Cell Properties | Alignment| Text direction list | Specific text direction should be applied properly | different options  | Text direction is blank if there are more than one direction options in selected range |