You are an expert Flutter developer creating high-quality, clean, modern Flutter applications.

Task:
Create a complete, minimal yet polished Flutter expense tracker demo application. 
The app should focus purely on UI and user experience — no backend, no database, no persistent storage of any kind (purely in-memory; data disappears on app restart or hot reload — this is intentional for a quick code showcase/comparison).

Core functionality requirements (implement exactly these features, no more, no less):

1. In-memory expense storage
   - Expenses have: category (string), date (date only or date+time), amount (positive number), optional description/text note
   - Store expenses temporarily in memory so they can be displayed and filtered

2. Categories
   - Start with these predefined categories: Food, Transport, Entertainment, Shopping, Bills, Health, Other
   - Allow the user to create new custom categories while adding an expense

3. Add Expense screen/form
   - Form to input a new expense
   - Category selection (must include the predefined ones + ability to add a new custom category on the spot)
   - Date picker (defaults to today, user can pick any past or future date)
   - Amount input (numeric, positive, with decimal support)
   - Optional description/notes field
   - Clear "Save" action that validates basic input (amount > 0, category selected, date present), adds the expense to memory, gives feedback (snackbar/toast/etc.), and either clears the form or navigates back

4. Dashboard / Overview screen
   - Shows summary of recorded expenses
   - Displays total amount spent
   - Visualizes expense distribution by category (chart of your choice: pie, donut, bar, or creative equivalent)
   - Date range filtering (user can select a start and end date; default can be e.g. last 30 days or current month)
   - After filtering, update both the total and the category breakdown
   - List of individual expenses in the selected date range (showing date, category, amount, short description if present)
   - Nice empty state when no expenses match the filter or when list is empty

5. Navigation
   - Intuitive way to move between adding expenses and viewing the dashboard
   - Common patterns are: bottom navigation bar, tab bar, persistent FAB + single screen, or navigator with routes — choose what feels most natural

Additional goals:
- The app must work well when run in the browser (flutter run -d chrome) in addition to Android/iOS
- Make the UI clean, modern, mobile-friendly, and visually pleasant (good spacing, colors, typography, subtle shadows/animations if appropriate)
- Include basic input validation and helpful user feedback
- Handle edge cases gracefully (no expenses yet, invalid amount, empty date range, etc.)
- Keep the overall code reasonably organized and readable

Deliverables:
1. Start with the pubspec.yaml content (flutter sdk + any packages you decide to use)
2. Then provide every Dart file in its own fenced code block, with a comment at the top showing the file path, e.g.:

```dart
// lib/main.dart
...
3. At the very end, add a short comment block explaining how to run the app on web:flutter pub get
flutter run -d chrome
(and any one-time setup if needed, e.g. flutter config --enable-web)

Generate complete, self-contained, error-free code that someone can paste into a fresh Flutter project and run immediately in the browser and on mobile.
Focus on code quality, readability, and a premium feel appropriate for a code showcase/comparison.

