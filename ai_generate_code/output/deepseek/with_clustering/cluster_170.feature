# Cluster: 170
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 170
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-801_Edit_table_Columns.html
Feature: Edit table columns

Scenario: Edit table column widths and undo/redo
  Given the application is launched and a new text document is created
  When a table is inserted
  And the table alignment is changed to left using the Table Properties Table dialog
  Then the table alignment change is successful
  When column widths are adjusted several times using the Table Properties Columns dialog
  Then the column width changes are successful
  When undo is performed randomly
  Then undo works normally
  When redo is performed randomly
  Then redo works normally
  When column widths are adjusted several times by dragging the table border
  Then the column width changes are successful
  When undo is performed randomly
  Then undo works normally
  When redo is performed randomly
  Then redo works normally
  When the document is closed, saved or without saved
  Then the document closes successfully

