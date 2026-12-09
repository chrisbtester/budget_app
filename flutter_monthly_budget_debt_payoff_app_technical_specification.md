# Technical Specification & Implementation Plan: Cross-Platform Personal Budget & Debt Tracker

## 1. Project Overview
* **App Name:** AuraBudget (Placeholder)
* **Target Platforms:** iOS, Android, Linux Desktop
* **Framework:** Flutter (Latest Stable SDK, Dart 3.x+)
* **Architecture:** Feature-First Clean Architecture with MVVM / Riverpod state management.
* **Primary Objective:** A privacy-first, offline-capable personal finance application that tracks monthly income, categorical spending, financial savings goals, and calculates debt payoff timelines (Avalanche & Snowball methods).

---

## 2. Tech Stack & Dependencies (`pubspec.yaml`)
To ensure seamless compilation across **iOS, Android, and Linux** without native platform friction, strictly adhere to the following packages:

* **State Management:** `flutter_riverpod` + `riverpod_annotation` (with `build_runner` & `riverpod_generator`)
* **Local Persistence (SQLite):** `drift` + `sqlite3_flutter_libs` + `path_provider` + `path`
  * *Why Drift?* Type-safe SQL, reactive streams, and native compilation across iOS, Android, and Linux via `sqlite3_flutter_libs`.
* **Routing:** `go_router`
* **Data Visualization:** `fl_chart` (Pure Dart charts; works identically on mobile and desktop).
* **Formatting & Localization:** `intl` (Currency and date formatting).
* **Icons:** `lucide_icons_flutter` or standard `material` icons.
* **Functional/Code Gen:** `freezed_annotation` + `freezed` + `json_serializable`.

---

## 3. Directory Structure (Feature-First)
Instruct the agent to scaffold the `lib/` directory exactly as follows:

```text
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/
│   │   └── app_constants.dart
│   ├── database/
│   │   ├── app_database.dart         # Drift database definition & DAOs
│   │   └── app_database.g.dart
│   ├── theme/
│   │   └── app_theme.dart            # Material 3 Light/Dark themes
│   └── utils/
│       ├── currency_formatter.dart
│       └── financial_math.dart       # Pure Dart amortization & goal formulas
├── shared/
│   └── widgets/
│       ├── responsive_scaffold.dart  # Adaptive NavigationBar (Mobile) vs NavigationRail (Linux)
│       └── summary_card.dart
└── features/
    ├── dashboard/
    │   ├── presentation/
    │   │   └── dashboard_screen.dart
    │   └── providers/
    │       └── dashboard_providers.dart
    ├── budget/
    │   ├── data/
    │   │   └── budget_repository.dart
    │   ├── presentation/
    │   │   ├── budget_screen.dart
    │   │   └── widgets/
    │   │       ├── add_transaction_modal.dart
    │   │       └── category_progress_tile.dart
    │   └── providers/
    │       └── budget_providers.dart
    ├── goals/
    │   ├── data/
    │   │   └── goals_repository.dart
    │   ├── presentation/
    │   │   └── goals_screen.dart
    │   └── providers/
    │       └── goals_providers.dart
    └── debt/
        ├── data/
        │   └── debt_repository.dart
        ├── presentation/
        │   ├── debt_screen.dart
        │   └── widgets/
        │       └── payoff_timeline_chart.dart
        └── providers/
            └── debt_providers.dart
```

---

## 4. Database Schema (Drift / SQLite)
Define these 5 core tables in `lib/core/database/app_database.dart`. Store all monetary values as **integers in cents** (`int`) to prevent floating-point rounding errors (e.g., `$10.50` = `1050`).

### 4.1 `MonthlyIncome`
* `id`: `IntColumn` (Auto-increment PK)
* `monthYear`: `TextColumn` (Format: `'YYYY-MM'`, e.g., `'2026-12'`, Indexed)
* `sourceName`: `TextColumn` (e.g., "Primary Salary", "Freelance")
* `amountCents`: `IntColumn`

### 4.2 `Categories`
* `id`: `IntColumn` (Auto-increment PK)
* `name`: `TextColumn` (e.g., "Housing", "Groceries", "Utilities", "Entertainment")
* `iconCodePoint`: `IntColumn`
* `colorHex`: `IntColumn`
* `defaultMonthlyLimitCents`: `IntColumn`
* `isArchived`: `BoolColumn` (Default: `false`)

