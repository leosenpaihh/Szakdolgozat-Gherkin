# Csoport: 26
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1853_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Half_Spin_Amount_Effect.html
# Teszt: AOOTest-311_CoreFunctionFilter-Auto_Filter-Top_10with_chart.html
# Teszt: AOOTest-1787_Animation-Emphasis-Basic-Object_Color_Effect.html

Feature: OOXML Support in Apache OpenOffice

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Verify basic emphasis animation effects from MS PowerPoint in AOO
    Given I open the sample document <document> in MS PowerPoint 2007
    When I play it by main menu (or press F5)
    Then I see the animation effect as expected
    And I open it in AOO
    And it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same animation effect between MS PowerPoint and AOO Impress

    Examples:
      | document                                         |
      | FFCMS2007FFCSD_Animation_Spin0020.pptx         |
      | FFCMS2007FFCSD_Animation_45.pptx                |

  Scenario: Create Auto Filter with Top 10 in spreadsheet
    Given I have created a spreadsheet document
    When I input a list of at least 20 numbers in a column and a label in the first cell of the data range
    And I select all of them
    And I select 'Insert -> Chart'
    Then the chart is created successfully
    When I select all data range again
    And I click the menu 'Data -> Filter -> Auto Filter'
    Then a small icon button is added at the top right corner of the first cell of the list
    When I click the icon button and select 'Top 10' in the popped list box
    Then only the numbers in top 10 are displayed
    And only data objects in top 10 are displayed in chart
