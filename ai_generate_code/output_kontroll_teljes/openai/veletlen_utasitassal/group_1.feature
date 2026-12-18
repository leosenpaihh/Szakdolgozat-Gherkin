# Csoport: 1
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-83_TOC-MarkText-TCField.html
# Teszt: AOOTest-1837_Animation-Emphasis-Basic-Desaturate_Effect.html
# Teszt: AOOTest-353_1M_Rows_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-174_PureText-Shadow.html
# Teszt: AOOTest-625_AutoText_-_Insert_AutoText_by_Shortcut.html
# Teszt: AOOTest-203_List_Style-Level_4-add_Paragraph_style.html
# Teszt: AOOTest-682_AutoFit_-_Column.html
# Teszt: AOOTest-342_Sort_Options_Custom_sort_order_Predefined_in_preferences_Copy_list_from.html
# Teszt: AOOTest-1804_Character_scale.html
# Teszt: AOOTest-1941_Animation-Extrance-Shape_In_Direction_Box_Shape_Effect.html
# Teszt: AOOTest-641_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-1995_Animation-Extrance-Zoom_Effect.html
# Teszt: AOOTest-255_Drag_and_move_data_from_row_column_header_bar_-_chart_updated_correctly.html
# Teszt: AOOTest-336_1M_Rows_Sort_Options_Multiple_settings.html
# Teszt: AOOTest-732_Chart_ContextMenu_Drawing_Object_3.html
# Teszt: AOOTest-1791_TextShrinkToFit.html
# Teszt: AOOTest-286_Extend_Text__Cell_Properties_Numbers_Language.html
# Teszt: AOOTest-1773_Fill.html
# Teszt: AOOTest-377_AOO4.0Data-Subtotals_Recalculate_and_refresh_results_when_data_rows_deleted.html
# Teszt: AOOTest-667_TOC_-_Type_-_Illustration_Index.html
# Teszt: AOOTest-1808_Font_effect.html
# Teszt: AOOTest-304_20121024_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-1831_Column_with_SmartArt.html
# Teszt: AOOTest-1819_Animation-Emphasis-Basic-Blast_Effect.html
# Teszt: AOOTest-701_Nested_Table_-_Convert_Table_to_Text.html
# Teszt: AOOTest-1770_Border.html
# Teszt: AOOTest-708_Number_Format_-_Currency.html

Feature: Test various functionalities in Apache OpenOffice

  Background:
    Given Open Apache OpenOffice

  Scenario Outline: Verify functionalities in Apache OpenOffice
    Given <action>
    Then <expected_result>

  Examples:
    | action                                                                                                                  | expected_result                                                                                       |
    | New a writer document                                                                                                   | new successfully                                                                                       |
    | Input some text and set shadow                                                                                         | setting successfully                                                                                   |
    | Save to odt, close and reopen to check the shadow setting                                                                | same with setting in step 2                                                                            |
    | Save to doc, close and reopen to check the shadow setting                                                               | same with setting in step 2                                                                            |
    | New a sc document, input some data and create a chart                                                                    | Chart is created correctly                                                                             |
    | Drag and move some rows/columns into the data range                                                                      | Verify the selected rows/columns are moved to the position correctly.                                  |
    | Launch application, create a new spreadsheet document, insert data for Subtotals                                         | The subtotal result is displayed in hierarchy according to the 1st group option specified.              |
    | Open the sample document FFCMS2007FFCSD_Animation_Desaturate0010.pptx from svn                                          | It can be opened successfully                                                                          |
    | Open it in AOO                                                                                                         | It can be opened successfully                                                                          |
    | Check the following character styles to see display in MS Word and AOO Writer                                           | It displays same between MS Word and AOO Writer                                                        |
    | Input data into cells from row 1048560 to 1048570 and select cell range for subtotals                                   | The 'Subtotals' dialog appears.                                                                         |
    | Open the sample document MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx                                                      | It can be opened successfully                                                                          |
    | Select transparency radio box and change its value by up/down arrow                                                       | Verify the color will become increasingly transparent as the value increases; when 100%, it becomes blank|
    | Open MS2007FFCSC_CellStyle_Fill.xlsx                                                                                    | It can be opened successfully                                                                          |
    | Create a table and input some numbers in cells, click Table-)Number Format...                                            | Number Format dialog pop up                                                                             |
    | Input a decimal into one cell, then select the cell and enter 'Format Cells' dialog                                       | Category should be General by default.                                                                 |
    | Open the sample document MS2007FFCSC_CellStyle_Border.xlsx                                                              | It can be opened successfully                                                                          |
    | Open it in AOO, check the following border attributes                                                                     | It displays same between MS Excel and AOO Calc                                                          |
    | Input ELE1, press F3                                                                                                    | The auto text is inserted to the document                                                               |
    | Click 'Data-) Subtotals'                                                                                                | The 'Subtotals' dialog appears.                                                                           |
    | Double click on the chart to trigger the Chart Wall dialogue                                                             | The Chart Wall dialogue should pop out                                                                  |
    | Input some data, select an item in 'Sort by' list and choose 'Ascending'                                                | Verify data is sorted by the selected item ascending.                                                  |
