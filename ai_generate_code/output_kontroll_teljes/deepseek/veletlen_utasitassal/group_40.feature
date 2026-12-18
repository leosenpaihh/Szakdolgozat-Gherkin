# Csoport: 40
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1974_Animation-Extrance-Crawl_From_Bottom_Direction_Effect.html
# Teszt: AOOTest-735_Chart_ContextMenu_TrendLine.html
# Teszt: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
# Teszt: AOOTest-683_20121024_AutoFit_-_Column.html
# Teszt: AOOTest-109_PureText-Emphasis.html

Feature: Animation, Chart, TOC, Table, and Text Emphasis Functionality

  Scenario: AOOTest-1974 Verify Crawl From Bottom Direction entrance animation effect with OOXML support
    Given the sample document FFCMS2007FFCSD_Animation_Crawl0010.pptx is available from SVN
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the presentation is played by main menu or pressing F5
    Then it displays the same animation effect between MS PowerPoint and AOO Impress

  Scenario: AOOTest-735 Verify context menu works when selecting chart elements
    Given a new spreadsheet document is created with data and a chart
    And chart title, grid, and data series are added
    When one data series is selected and right-clicked
    Then a context menu pops up
    When Create Trend Line is selected
    Then the trend line is created successfully
    When the trend line is selected and right-clicked
    Then a context menu pops up
    When Format Trend Line is selected
    Then the Trend Line dialog pops up
    When changes are made and OK is clicked
    Then changes are applied to the trend line successfully
    When the trend line is right-clicked and Create Trend Line Equation is selected
    Then the equation is created correctly
    When the trend line is right-clicked and Format Trend Line Equation is selected
    Then the Format Trend Line Equation dialog pops up
    When changes are made and OK is clicked
    Then settings are applied correctly
    When the trend line is right-clicked and Delete Trend Line Equation is selected
    Then the equation is deleted correctly
    When the trend line is right-clicked and Create R2 and Trend Line Equation is selected
    Then the trend line with R2 and equation is created
    When the equation text box is selected and right-clicked
    Then a context menu pops up
    When Delete R2 is selected
    Then R2 is deleted correctly
    When the equation text box is selected and right-clicked and Position and Size is selected
    Then the Position and Size dialog pops up
    When changes are made and OK is clicked
    Then changes are applied correctly

  Scenario: AOOTest-71 Verify Built-in TOC Simple style matches MS Word 2003
    Given the sample file with TOC is available
    When the TOC in the first page is checked and compared with MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    And the jump function works well so Ctrl+Click on a TOC entry jumps to the corresponding main content
    When the TOC is updated
    Then the TOC after update is the same as before update

  Scenario: AOOTest-683 Verify AutoFit Optimal Column Width for nested table
    Given a new text document is created
    And a table is created with another table inserted in a cell with data of varying string lengths
    When the cursor is moved to the inner table and column width is changed via Table - AutoFit - Optimal Column Width
    Then the column width is adjusted to match the contents of the cell
    When Undo and Redo are performed
    Then they complete successfully

  Scenario: AOOTest-109 Verify pure text emphasis effect persists after save and reopen
    Given AOO is open
    When a new text document is created
    Then it is created successfully
    When some text is inserted and emphasis effect is set as ACCENT_ABOVE
    Then the setting is successful
    When the emphasis effect setting is repeated for ACCENT_BELOW, CIRCLE_ABOVE, CIRCLE_BELOW, and DISK_ABOVE
    Then the settings are successful
    When the document is saved to odt, closed, and reopened
    Then the emphasis effect is the same as set in steps 2 and 3
    When the document is saved to doc, closed, and reopened
    Then the emphasis effect is the same as set in steps 2 and 3
    When AOO is closed
    Then it closes successfully
