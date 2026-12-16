# Cluster: 100
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 100

# Source: AOOTest-1885_Insert_Chart_Dialogue-Chart_Type-Column.html
    Scenario: AOOTest-1885 Insert Chart Dialogue-Chart Type-Column
        Given Launch Screen Reader Tools
        When Launch AOO and New a Calc
        When Select a range of data
        When Select Insert -> Chart on main menu by keyboard.
        When Select Chart Type-Column in list at the left side, Check this dialog
        When Press Tab/Shift+Tab or Arrow key to navigate to each control in current dialog in order.
        When Listen with Screen Reader Tools
        Then Screen Reader Tools announces the appropriate information. 1. The information of the control can be announced correctly, when get focus. (Name, Label, Type, Content, State, and how to interact with it...) 2. Follow the keyboard focus as move between the controls.
