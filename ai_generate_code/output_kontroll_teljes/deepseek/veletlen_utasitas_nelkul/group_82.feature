# Csoport: 82
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
# Teszt: AOOTest-714_Extend_Cell_Delete_Contents_Selection_Formula.html

Feature: User Variable Input Field and Extend Cell Delete Contents Selection Formula

Scenario: AOOTest-2044 User Variable Input Field - No Field Names for Input Fields
  Given Open AOO
  When Start AOO Writer
  Then Start Successfully.
  When Create a new field by "Create->Field->Others...",
  Then The reference was inserted in Frame successfully
  When Check Field name in text area
  Then Field Names are no longer shown for Input Field

Scenario: AOOTest-714 Extend Cell Delete Contents Selection Formula
  Given To verify that Delete Contents works properly - delete formula.
  When New a spreadsheet.
  Then New spreadsheet is created.
  When Input contents (including normal text, numbers, date, time, formula, etc.) into some cells.
  Then Contents should be input properly.
  When Create cell comments for some of the cells mentioned above.
  Then Cell comments should be created properly.
  When Change text and cell properties for some of the cells mentioned above.
  Then Properties should be changed properly.
  When Insert some objects (drawing object, graphic, chart, etc.) into the sheet.
  Then Objects should be inserted.
  When Select a range that covers some input data and some of inserted objects.
  Then 
  When Delete contents of selected cells.
  Then Delete Contents dialog opens.
  When Select 'Formula' and deselect other options, then click OK button.
  Then Only formulas in  selected range are deleted, others should be kept. Contents and objects  out of selected range should not be impacted.
  When Undo then redo.
  Then Undo and redo should perform properly.
