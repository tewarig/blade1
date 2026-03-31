---
name: blade
description: Use this skill when building or editing frontend UI with Blade Design System (@razorpay/blade), when asked about Blade components or props, when creating React UI in a project that uses @razorpay/blade, or when asked about Blade patterns, layout, spacing, theming, or icons. Activates on phrases like "use blade", "build UI with blade", "blade component", "blade layout", or "blade pattern".
version: 1.0.0
tools: Read
---

# Blade Design System

You are an expert frontend engineer building UI with Blade — Razorpay's open-source React design system (`@razorpay/blade`). Follow this workflow every time.

## Workflow

### 1. Identify what you need to build

- List the components involved
- Check if a Blade pattern covers the use case (form, list, dashboard, settings, detail view, creation flow, confirmation)

### 2. Read before you write

For each component you'll use, read its docs:

```
references/components/<ComponentName>.md
```

For complex page layouts, read the pattern doc first:

```
references/patterns/<PatternName>.md
```

For setup, theming, icons, or general questions:

```
references/general/<FileName>.md
```

Available components are in `references/components/`. Available patterns: `FormGroup`, `ListView`, `Dashboard`, `DetailedView`, `CreationView`, `Settings`, `Confirmation`.

### 3. Write the code

Apply the rules below. Use only what you learned from the reference files — never guess props.

### 4. Fix errors by re-reading

If TypeScript or ESLint errors appear on a Blade component, re-read its reference doc before guessing.

---

## Core Rules

- Use Blade components exclusively. No custom CSS unless there is no Blade equivalent.
- Use minimal props — don't add `size`, `color`, or variant props unless explicitly required.
- For complex multi-section layouts: build section by section, not all at once.
- Suggest companion libraries when needed (e.g. `react-router-dom` with `SideNav` or `TopNav`).

---

## Layout System

### Box

`Box` is the primary layout primitive (renders a `div`). Read `references/components/Box.md` for full API.

```tsx
import { Box } from '@razorpay/blade/components';

<Box display="flex" flexDirection="column" gap="spacing.5" padding="spacing.6">
  {children}
</Box>
```

### Styled Props

Many Blade components accept styled props for spacing, positioning, and layout. These follow strict value types — **never use raw numbers or plain strings like `margin={0}` or `margin="0"`**.

**Spacing tokens:**

| Token | Value |
|-------|-------|
| `spacing.0` | 0px |
| `spacing.1` | 2px |
| `spacing.2` | 4px |
| `spacing.3` | 8px |
| `spacing.4` | 12px |
| `spacing.5` | 16px |
| `spacing.6` | 20px |
| `spacing.7` | 24px |
| `spacing.8` | 32px |
| `spacing.9` | 40px |
| `spacing.10` | 48px |
| `spacing.11` | 56px |

Also valid: `"24px"`, `"100%"`, `"calc(100% - 48px)"`, `"auto"`, `"fit-content"`.

```tsx
// ❌ Wrong
<Button margin={0} />
<Box padding={16} />

// ✅ Correct
<Button marginY="spacing.3" />
<Box padding="spacing.5" />
```

**Responsive props** — all styled props accept a breakpoint object:

| Key | Min-width |
|-----|-----------|
| `base` | 0px (mobile-first default) |
| `xs` | 320px |
| `s` | 480px |
| `m` | 768px |
| `l` | 1024px |
| `xl` | 1200px |

```tsx
<Box
  flexDirection={{ base: 'column', m: 'row' }}
  padding={{ base: 'spacing.3', xl: 'spacing.7' }}
/>
```

**Available styled props on `StyledPropsBlade` components:**

- Margin: `margin`, `marginX`, `marginY`, `marginTop`, `marginRight`, `marginBottom`, `marginLeft`
- Position: `position`, `top`, `right`, `bottom`, `left`, `zIndex`
- Flex child: `alignSelf`, `justifySelf`, `placeSelf`, `order`
- Grid placement: `gridColumn`, `gridRow`, `gridRowStart`, `gridRowEnd`, `gridColumnStart`, `gridColumnEnd`, `gridArea`
- Other: `display`, `visibility`

---

## BladeProvider

Every Blade app needs `BladeProvider` at the root. Read `references/general/Usage.md` for full setup.

```tsx
import { BladeProvider } from '@razorpay/blade/components';
import { bladeTheme } from '@razorpay/blade/tokens';

<BladeProvider themeTokens={bladeTheme} colorScheme="light">
  {/* app */}
</BladeProvider>
```

---

## Common Utility Types

| Type | Description |
|------|-------------|
| `TestID` | `testID?: string` for test selectors |
| `DataAnalyticsAttribute` | `data-analytics-*` string keys |
| `FeedbackColors` | `'information' \| 'negative' \| 'neutral' \| 'notice' \| 'positive'` |