### 4.3 `MonthlyCategoryBudgets`
*Allows overriding default limits for specific months.*
* `id`: `IntColumn` (Auto-increment PK)
* `categoryId`: `IntColumn` (FK -> `Categories.id`)
* `monthYear`: `TextColumn` (Format: `'YYYY-MM'`)
* `allocatedCents`: `IntColumn`
* *Unique Constraint:* `(categoryId, monthYear)`

### 4.4 `Transactions`
* `id`: `IntColumn` (Auto-increment PK)
* `categoryId`: `IntColumn` (FK -> `Categories.id`)
* `amountCents`: `IntColumn`
* `title`: `TextColumn`
* `date`: `DateTimeColumn`
* `monthYear`: `TextColumn` (Format: `'YYYY-MM'`, derived on insert for fast querying)
* `notes`: `TextColumn` (Nullable)

### 4.5 `FinancialGoals`
* `id`: `IntColumn` (Auto-increment PK)
* `name`: `TextColumn` (e.g., "Emergency Fund", "New Car")
* `targetAmountCents`: `IntColumn`
* `currentSavedCents`: `IntColumn`
* `monthlyContributionCents`: `IntColumn`
* `targetDate`: `DateTimeColumn` (Nullable)

### 4.6 `Debts`
* `id`: `IntColumn` (Auto-increment PK)
* `name`: `TextColumn` (e.g., "Chase Sapphire", "Auto Loan")
* `currentBalanceCents`: `IntColumn`
* `aprBasisPoints`: `IntColumn` (e.g., `1999` = `19.99%` APR)
* `minimumPaymentCents`: `IntColumn`
* `extraMonthlyPaymentCents`: `IntColumn` (Default: `0`)

---

## 5. Core Financial Logic (`lib/core/utils/financial_math.dart`)
Implement these pure, unit-testable functions:

### 5.1 Debt Payoff Calculator (Individual & Aggregate)
* **Monthly Interest Rate ($r$):** 
  $$r = \frac{\text{aprBasisPoints}}{10000 \times 12}$$
* **Months to Payoff ($N$):**
  Given balance $B$ and total monthly payment $P = \text{minimumPayment} + \text{extraPayment}$:
  * If $P \le B \times r$: Return `PayoffResult.infinite()` (Payment does not cover monthly interest; warn user in UI).
  * If $r == 0$: $N = \lceil \frac{B}{P} \rceil$.
  * Otherwise:
    $$N = \left\lceil \frac{-\ln\left(1 - \frac{r \cdot B}{P}\right)}{\ln(1 + r)} \right\rceil$$
* **Amortization Schedule Generator:**
  Generate a `List<MonthlyDebtSnapshot>` containing `{int monthIndex, DateTime date, int remainingBalanceCents, int interestPaidCents, int principalPaidCents}` until `remainingBalanceCents == 0`.
* **Snowball vs. Avalanche Simulator:**
  Accept a `List<Debt>` and a global `extraBudgetCents`. Simulate month-by-month payments:
  * **Avalanche:** Sort active debts descending by `aprBasisPoints`. Apply all extra funds + rolled-over minimums from paid-off debts to the highest APR debt.
  * **Snowball:** Sort active debts ascending by `currentBalanceCents`. Apply all extra funds + rolled-over minimums to the smallest balance debt.

### 5.2 Financial Goal Projection
* **Remaining Needed:** $R = \max(0, \text{targetAmountCents} - \text{currentSavedCents})$.
* **Months Remaining:**
  * If $\text{monthlyContributionCents} \le 0$: Return `null` (Indefinite).
  * Else: $\lceil R / \text{monthlyContributionCents} \rceil$.
* **Projected Completion Date:** `DateTime.now()` + calculated months.

---

## 6. UI/UX & Multi-Platform Layout Requirements

### 6.1 Responsive Shell (`responsive_scaffold.dart`)
Because this targets **iOS, Android, and Linux**, the navigation must adapt dynamically using `LayoutBuilder`:
* **Mobile (`width < 700px` - iOS/Android):** Bottom `NavigationBar` with 4 destinations (Dashboard, Budget, Goals, Debt) + Floating Action Button (FAB) for quick expense entry.
* **Desktop (`width >= 700px` - Linux):** Persistent left `NavigationRail` with extended labels on wide screens (`width >= 1100px`), top-level action buttons, and constrained max-width (`1200px`) centered content containers so cards do not stretch awkwardly on ultrawide Linux monitors.

