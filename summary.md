## IntelliJ IDEA Keymap (`IJ JPace C979`)

Custom keymap inheriting from **Default for GNOME**, designed for a split/ergonomic keyboard with a dedicated left-hand **`HYPR`** key (`Ctrl + Shift + Alt + Super`).

### Prerequisites (Linux / IntelliJ)

To allow IntelliJ's Java runtime on Linux to recognize `Super` (`Windows`) as a valid modifier inside chords (`meta-ctrl-alt-shift`), add the following line via **Help → Edit Custom Properties...** and restart the IDE:

```properties
keymap.windows.as.meta=true
```

---

### Single-Stroke `HYPR` Shortcuts (Active)

| Shortcut                           | Action (`Action ID`)                                           | Default GNOME Shortcut | Notes                                              |
|:-----------------------------------|:---------------------------------------------------------------|:-----------------------|:---------------------------------------------------|
| **`HYPR + Y`**                     | **Delete Line** (`EditorDeleteLine`)                           | `Ctrl + Y`             | Kept alongside `Ctrl + Y`.                         |
| **`HYPR + Backspace`**             | **Delete to Line Start** (`EditorDeleteToLineStart`)           | *(None)*               | Quick line-prefix cleanup.                         |
| **`HYPR + Delete`**                | **Delete to Line End** (`EditorDeleteToLineEnd`)               | *(None)*               | Quick line-suffix cleanup.                         |
| **`HYPR + ,`**                     | **Flip ','** (`FlipCommaIntention`)                            | *(None)*               | Swaps method arguments/elements at caret.          |
| **`HYPR + Up` / `Down`**           | **Previous / Next Occurrence** (`EditorSearchSession.*`)       | `F3` / `Shift + F3`    | Navigates matches inside an active search session. |
| **`HYPR + Numpad Left` / `Right`** | **Previous / Next Splitter** (`PrevSplitter` / `NextSplitter`) | *(None)*               | Moves focus between split editor panes.            |

---

### Two-Stroke `HYPR` Prefix Groups (Home Row: `J`, `K`, `L`)

#### 1. `HYPR + J` — Jump & Navigation

| New Shortcut      | Action (`Action ID`)                     | Default GNOME Shortcut | Why the Upgrade Helps                                                                         |
|:------------------|:-----------------------------------------|:-----------------------|:----------------------------------------------------------------------------------------------|
| **`HYPR + J, L`** | **Recent Locations** (`RecentLocations`) | `Ctrl + Shift + E`     | Easier on the left hand and avoids colliding with emoji input (`Ctrl + Shift + E` on Ubuntu). |
| **`HYPR + J, F`** | **Recent Files** (`RecentFiles`)         | `Ctrl + E`             | Keeps all history navigation grouped under `HYPR + J`.                                        |
| **`HYPR + J, S`** | **Select In...** (`SelectIn`)            | `Alt + F1`             | Replaces an awkward reach to `F1` (which GNOME also often intercepts).                        |
| **`HYPR + J, U`** | **Find Usages** (`FindUsages`)           | `Alt + F7`             | Eliminates the `F7` reach while keeping your hands on the home row.                           |

#### 2. `HYPR + K` — Kleanup & Refactor

| New Shortcut      | Action (`Action ID`)                            | Default GNOME Shortcut | Why the Upgrade Helps                                                                          |
|:------------------|:------------------------------------------------|:-----------------------|:-----------------------------------------------------------------------------------------------|
| **`HYPR + K, K`** | **Reformat Code** (`ReformatCode`)              | `Ctrl + Alt + L`       | Avoids the GNOME lock-screen shortcut (`Super + L` / `Ctrl + Alt + L`) with a fast double-tap. |
| **`HYPR + K, O`** | **Optimize Imports** (`OptimizeImports`)        | `Ctrl + Alt + O`       | Replaces an awkward pinky/ring stretch to `O` with a clean home-row prefix.                    |
| **`HYPR + K, R`** | **Rename** (`RenameElement`)                    | `Shift + F6`           | Replaces a top-row `F6` reach with a mnemonic `R`.                                             |
| **`HYPR + K, M`** | **Extract Method / Function** (`ExtractMethod`) | `Ctrl + Alt + M`       | Groups refactoring right alongside Rename (`R`) and Reformat (`K`).                            |

#### 3. `HYPR + L` — Launch, Run & Test

| New Shortcut      | Action (`Action ID`)                           | Default GNOME Shortcut | Why the Upgrade Helps                                                                           |
|:------------------|:-----------------------------------------------|:-----------------------|:------------------------------------------------------------------------------------------------|
| **`HYPR + L, T`** | **Run Context Configuration** (`RunClass`)     | `Ctrl + Shift + F10`   | Eliminates the wide `F10` stretch when running a single test method or class.                   |
| **`HYPR + L, F`** | **Rerun Failed Tests** (`RerunFailedTests`)    | *(None by default)*    | Gives a dedicated home-row shortcut to a high-frequency TDD action that has no default binding. |
| **`HYPR + L, D`** | **Debug Context Configuration** (`DebugClass`) | `Ctrl + Shift + F9`    | Replaces the awkward `F9` function-row chord with a mnemonic `D`.                               |
| **`HYPR + L, S`** | **Stop** (`Stop`)                              | `Ctrl + F2`            | Replaces the `F2` reach with a mnemonic `S` right on the home row.                              |
