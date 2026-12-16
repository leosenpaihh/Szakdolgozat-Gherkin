# Cluster: 78
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 78

# Source: AOOTest-2024_Text_Input_Field-Traveling_between_Input_Fields.html
    Scenario: AOOTest-2024 Text Input Field-Traveling between Input Fields
        Given Start AOO Writer
        When Open the Fields dialog by (Menu - Insert - Fields - Others) on pane Functions
        When Insert two input fields
        When Using the keyboard the CTRL-TAB-Key have to be used.
        Then Insert a TAB character inside an Input Field

# Source: AOOTest-2042_User_Variable_Input_Field-Traveling_between_Input_Fields.html
    Scenario: AOOTest-2042 User Variable Input Field-Traveling between Input Fields
        Given Start AOO Writer
        When Create a new field by "Create->Field->Others...",
        When Insert two variable input fields
        When Using the keyboard the CTRL-TAB-Key have to be used.
        Then Insert a TAB character inside an Input Field