### 6.2 Platform-Specific Considerations
* **Linux:** 
  * Ensure window minimum size constraints are set via `window_manager` (optional) or standard GTK window hints so UI elements never overflow.
  * Support keyboard shortcuts (e.g., `Ctrl+N` / `Cmd+N` to open the "Add Transaction" modal) and right-click context menus / hover states on desktop list tiles.
* **iOS / Android:** 
  * Respect `SafeArea` insets.
  * Use `TextInputType.numberWithOptions(decimal: true)` with input formatters for currency fields.

### 6.3 Screen Specifications
1. **Month Selector Header (Global across Dashboard & Budget):**
   * `< [December 2026] >` stepper allowing effortless navigation between past, current, and future months.
2. **Dashboard Screen:**
   * **Top KPI Row:** Total Monthly Income | Total Spent | Remaining Unallocated Cash (Income - Expenses - Debt Minimums - Goal Contributions).
   * **Categorical Breakdown:** Donut/Pie chart (`fl_chart`) showing spending distribution by category.
   * **Debt & Goal Snapshot Cards:** Quick progress bars for top financial goals and total debt-free date.
3. **Budget Screen (Month-by-Month):**
   * **Income Section:** Collapsible card to add/edit income sources for the selected month.
   * **Category List:** Progress bars (`Spent / Allocated`) turning amber at 85% and red at >100%. Tapping a category filters transactions for that category; a trailing button lets users edit that month's budget limit.
   * **Transaction Ledger:** Chronological list of expenses for the selected month with swipe-to-delete (mobile) and delete icon button (Linux desktop).
4. **Goals Screen:**
   * Grid/List of savings goals with circular or linear progress indicators, manual "+ Add Funds" quick action, and calculated "Estimated Completion: [Month Year]" badge.
5. **Debt Payoff Screen:**
   * **Summary Header:** Total Debt Balance, Total Monthly Minimums, Estimated Debt-Free Date, and Total Interest Saved.
   * **Strategy Toggle:** Segmented button switching between `Snowball` (Lowest Balance) and `Avalanche` (Highest APR) + a slider/input for "Extra Monthly Debt Payment" to interactively see how paying an extra $100/mo reduces the payoff timeline in real time.
   * **Payoff Trajectory Chart:** Line chart (`fl_chart`) projecting total balance over time down to `$0`.
   * **Individual Debt Cards:** Shows Balance, APR %, Minimum Payment, and individual payoff month count.

---

## 7. Step-by-Step Execution Plan for Agentic Coder

Follow this sequential build order. Validate compilation (`flutter analyze` and `flutter test`) after each phase:

1. **Phase 1: Project Initialization & Dependencies**
   * Run `flutter create --platforms=ios,android,linux aura_budget`
   * Add all dependencies listed in Section 2 to `pubspec.yaml`.
   * Configure `MaterialApp.router` with Material 3 light/dark themes in `app_theme.dart`.
2. **Phase 2: Database & Seed Data**
   * Implement Drift tables and DAOs in `app_database.dart`.
   * Run `dart run build_runner build --delete-conflicting-outputs`.
   * Create a first-launch database seeder that populates default categories (Housing, Food & Groceries, Transportation, Utilities, Entertainment, Healthcare, Savings).
3. **Phase 3: Core Financial Math & Unit Tests**
   * Implement `financial_math.dart` (Amortization, Avalanche/Snowball engines, Goal projections).
   * Write comprehensive unit tests in `test/financial_math_test.dart` verifying edge cases (0% APR, minimum payment lower than monthly interest, multi-debt rollover).
4. **Phase 4: Adaptive Navigation & State Providers**
   * Implement `selectedMonthProvider` (defaults to `DateTime.now()` formatted as `'YYYY-MM'`).
   * Build `responsive_scaffold.dart` and configure `GoRouter` routes (`/dashboard`, `/budget`, `/goals`, `/debt`).
5. **Phase 5: Feature Implementation**
   * Implement **Budget & Income Screen** (CRUD for monthly income, category limits, and transactions).
   * Implement **Goals Screen** (CRUD for goals + contribution tracking).
   * Implement **Debt Screen** (CRUD for debts + interactive Avalanche/Snowball payoff simulator & `fl_chart` trajectory graph).
   * Implement **Dashboard Screen** aggregating streams from Income, Transactions, Goals, and Debt.
6. **Phase 6: Linux & Mobile Verification**
   * Build and run on Linux (`flutter run -d linux`) to verify desktop mouse hover states, keyboard input, and wide-screen layout constraints.
   * Verify mobile portrait layout via widget tests at `375x812` (iPhone) and `412x915` (Android) viewports.