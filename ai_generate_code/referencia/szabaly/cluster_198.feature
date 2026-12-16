# Cluster: 198
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 198

# Source: AOOTest-2017_Text_Input_Field-Enter_Leaving_Input_Fields.html
    Scenario: AOOTest-2017 Text Input Field-Enter Leaving Input Fields
        Given Start AOO Writer
        When Create a new field by "Create->Field->Others...",Switch to Functions Tab,Select "Input field" in the Type list area,type the text that you want to display as a help tip when you rest the mouse pointer over the field.Click Insert button.Click OK button.
        When Enter the text in the text area,
        When The cursor can be placed right behind an Input Field and text can be inserted behind the Input Field.
        When When the cursor is inside the Input Field.
        Then Entering and Leaving an Input Field will be indicated to the user by drawing a bounding rectangle around the Input Field

# Source: AOOTest-2043_User_Variable_Input_Field-Enter_Leaving_Input_Fields.html
    Scenario: AOOTest-2043 User Variable Input Field-Enter Leaving Input Fields
        Given Start AOO Writer
        When Create a new field by "Create->Field->Others...",
        When Enter the text in the text area,
        When The cursor can be placed right behind an Input Field and text can be inserted behind the Input Field.
        When When the cursor is inside the Input Field.
        Then Entering and Leaving an Input Field will be indicated to the user by drawing a bounding rectangle around the Input Field
