Tab groups let you organize the tabs in a window the way Chrome and Firefox do. A named, colored chip heads each group, and its member tabs sit next to the chip in the tab bar. Use groups to keep related tabs together, tell projects apart at a glance, and tuck a set of tabs out of the way without closing them.

## Creating a Group

Right-click a tab and choose **Add Tab to Group > New Group…**, or choose **Window > Tab > Add Tab to New Group…**. iTerm2 asks for a name (it suggests the tab's current title) and gives the new group a color that no other group in the window is using. The tab moves next to its new chip.

To add another tab to a group that already exists, right-click that tab and choose **Add Tab to Group** and then the group's name from the submenu. A checkmark marks the group the tab already belongs to. To take a tab back out, right-click it and choose **Remove Tab from Group** (also in **Window > Tab**). Removing a tab from a sub-group moves it into the sub-group’s parent group.

The members of a group always stay contiguous in the tab bar, so adding a tab from elsewhere moves it next to the rest of the group.

## Managing a Group

Right-click a group's chip to act on the whole group:

- **New Tab in Group** opens a new tab in the group.
- **Collapse Group** or **Expand Group** hides or shows the group’s tabs.
- **Rename Group…** changes its name.
- The **color swatches** just below Rename recolor the group; pick a preset or open the full color picker.
- **Duplicate Group** makes a copy of the group and its tabs.
- **Move Group to New Window** tears the whole group off into its own window.
- **Move Group Into** makes the group a sub-group of another group, and **Move Group Out of Parent Group** makes a sub-group a top-level group again. See Nested Groups below.
- **Save Group as Window Arrangement…** saves the group’s tabs as a window arrangement.
- **Remove All Tabs from Group** ungroups the tabs, leaving them in place without a chip.
- **Close Group** closes every tab in the group.
- **Close Other Tabs** closes the tabs that are not in the group.
- **Close Tabs to the Right** closes the tabs after the group. When the tab bar is on the left or right side of the window, this is **Close Tabs Below** instead.

You can rearrange groups by dragging. Drag a chip to move the entire group within its window or into another window. Drag a single tab to move it around inside its group, into a different group, or out of a group entirely. You can drag a tab into a collapsed group, too: while you drag over it, the group's chip highlights to show the tab will drop inside it. The group stays collapsed unless the tab you dragged is the active tab, in which case it expands. A tab dragged out of the tab bar into empty space becomes an ungrouped tab in a new window.

**Window > Tab > Move Tab > Move Tab Left** and **Move Tab Right** move just the current tab, not its whole group. Moving a tab past the edge of its group takes it out of the group, and moving an ungrouped tab into a neighboring group adds it to that group. **Window > Tab > Select Tab > Select Next Tab Group** and **Select Previous Tab Group** jump from group to group.

## Nested Groups

A group can contain sub-groups, one level deep: a sub-group can't have sub-groups of its own. A sub-group’s chip and tabs sit inside its parent’s tabs in the tab bar.

To make a sub-group:

- Right-click a tab in a top-level group and choose **Move Tab to New Sub-group…** (also in **Window > Tab**). iTerm2 asks for a name and creates a new group inside the tab’s group, containing the tab.
- Drag a group by its chip into an expanded top-level group.
- Right-click a group’s chip and choose a group from **Move Group Into**.

A group that has sub-groups of its own can't be nested in another group. To make a sub-group top-level again, right-click its chip and choose **Move Group Out of Parent Group**, or drag it out of its parent. A sub-group that is moved to another window also becomes top-level.

## Collapsing a Group

Click a group's chip (or choose **Collapse Group** from its menu) to hide the group's tabs behind the chip. The chip then shows how many tabs it holds. Click the chip again, or choose **Expand Group**, to bring the tabs back. Collapsing and expanding are animated.

Each level of nesting collapses on its own. Collapsing a parent group hides its sub-groups too, and collapsing a sub-group leaves its collapsed chip showing inside its expanded parent.

Selecting a tab that lives in a collapsed group automatically expands the group, so the active tab is never hidden. For the same reason, a group cannot collapse when it is the only group of tabs in the window.

Collapsing works on both horizontal and vertical tab bars and in every theme.

## Persistence

A group carries its name, color, and nesting with its member tabs, so the grouping survives everything that saves and restores windows, including window arrangements and restart. A group's collapsed or expanded state persists across restarts as well.

Tab groups of <a href="documentation-tmux-integration.html">tmux integration</a> tabs are remembered by the tmux session, so they come back with their names and colors when you detach and reattach.
