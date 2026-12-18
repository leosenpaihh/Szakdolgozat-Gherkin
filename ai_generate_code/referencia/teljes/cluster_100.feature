# Cluster: 100
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 100

# Source: AOOTest-1885_Insert_Chart_Dialogue-Chart_Type-Column.html
    Scenario: AOOTest-1885 Insert Chart Dialogue-Chart Type-Column
        Given Launch Screen Reader Tools
        Then Screen Reader Tools can be launched successfully.
        When Launch AOO and New a Calc
        Then A new SC file will be created.
        When Select a range of data
        When Select Insert -> Chart on main menu by keyboard.
        Then It will be highlighted
        When Select Chart Type-Column in list at the left side, Check this dialog
        Then Dialog has visual focus
        When Press Tab/Shift+Tab or Arrow key to navigate to each control in current dialog in order.
        Then 1. The controls can be navigated in order. (Top -> Bottom, Left -> Right) 2. There is a visible focus indicator at all times. The control with focus can be visually identified, such as, highlighting, focus rectangles and a visible insertion caret.
        When Listen with Screen Reader Tools
        Then Screen Reader Tools announces the appropriate information. 1. The information of the control can be announced correctly, when get focus. (Name, Label, Type, Content, State, and how to interact with it...) 2. Follow the keyboard focus as move between the controls.
