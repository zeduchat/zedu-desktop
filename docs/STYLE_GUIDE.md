# Zedu Desktop style guide

This guide is the single source of truth for how Zedu Desktop looks. Every value here is exact. If a screen needs a value that isn't listed, add it to this guide in the same PR, with a reason. Don't invent one in the widget.

The measurements come from the reference screenshots of a mature desktop chat client in `tests/reference_images/`. All of them were taken at 100% scaling (1 logical px = 1 screen px) and measured pixel by pixel. The screenshots stay local: only the anonymised SVG redraws (`reference_0N.svg`) are committed. Zedu keeps its own brand colours (`AppPalette`). We copy the **metrics**: sizes, spacing, density and hierarchy, not the branding.

> **Status:** target spec. Most values are not implemented yet. The [gap table](#gap-analysis-december-2026) lists where today's app differs. New UI must follow this guide. Existing UI moves to it ticket by ticket (see [Migration](#migration)).

---

## 1. Rules

1. **Logical pixels only.** Every number in this guide is in Flutter logical px at text scale 1.0 and app zoom 100%.
2. **Use tokens, never literals.** Colours come from `AppPalette` (`context.colors`). Sizes, spacing, radii and text styles come from the tokens in sections 2 to 5. A raw number in a widget (`fontSize: 13`, `EdgeInsets.all(10)`) fails review, unless it is a one-off geometry value with a comment explaining why.
3. **Spacing is on the 4 px grid.** Only the values in [Spacing](#3-spacing) are allowed. Odd values such as 6, 7, 10 or 14 are not.
4. **Three font weights:** Lato 400 (Regular), 700 (Bold) and 900 (Black), matching the references.
   - Every weight the guide uses must be bundled under `assets/fonts/Lato/` and declared in `pubspec.yaml`. Today Lato Black (900) is missing; add `Lato-Black.ttf`, which is licensed under the SIL OFL like the rest of Lato.
   - Never use a weight that isn't bundled. Flutter substitutes the nearest one, so the result can't be predicted.
   - `w500` and `w600` are not part of the guide.
   - If a new style really needs another weight, add both the font file and the token in the same PR.
5. **One body size.** Readable content (messages, list rows, menus, form fields) is 15 px. Secondary text is 13 px, and metadata is 12 px.
6. **Rows have fixed heights.** List rows, menu items and tabs use the heights in [Components](#6-components). They don't grow from padding plus line height.
7. **Check by screenshot.** A UI PR attaches a screenshot at 100% scaling of the changed screen beside the matching reference (see [Verification](#8-verification)).

---

## 2. Typography

Font family: **Lato** for all UI text. Roboto and PoetsenOne are not used in new UI.

| Token | Size | Weight | Line height | Use |
|---|---|---|---|---|
| `title.dialog` | 22 | 900 | 28 | Dialog and modal titles ("Preferences") |
| `title.view` | 18 | 900 | 24 | Conversation header title, page headers ("Direct messages") |
| `title.section` | 15 | 700 | 22 | Settings section headings, card titles |
| `body` | 15 | 400 | 22 | Message text, list rows, menu items, inputs, sidebar items |
| `body.strong` | 15 | 700 | 22 | Sender names, unread sidebar items, active nav item, button labels |
| `secondary` | 13 | 400 | 18 | Tabs, search box text, list dates, helper text, hints |
| `secondary.strong` | 13 | 700 | 18 | Date divider pill, small button labels, selected tab |
| `meta` | 12 | 400 | 16 | Message timestamps, "(edited)", character counts |
| `badge` | 12 | 700 | 16 | Unread count badges |
| `rail` | 11 | 700 | 14 | Labels under the left rail icons |

Measured evidence:
- Body: x-height 8 px and cap height 11 px give Lato 15.
- Timestamps: digits 8 px tall, which is 12 px.
- Tabs: cap 9 px, which is 13 px.
- View title: x-height 10 px, which is 18 px.
- Dialog title: cap 15 px, which is 22 px.
- Rail labels: cap 8 px, which is 11 px.

Letter spacing is always 0.

The view and dialog titles use Lato Black (900), because the reference titles are visibly heavier than its 700 sender names.

Colour for text:
- Primary text: `textPrimary`.
- Secondary text, timestamps and previews: `textSecondary` at 70% opacity.
- Placeholders and hints: `textHint`.
- On the purple sidebar:
  - Read items: `onPrimary` at 70%.
  - Unread and selected items: `onPrimary` at 100%, in `body.strong`.

---

## 3. Spacing

Allowed values: **0, 2, 4, 8, 12, 16, 20, 24, 28, 32, 40, 48**.

| Token | Value | Typical use |
|---|---|---|
| `space.2` | 2 | Gap between stacked badge and icon |
| `space.4` | 4 | Icon-to-label in the rail, gap between reaction pills |
| `space.8` | 8 | Avatar-to-text, name-to-timestamp, sidebar row inset, divider margins |
| `space.12` | 12 | Button horizontal padding, composer text padding |
| `space.16` | 16 | List and sidebar horizontal padding, card padding |
| `space.20` | 20 | Message list horizontal padding, composer outer margin |
| `space.24` | 24 | Menu item horizontal padding |
| `space.28` | 28 | Dialog padding |
| `space.32` | 32 | Gap between settings sections |
| `space.40`, `space.48` | 40, 48 | Empty-state spacing |

---

## 4. Radii

| Token | Value | Use |
|---|---|---|
| `radius.4` | 4 | 20 px avatars, checkboxes, tooltips |
| `radius.6` | 6 | Sidebar rows, search box, settings nav items, 24 px avatars |
| `radius.8` | 8 | Buttons, inputs, composer, cards, menus, 36 px avatars |
| `radius.12` | 12 | Dialogs, reaction pills (24 px tall) |
| `radius.pill` | height ÷ 2 | Badges, date divider pill |

Avatars are **rounded squares**, not circles: 36 px uses radius 8, 24 px uses 6, and 20 px uses 4.

---

## 5. Sizes

| Token | Value | Use |
|---|---|---|
| `icon.16` | 16 | Inline icons: tab icons, row trailing icons, close button glyph |
| `icon.20` | 20 | Sidebar row icons, composer toolbar icons, rail icons |
| `avatar.20` | 20 | Sidebar DM rows, autocomplete rows |
| `avatar.24` | 24 | Conversation header (DM) |
| `avatar.36` | 36 | Messages, DM list rows |
| `hit.28` | 28 | Minimum icon-button box (toolbar, row actions) |
| `hit.36` | 36 | Rail item tile, buttons, inputs |

---

## 6. Components

All measurements below are taken from the references.

### 6.1 Window chrome

Out of scope for this guide. The window chrome stays as it is today:

- **Native title bar.** Zedu keeps the operating system's own title bar and window controls. Don't replace it with a custom, frameless one.
- **App top bar.** It stays as implemented: 44 px tall, background `sidebar`, with the Zedu logo, the workspace switcher dropdown and the search box (28 px tall, radius 6, 18 px icon, 13 px text).
- **Workspace switching.** It stays in that top bar dropdown. Don't add a separate column of workspace icons. The references have one (the far-left strip of workspace tiles), but we don't copy it.

The rest of this guide starts below the app top bar.

### 6.2 Left rail

This is the navigation rail (Home, DMs, People and so on). It is the only rail: there is no second column of workspace icons.

- Width **70**, background `sidebar`.
- Item:
  - **36×36** tile, radius 8, with a `icon.20` glyph centred in it.
  - Label in `rail` (11/700), 4 px below the tile, centred.
  - Item pitch is **68 px** (top of one tile to the next).
- Selected item: tile filled with `onPrimary` at 20% (or `primary` on light surfaces), and the label at 100% opacity. Unselected labels are 80%.
- Badge: `badge` style, 18 tall, min width 18, horizontal padding 6, fill `error`. It overlaps the tile's top-right corner by 6 px.
- Bottom group (inbox, notifications, settings, profile): the same item size, separated from the top group by flexible space.

### 6.3 Sidebar

- Default width **320** (resizable 220 to 480). Background `sidebar`. Right edge is a 1 px `divider` at 30% opacity.
- Header row (workspace name):
  - Height 48, horizontal padding 16.
  - Name in `title.view` (18/700), with a 16 px chevron 4 px after it.
- Every row has a **28 px height**, an 8 px inset from the sidebar edges, and radius 6.
  - Section header row ("Channels", "Direct messages"):
    - Layout: 6 px left padding, a 20 px icon box (disclosure caret or section icon), 6 px gap, then the label in `body` (15/400) at 70%.
    - The trailing actions ("…", "new") are `hit.28` and appear on hover.
    - Sections are separated by 16 px.
  - Channel row:
    - Layout: 20 px left padding, a 20 px icon box (`#` glyph or lock), 8 px gap, then the name in `body`.
    - The trailing badge is right-aligned with 12 px right padding.
  - DM row: the same as a channel row, with an `avatar.20` (radius 4) in the icon box and a 6 px presence dot overlapping its bottom-right.
  - "Add channel" row: the same as a channel row. The icon box shows a 20 px `+` tile (radius 4, `onPrimary` at 20%).
- States:
  - Read: `onPrimary` 70%, regular.
  - Unread: `onPrimary` 100%, bold.
  - Selected: row filled with `primary` (white text, bold).
  - Hover: `onPrimary` at 10%.
- Unread badge: 18 tall, radius 9, `badge` style, fill `accent` (or `error` for mentions), min width 18, horizontal padding 6.

### 6.4 Conversation header

- Two rows, with a 1 px `divider` below the second.
- **Title row**: height **48**, horizontal padding 20.
  - Order: a 16 px star/favourite icon, 8 px gap, the title in `title.view` (18/700) with its `#` glyph in the same style, and for DMs an `avatar.24` before the name.
  - Right side: member avatars stack (3 × `avatar.20`, overlapping by 4) plus the count in `secondary.strong`, then `hit.28` icon buttons 4 px apart.
- **Tab row**: height **38**, horizontal padding 20.
  - Each tab: `icon.16`, 6 px gap, label in `secondary` (13), with 16 px between tabs.
  - Active tab: label in `secondary.strong` plus a **2 px** underline in `primary`, flush with the header divider.
- Call/Buzz button: a secondary button (see 6.9) at the small size: height 28, `secondary.strong` label, `icon.16`.

### 6.5 Message list

- Horizontal padding **20**. The list has no vertical gap between messages; spacing comes from each message's own padding.
- **Message**:
  - Padding 8 top and 8 bottom.
  - `avatar.36` (radius 8) at the left.
  - The content column starts **8 px** after the avatar, at 20 + 36 + 8 = **64 px** from the list edge.
- First line: the sender in `body.strong` (15/700), **8 px** gap, then the timestamp in `meta` (12) at 70%. Their baselines align.
- Body: `body` (15/400, line height 22), starting directly under the name line with no extra gap.
- Continuation (same sender within 5 minutes):
  - No avatar or name. Vertical padding is 2.
  - The time appears in `meta`, in the avatar column, on hover only.
- Hover: row background `textPrimary` at 4%. A floating action bar sits at the top-right, 8 px from the edge: a 32 px tall card, radius 8, 1 px border, with `hit.28` buttons.
- Mentions: an inline highlight with fill `#FFF5D1` (warning tint), radius 4 and horizontal padding 2, text in `body.strong`. Mentions of the current user use the same style.
- **Reactions**:
  - Placement: in a row 4 px under the body, with 4 px between pills.
  - Each pill: height **24**, radius 12, horizontal padding 8. It holds a 16 px emoji, a 4 px gap and the count in `badge` (12/700).
  - Default: fill `textPrimary` at 5%, no border.
  - Reacted by me: fill `primaryBg`, 1 px `primary` border, count in `primary`.
  - Add-reaction button: the same pill, icon only.
- **Date divider**:
  - A 1 px full-width `divider` line with a centred pill: height **28**, radius 14, horizontal padding 16, `secondary.strong` (13/700), white fill and a 1 px `divider` border.
  - The pill is sticky at the top of the list while scrolling.
  - Spacing: 8 px above and below the line.
- **System notice** ("joined the channel"): `secondary` (13) in `textSecondary`, aligned with the content column (64 px). No bubble, no avatar.

### 6.6 Composer

- Outer margin **20** left, right and bottom.
- Box: radius 8, 1 px border `borderOutline`. On focus the border is 1 px `primary`. Fill white.
- Layout, top to bottom:
  - An optional formatting toolbar row: height 36, horizontal padding 8, `hit.28` buttons with `icon.20`, 4 px apart.
  - The text field: `body` (15), padding 12 horizontal and 8 vertical, min 1 line, max 10 lines, then it scrolls.
  - A bottom action row: height 40, horizontal padding 8, `hit.28` buttons with `icon.20`, 4 px apart. The send button sits on the right as a 28×28 button with radius 6, `primary` fill when there is text, otherwise disabled.
- Collapsed height (one line, no toolbar) is **80**.
- Placeholder: "Message #channel" in `textHint`. Keyboard hints don't go in the placeholder.

### 6.7 DM list view

- Header: height 48, horizontal padding 16, title in `title.view`, trailing controls in `secondary`.
- Filter box: height **26**, radius 6, 1 px border, `secondary` text, margin 0 16 8.
- Row:
  - Height **74** for a one-line preview, or 96 when the preview takes two lines. Horizontal padding 16, with a 1 px `divider` between rows.
  - `avatar.36` (radius 8), 8 px gap, then a text column:
    - name in `body.strong`
    - preview in `body` at 70%, at most 2 lines
    - date in `secondary`, right-aligned on the name line
    - unread badge under the date
- Group DM avatar: two `avatar.24`s offset diagonally by 12 px, inside the 36 px box.

### 6.8 Menus and popovers

- Width **320** (workspace menu) or 240 (row and context menus). Radius 8, 1 px `divider` border, shadow `0 4 12 rgba(0,0,0,0.12)`, white fill.
- Vertical padding 8. Items are **28 tall** with 24 px horizontal padding, in `body` (15/400).
- Hover: fill `primary` with `onPrimary` text. Destructive items use `error` text.
- Dividers: 1 px `divider`, with 8 px vertical margin.
- Header card (workspace): padding 16 24, a 36 px logo tile (radius 8), 12 px gap, the name in `body.strong` and the domain in `secondary`.
- Autocomplete and pickers:
  - Rows are **32 tall** with 24 px horizontal padding: `avatar.20` (radius 4), 8 px gap, the name in `body.strong`, a 6 px presence dot, then the full name in `body` at 70%.
  - The selected row has a `textPrimary` 8% fill and shows a trailing "Enter" hint in `meta`.
  - The popup fill is `background`, with 12 px top and bottom padding.

### 6.9 Buttons and inputs

| Variant | Height | Padding | Text | Fill and border |
|---|---|---|---|---|
| Primary | 36 | 0 16 | `body.strong` (15/700) | `primary` fill, `onPrimary` text |
| Secondary | 36 | 0 12 | `body.strong` | white fill, 1 px `borderOutline`, `textPrimary` text |
| Small (any) | 28 | 0 12 | `secondary.strong` (13/700) | as above |
| Icon | 28×28 | none | — | transparent, hover `textPrimary` 6% |

- All buttons use radius 8. Icons in buttons are `icon.16` with an 8 px gap before the label.
- Text inputs and selects:
  - Height **36**, radius 8, 1 px `borderOutline` (focus: 2 px `primary`), text `body` (15), horizontal padding 12.
  - Labels above the field use `title.section`, with 8 px between label and field.

### 6.10 Dialogs

- Size: width **520** (standard) or **800** (settings-style with side navigation). Max height is 85% of the window.
- Shape: radius 12, padding **28**. Scrim black at 50%.
- Header row: title in `title.dialog` (22/700) and a close button (`hit.28` holding `icon.16`, 16 px glyph), aligned to the title's cap height. 24 px gap below the header.
- Side navigation (wide dialogs):
  - Column width 220. Items are **28 tall** with radius 6, padding 0 8, `icon.16`, a 8 px gap and a label in `body`. Item pitch 32.
  - Selected item: `primary` fill with `onPrimary` text.
- Content column starts 28 px after the navigation.
  - Section title: `title.view` (18/700).
  - Group title: `title.section` (15/700).
  - Body text: `body`.
  - Spacing: 32 px between groups, with a 1 px `divider` between them.
- Checkbox rows: 16 px box (radius 4), 8 px gap, label in `body`. Row pitch 28.

### 6.11 Notices and cards

- Inline notice card:
  - Shape: radius 8, padding 16, fill a tint (`primaryBg`, or the warning tint `#F4EDE4` for plan limits).
  - Content: title in `title.section`, body in `body`, then an optional primary button (36) 12 px below.
- Empty states:
  - Width: max 560, left-aligned with the content column (64 px), not centred.
  - Content: an illustration at most 80 px tall, the title in `title.dialog`, the body in `body`, 16 px between blocks.
  - Actions: buttons at the standard heights. No full-width hero buttons.

---

## 7. Colour usage

Colours stay Zedu's (`lib/core/theme/app_palette.dart`). Use them like this:

| Surface | Token |
|---|---|
| App top bar, left rail | `sidebar` |
| Sidebar | `sidebar` |
| Selected sidebar row, primary buttons, active tab underline, focus rings | `primary` |
| Main content background | `background` |
| Dividers and the header bottom border | `divider` |
| Input and card borders | `borderOutline` |
| Unread badges | `accent` (counts) / `error` (mentions) |
| Presence | `presenceActive` / `presenceAway` |

No `Color(0x…)` literals in widgets. If a colour is missing, such as the mention highlight or the warning tint, add it to `AppPalette` in both light and dark sets first.

---

## 8. Verification

Every PR that changes UI:

1. Run the app at **100% OS scaling and zoom 100%** (Ctrl+0), with the window at about 1300×840.
2. Screenshot the changed screen and attach it to the PR next to the closest `tests/reference_images/reference_0N.svg`.
3. Check the numbers that matter: row heights, font sizes, paddings. A value within ±1 px of the guide passes. Anything else is a bug, or needs a guide change in the same PR.
4. Golden tests for changed components use the token values, not literals.

| Reference | Shows |
|---|---|
| `reference_01.svg` | DM conversation, conversation header (DM), history notice card |
| `reference_02.svg` | Channel view: header with tabs, messages, mentions, reactions, date dividers, composer, full sidebar |
| `reference_03.svg` | DM list view, navigation rail (ignore the workspace-icon strip, see 6.1) |
| `reference_04.svg` | Workspace menu |
| `reference_05.svg` | Wide settings dialog with side navigation, selects, checkboxes |
| `reference_06.svg` | New message view with the people autocomplete |

---

## Migration

The tokens are not in code yet. The plan, one ticket per step:

1. Bundle Lato Black (900). Add `AppSpacing`, `AppRadii`, `AppSizes` and the text styles from section 2 to `lib/core/theme/`, exported through `theme.dart`. Map `AppTypography` to the table in section 2. Add the missing palette entries: mention highlight and warning tint.
2. Shell: left rail (50 → 70, with labels), sidebar rows (28 px fixed height, read/unread contrast). The title bar and app top bar stay as they are (see 6.1).
3. Message list and composer.
4. Conversation header and tabs.
5. Menus, dialogs, settings.
6. DM list, autocomplete, empty states.

Until a screen is migrated, don't restyle it in unrelated PRs.

---

## Gap analysis (December 2026)

These values were measured from main `bcc8f203` on Windows at 100% scaling and zoom, with a 1300×840 window. The screenshots are `tests/reference_images/zedu_0N.png`; they are local and gitignored.

| Area | Zedu today | Guide | Change |
|---|---|---|---|
| Left rail | 50 wide, 32 px tiles, 60 px pitch | 70 wide, 36 px tiles, 68 px pitch | Widen, larger tiles |
| Sidebar row pitch (channels) | **40 px** | **28 px** | Fixed 28 px rows |
| Sidebar row pitch (DMs) | 33 px | 28 px | Same as channels |
| Selected sidebar row | 3 px teal bar plus teal text, no fill | Full-row `primary` fill, white bold text | Restyle |
| Read and unread in the sidebar | All items look the same (white, regular) | Read 70%, unread 100% bold | Add contrast |
| Section headers | 15 bold, white | 15 regular, 70% | Lighter |
| Sidebar/content divider | About 4 px light band | 1 px | Thinner |
| Conversation header | 60 px, no tabs | 48 px title row plus 38 px tab row | Add tab row and resize |
| Message avatar | 32 px circle | 36 px rounded square, radius 8 | Resize and reshape |
| Sender name | About 14 px bold, upper-case display names | 15 px bold, names as entered | Size; stop upper-casing |
| Distance between one-line messages | **About 100 px** (avatar top to avatar top) | About 60 px (8 + 22 + 22 + 8) | Remove the extra bottom padding and the gaps |
| Same-sender grouping | Every message repeats the avatar and name | Continuations collapse | Add grouping |
| Date divider | Plain 12 px "Today" on a line | 28 px pill, 13 px bold, sticky | Restyle |
| Reaction pill | 22 px | 24 px | Resize |
| Composer | 133 px tall, 1.5 px `primary` border all the time, 16 px margin | 80 px collapsed, 1 px border (`primary` only on focus), 20 px margin | Slimmer; one composer for channels and DMs (they differ today) |
| Composer placeholder | Includes keyboard hints | Just "Message #channel" | Shorten |
| DM list row | 63 px, 14 px name, 12 px preview, circle avatar | 74 px, 15 px name, 15 px preview, rounded-square avatar | Larger text |
| DM filter | 32 px box plus two 32 px icon buttons | 26 px box | Slimmer |
| Workspace menu | Card with 56 px rows and buttons | List menu with 28 px rows, 15 px text | Rebuild as a menu |
| Settings | Full page; nav text about 11 to 13 px with a 42 px pitch; content titles about 14 px | Wide dialog or page with 28 px nav items, 15 px text; 18 px section titles | Larger, denser |
| Autocomplete row | 64 px, two lines (name plus email), 32 px circle | 32 px, one line, 20 px rounded square | Compact |
| Empty states | Centred, 28 px title, 120 px illustration | Left-aligned, 22 px title, illustration at most 80 px | Smaller |
| Font weights | `w500`/`w600` used, but only 400 and 700 are bundled; titles are 700 | 400, 700 and 900, all bundled; titles 900 | Bundle Lato Black; replace 500/600 |
| Literal sizes | 294 `fontSize:` literals, with 13 the most common (80); 77 `Color(0x…)` literals | Tokens only | Migrate per screen |
