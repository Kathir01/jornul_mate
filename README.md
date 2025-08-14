# journal_mate

A Flutter-based journaling app with offline-first support and optional cloud sync.

## How to Run

1. **Install Flutter**  
   Make sure you have Flutter installed. See [Flutter installation guide](https://docs.flutter.dev/get-started/install).

2. **Clone the Project**

   ```sh
   clone
   cd journal_mate
   ```

3. **Install dependencies**

   ```sh
   flutter pub get
   ```

4. **Run the app**
   - For Android:
     ```sh
     flutter run
     ```
   - For iOS:
     ```sh
     flutter run
     ```

## How Offline/Online Sync is Handled

- **Offline-first:**  
  All journal entries are stored locally using Hive. You can create, update, and delete entries without an internet connection.

- **Online sync:**

  - The app has an "online" toggle (cloud icon in the UI).
  - When you go online, unsynced entries are marked as synced and (optionally) uploaded to the cloud (currently, the code marks them as synced; you can extend this to integrate with a backend).
  - The sync process is triggered manually by toggling the online status.

- **Sync logic:**
  - Each entry has an `isSynced` flag.
  - When online, all entries with `isSynced == false` are processed and marked as synced.

## Features

- Create, edit, and delete journal entries
- Attach images to entries
- Offline-first: all data is stored locally using Hive
- Manual online sync: mark entries as synced when online (cloud integration ready)
- Light and dark mode support
- Date-based entry organization
- Confirmation dialogs for destructive actions
- Share entries (using share_plus)

## Tech Stack & Packages Used

- **Flutter**: UI framework
- **Provider**: State management
- **Hive & hive_flutter**: Local NoSQL storage
- **Path Provider**: For file system paths
- **Image Picker**: Attach images from device
- **Google Fonts**: Custom fonts
- **Intl**: Date formatting
- **UUID**: Unique IDs for entries
- **Permission Handler**: Manage device permissions
- **Share Plus**: Share journal entries
