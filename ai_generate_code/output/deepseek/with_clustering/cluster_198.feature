# Cluster: 198
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Input Field Cursor Traveling

  Scenario: Enter and leave an Input Field created via Functions tab
    Given AOO Writer is started successfully
    When the user creates a new field via "Create->Field->Others...", switches to the Functions tab, selects "Input field" in the Type list area, types text to display as a help tip, clicks Insert, and clicks OK
    Then the reference is inserted in the frame successfully
    When the user enters text in the text area
    Then cursor traveling is possible at the beginning of the Input Field
    When the cursor is placed right behind the Input Field and text is inserted behind it
    Then similar cursor traveling is possible at the end of the Input Field
    When the cursor is inside the Input Field
    Then entering and leaving the Input Field is indicated by drawing a bounding rectangle around the Input Field

  Scenario: Enter and leave a User Variable Input Field
    Given AOO Writer is started successfully
    When the user creates a new field via "Create->Field->Others..."
    Then the reference is inserted in the frame successfully
    When the user enters text in the text area
    Then cursor traveling is possible at the beginning of the Input Field
    When the cursor is placed right behind the Input Field and text is inserted behind it
    Then similar cursor traveling is possible at the end of the Input Field
    When the cursor is inside the Input Field
    Then entering and leaving the Input Field is indicated by drawing a bounding rectangle around the Input Field