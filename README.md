# deguia_mobprog

## Lab Activity 1: Discussion

Instead of placing the image logic directly inside `newsfeed_card.dart` with a fixed `hasImage` check, I separated it into its own reusable widget called `PostImage` (`lib/widgets/post_image.dart`) that accepts an optional `imagePath`.

To make it work dynamically for posts both with and without an image:

- **When there is no image:** `PostImage` checks if `imagePath` is null or empty. If a post is text-only, it returns `SizedBox.shrink()`, which takes up zero space so the card adjusts naturally without leaving an empty gap.
- **When there is an image:** If an `imagePath` is provided, it displays the photo using Flutter's `Image` widget (`Image.asset` for local images in `assets/images/` or `Image.network` for online links) and sizes it cleanly to fit the card.

Separating this into its own widget keeps `newsfeed_card.dart` cleaner, easier to read, and reusable across different posts.

---

## Lab Activity 2: Discussion

### Managing Posts and Notifications Efficiently

Instead of manually hardcoding 10 `NewsfeedCard` widgets and 20 `NotificationWidget` items inside static `ListView` or `Column` layouts, I structured the data using lightweight typed data models and dynamic list builders:

- **Typed Data Models (`_PostData` and `_NotifData`):** I created structured helper classes in `newsfeed_screen.dart` and `notification_screen.dart` to store the properties for all 10 posts and 20 notifications cleanly in constant lists. This keeps the UI code separated from the dataset and prevents repetitive widget boilerplate.
- **Lazy Rendering with `ListView.builder` & `ListView.separated`:** In `NewsfeedScreen`, `ListView.builder` dynamically generates each `NewsfeedCard` on demand as the user scrolls. In `NotificationScreen`, replacing the static `Column` with `ListView.separated` renders all 20 notifications smoothly with automatic `Divider` spacing while keeping memory usage low.
- **Reusable Component Architecture:** Shared UI elements such as `UserAvatar` (which falls back to a default person icon when `userAvatar` is `null`), `PostImage`, and `CustomText` are modularized so updates to styling or fallback behavior apply automatically across all 10 posts and 20 notifications.

### How the Enhancement Was Accomplished

1. **Custom Theme & App Identity:** Updated `lib/constant.dart` with a custom color palette and configured dynamic app bar titles in `HomeScreen` alongside a 3-tab `BottomNavigationBar` (`Home`, `Notifications`, and `Profile`).
2. **Dynamic Content Scaling:** Expanded the newsfeed to 10 distinct posts (mixing image posts, text-only posts, custom avatars, and default profile icons) and scaled the notifications screen to 20 scrollable entries.
3. **Interactive Card States:** Implemented interactive like toggling and comment handling inside `NewsfeedCard` so each post responds dynamically to user interaction.

### Challenges Encountered and How They Were Addressed

- **Layout Overflow on Notifications Screen:** The initial `NotificationScreen` used a non-scrollable `Column`, which caused a `RenderFlex overflowed` error once expanded to 20 notifications. I resolved this by refactoring the layout into a scrollable `ListView.separated` widget.
- **Missing Profile Images for Additional Users:** Only a few character avatars were stored locally in `assets/images/`. Rather than duplicating the same photos across all 10 posts, I updated `UserAvatar` to accept a nullable `avatarPath` and display a default `Icons.person` icon whenever `userAvatar` is `null`.
- **Android Build & JDK/Gradle Compatibility:** Running the project on a newer Java environment (Java 25) initially caused Gradle and Android Gradle Plugin (AGP) compatibility errors. I resolved this by configuring the project to use OpenJDK 21 (`JavaVersion.VERSION_21`), aligning Gradle and AGP versions, and updating the Kotlin plugin configuration in `android/app/build.gradle.kts`.

---

## Lab Activity 3: Discussion

### Integrating Reusable Widgets into `ProfileScreen`

To build `ProfileScreen` (`lib/screens/profile_screen.dart`) without duplicating UI code, I imported and reused the existing modular widgets from `lib/widgets/` and connected the screen to `HomeScreen`'s `PageView` and `BottomNavigationBar`:

- **Header & Profile Actions (`CustomText` & `CustomButton`):** Used `CustomText` for the profile name, follower/following counters, and tab labels, paired with `CustomButton` (both filled and `'outlined'` variants) for the **Follow** and **Message** actions.
- **Posts Tab (`PostCard`):** Reused `PostCard` (formerly `NewsfeedCard`) inside `_posts()` to render user-specific wall posts with consistent card styling, timestamps, and like counters.
- **About Tab (`CustomInfo`):** Reused `CustomInfo` (formerly `NotificationWidget`) inside `_about()` to display structured personal details (Education, Certifications, and Interests) with matching avatar and typography formatting.
- **Photos Tab (`GridView.builder`):** Used `GridView.builder` with `SliverGridDelegateWithFixedCrossAxisCount` inside `_photos()` to render a responsive 2-column photo gallery with rounded corners and error/empty-path fallbacks.

### Challenges Encountered and How They Were Addressed

- **Supporting Both Asset and Network Images with Fallbacks:** Existing widgets like `CustomInfo` originally assumed `avatarImage` was always a non-null `NetworkImage`, which caused local asset paths (`assets/images/...`) and empty strings to fail. I addressed this by adding helper image-resolution logic (`_resolveImage` / `_getImageProvider`) across `ProfileScreen` and `CustomInfo` to automatically detect `http`/`https` URLs (`NetworkImage`), load local paths (`AssetImage`), and fall back to a default `Icons.person` icon when the value is null or empty.
- **State Persistence During Hot Reload:** When updating the dynamic `AppBar` title list (`_titles`) in `HomeScreen` to display my profile name on the third tab, Hot Reload preserved the old `State` list in memory. I resolved this by performing a full Hot Restart so `_HomeScreenState` reinitialized with the updated title list.
- **Registering New Local Assets:** Adding new profile and cover PNG files to `assets/images/` required declaring the asset folder in `pubspec.yaml` and running `flutter pub get` with a clean app rebuild so Flutter bundled the images properly.
