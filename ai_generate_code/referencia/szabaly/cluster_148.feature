# Cluster: 148
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 148

# Source: AOOTest-263_Verify_Delete_Contents_in_main_menu_and_in_context_menu.html
    Scenario: AOOTest-263 Verify Delete Contents in main menu and in context menu
        Given Launch application and create a sc document.
        When Input string into a cell and set format for it, for example, Font type or Font size or Color or Effect.
        When Input date or time into a cell.
        When Input a formula into a cell.
        When Input a string into a cell then create a note for it.
        When Create a chart in document.
        When Select two or more of them then click Edit-)Delete Contents in main menu.
        When For example, select data in step2 and data in step3, click Delete Contents.
        When Click OK.
        When Undo then repeat step8.
        Then Only contents are removed.
