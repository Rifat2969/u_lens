# Design System Rules

## Colors

### Dynamic Colors
- **Primary Color:** `#464892` (`DynamicColors.primaryColor`)
- **Background Color:** `#F2F2F7` (`DynamicColors.backgroundColor`)

### Text Colors
- **Primary Text:** `#1C1C1E`
- **Secondary Text:** `#48484A`
- **Link/Action Text:** `#1F36C7`

### Status Colors
- **Success/Excellent:** `#ACF7B6` (Background), `#1C1C1E` (Text)
- **Progress Background:** `#E4E8F2`

## Typography

### Font Families
- **Primary Body:** `Fustat`
- **Headings/Titles:** `Archivo`
- **Handwritten/Secondary:** `Patrick Hand`

### Text Styles (`AppTextStyles`)

| Style Name | Font Family | Size | Weight | Color | Usage |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `appbarText` | Archivo | 20sp | w600 | White | Application Bar Titles |
| `bodyTitleText` | Archivo | 16sp | w600 | Primary (`#464892`) | Section Headers, Card Titles |
| `title` | Archivo | 16sp | w400 | `#1C1C1E` | Generic Titles |
| `bodyText` | Fustat | 14sp | w600 | `#1C1C1E` | Main Content, Values |
| `secondarytitleText` | Fustat | 14sp | w500 | `#48484A` | List Item Titles, Subheaders |
| `bodysubtitleText` | Fustat | 12sp | w400 | `#48484A` | Secondary Info, Labels |
| `secondaryText` | Patrick Hand | 14sp | w400 | `#1C1C1E` | Informal/Handwritten Notes |

## UI Components

### Cards & Containers
- **Background:** `Colors.white`
- **Border Radius:** `10.0` (Standard), `18.0` (Circular Elements)
- **Padding:** `20.0` (Standard Card Padding)

### Progress Indicators
- **Type:** `CircularPercentIndicator`
- **Radius:** Flexible (e.g., `14.width`)
- **Line Width:** `13.0`
- **Cap:** `CircularStrokeCap.round`

## Implementation Guidelines
1. **Always use** `AppTextStyles` for text elements. Do not hardcode text styles unless absolutely necessary for unique one-offs.
2. **Use** `DynamicColors` for branding consistency.
3. **Icons** should be SVG where possible, located in `assets/svg_icons/`.
