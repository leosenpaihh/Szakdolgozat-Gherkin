# Cluster: 106
# AI: GEMINI
# Tesztesetek száma: 6

Feature: Chart Context Menu Functionality

Background:
Given a new spreadsheet document is created
And data is input and a chart is created
And all chart elements are enabled

Scenario Outline: Verify chart element context menu operations
When I select the "<Element>"
And I right click the mouse
Then the context menu should pop up
And I select "<Action>"
And I perform "<Setting>"
Then the changes should be applied correctly

Examples:
| Element | Action | Setting |
| Legend | Format Legend | Configure and click OK |
| Legend | Position and Size | Adjust and click OK |
| Chart Wall | Format Wall | Configure and click OK |
| Chart Wall | Position and Size | Adjust and click OK |
| Chart Wall | Create/Delete Axes | Modify checkboxes and click OK |
| Chart Wall | Chart Type | Change type and click OK |
| Chart Area | Format Chart Area | Configure and click OK |
| Chart Area | Insert Titles | Input title and click OK |
| Chart Area | Chart Type | Change type and click OK |
| Axis | Format Axis | Modify and click OK |
| Axis | Create Major Grid | Grid created successfully |
| Axis | Format Major Grid | Modify and click OK |
| Axis | Create Axis Title | Title created successfully |
| Axis | Create Minor Grid | Minor Grid created successfully |
| Axis | Format Minor Grid | Modify and click OK |

Scenario: Verify chart floor context menu
Given the chart is a 3D chart
When I select the chart floor
And I right click the mouse
Then the context menu should pop up
And I select "3D View"
And I apply settings in the 3D View dialog

Scenario: Verify drawing object context menu
When I insert a drawing object into the chart area
And I select the inserted drawing object
And I right click the mouse
Then the context menu should pop up
And I select "Description"
And I input data and click OK
And I select "Name"
And I input data and click OK