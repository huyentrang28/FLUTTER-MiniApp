# Expense Tracker App

A Flutter application for tracking daily expenses with local storage and data visualization.

## Features

- **Add/Edit/Delete Expenses**: Record daily expenses with title, amount, category, date, and description
- **Category Management**: Pre-defined categories (Food, Transport, Shopping, Entertainment, Health, Education, Bills, Other)
- **Local Storage**: Uses Hive for offline data persistence
- **Data Visualization**: Interactive charts using fl_chart
  - Pie Chart: Expense distribution by category
  - Bar Chart: Category-wise spending comparison
  - Line Chart: Daily spending trends
- **Statistics**: View total expenses, count, and top spending category
- **Filtering**: Filter expenses by time period (All, Today, This Week, This Month)
- **Modern UI**: Material Design 3 with light/dark theme support

## Technical Requirements

- **Local Storage**: Hive database for offline data persistence
- **Charts**: fl_chart for data visualization
- **Date Handling**: intl package for date formatting
- **State Management**: Built-in Flutter state management

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   ├── expense.dart         # Expense data model with Hive annotations
│   └── expense_category.dart # Category definitions and icons
├── services/
│   └── expense_service.dart  # Local storage service using Hive
├── screens/
│   ├── add_expense_screen.dart    # Add/Edit expense form
│   └── expense_list_screen.dart   # Main screen with statistics and charts
└── widgets/
    └── expense_charts.dart        # Chart components (Pie, Bar, Line)
```

## Dependencies

- `hive: ^2.2.3` - Local database
- `hive_flutter: ^1.1.0` - Hive Flutter integration
- `fl_chart: ^0.66.0` - Chart library
- `intl: ^0.19.0` - Date formatting
- `path_provider: ^2.1.1` - File system paths

## Getting Started

1. **Install dependencies**:
   ```bash
   flutter pub get
   ```

2. **Generate Hive adapters**:
   ```bash
   flutter packages pub run build_runner build
   ```

3. **Run the app**:
   ```bash
   flutter run
   ```

## Usage

1. **Adding Expenses**: Tap the floating action button to add a new expense
2. **Viewing Statistics**: The main screen shows total amount, expense count, and top category
3. **Charts**: Switch between Pie, Bar, and Line charts to visualize your spending
4. **Filtering**: Use the filter menu to view expenses by time period
5. **Editing**: Tap on an expense item and select "Edit" from the menu
6. **Deleting**: Tap on an expense item and select "Delete" from the menu

## Data Storage

All data is stored locally using Hive database, ensuring:
- **Offline functionality**: No internet connection required
- **Fast performance**: Local database queries
- **Data persistence**: Expenses are saved between app sessions
- **Privacy**: All data stays on your device

## Charts

The app includes three types of interactive charts:

1. **Pie Chart**: Shows expense distribution by category with percentages
2. **Bar Chart**: Compares spending across different categories
3. **Line Chart**: Displays daily spending trends over time

## Categories

Pre-defined expense categories with icons and colors:
- 🍽️ Food (Orange)
- 🚗 Transport (Blue)
- 🛍️ Shopping (Purple)
- 🎬 Entertainment (Red)
- 🏥 Health (Green)
- 🎓 Education (Indigo)
- 📄 Bills (Amber)
- 📁 Other (Grey)

## Screenshots

The app features a modern Material Design 3 interface with:
- Clean expense list with category icons
- Interactive statistics cards
- Swipeable chart views
- Intuitive add/edit forms
- Dark/light theme support

## Future Enhancements

Potential features for future versions:
- Export data to CSV/PDF
- Budget setting and tracking
- Recurring expenses
- Photo attachments
- Data backup/restore
- Multiple currency support
- Expense goals and alerts