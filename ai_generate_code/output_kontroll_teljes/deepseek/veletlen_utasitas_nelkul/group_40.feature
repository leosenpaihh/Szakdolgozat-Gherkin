# Csoport: 40
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1974_Animation-Extrance-Crawl_From_Bottom_Direction_Effect.html
# Teszt: AOOTest-735_Chart_ContextMenu_TrendLine.html
# Teszt: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
# Teszt: AOOTest-683_20121024_AutoFit_-_Column.html
# Teszt: AOOTest-109_PureText-Emphasis.html

Feature: Animation and Chart Context Menu and TOC and AutoFit and Pure Text Emphasis

Scenario: AOOTest-1974 Animation Extrance Crawl From Bottom Direction Effect
  Given need apache.org account to get sample document
  When Open the sample document FFCMS2007FFCSD_Animation_Crawl0010.pptx from svn in MS PowerPoint 2007, Play it by main menu or press F5 and See animation effect
  Then it can be opened successfully in AOO
  When Play it by main menu or press F5
  Then it displays same between MS PowerPoint and AOO Impress

Scenario: AOOTest-735 Chart Context Menu TrendLine
  When New a sc document, input some data and create a chart
  And Add chart title, grid, data series etc
  And Select one data series and click Right mouse
  Then Pop up context menu
  When Select Create Trend Line
  Then Trend line created successfully
  When Select the trend line and right click mouse
  Then Pop up context menu
  When Select Format Trend Line
  Then Pop up Trend Line dialog
  When Make some changes and click ok
  Then Changes applied to trend line successfully
  When Repeat step 5, select Create Trend Line Equation
  Then Equation is created correctly
  When Repeat step 5
  Then Check the context menu, change to below
  When Select Format Trend Line Equation
  Then Pop up below picture
  When Make some changes and click OK
  Then Setting applied correctly
  When Repeat step 5 and select Delete Trend Line Equation
  Then Delete correctly
  When Repeat step 5 Select Create R2 and Trend Line Equation
  Then Trend line like below is created
  When Select the Equation text box, and Right click mouse
  Then Pop up context menu
  When Select Delete R2
  Then R2 is delete correctly
  When Repeat step14
  When Select Position and Size
  Then Pop up Position and Size dialog
  When Make some changes and click ok
  Then Changes applied correctly
  And Manual Importance:

Scenario: AOOTest-71 TOCSettings BuiltInFormat Simple
  Given Sample file: http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=9
  When Check the TOC in first page, and compare it with that in MS Word 2003
  Then the TOC in AOO is same with that in MS Word 2003
  And the jump function work well, that is to say, Ctrl+Click on TOC entry can jump to corresponding main content
  When Update TOC
  Then TOC after update is same as before update

Scenario: AOOTest-683 AutoFit Column
  When New a Text Document
  And Create a table, insert another table in a cell, input some data in inner table, make sure the string length is different
  And Move cursor to the inner table, change column width, select menu Table->AutoFit->Optimal Column Width
  Then The column width is adjusted to match the contents of the cell
  When Undo/Redo
  Then Successfully
  And Manual Importance:

Scenario: AOOTest-109 PureText Emphasis
  Given Open AOO
  When new a text document
  Then new successfully
  When insert some text and set emphasis effect as ACCENT_ABOVE
  Then setting successfully
  When repeat step 2 for 8 times, and set emphasis effect as ACCENT_BELOW, CIRCLE_ABOVE, CIRCLE_BELOW, DISK_ABOVE
  Then setting successfully
  When save to odt, close and reopen to check the emphasis effect
  Then same with setting in step 2&3
  When save to doc, close and reopen to check the emphasis effect
  Then same with setting in step 2&3
  When close AOO
