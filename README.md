# deguia_mobprog

Lab Activity 1A: File Structuring | Design Pattern

## Lab Activity 1: discussion

**Laboratory Discussion: Discuss how you integrate the Image to the `newsfeed_card.dart` and make it dynamic whether it has an image or not.**

Instead of placing the image logic directly inside `newsfeed_card.dart` with a fixed `hasImage` check, I separated it into its own reusable widget called `PostImage` (`lib/widgets/post_image.dart`) that accepts an optional `imagePath`.

To make it work dynamically for posts both with and without an image:

- **When there is no image:** `PostImage` checks if `imagePath` is null or empty. If a post is text-only, it returns `SizedBox.shrink()`, which takes up zero space so the card adjusts naturally without leaving an empty gap.
- **When there is an image:** If an `imagePath` is provided, it displays the photo using Flutter's `Image` widget (`Image.asset` for local images in `assets/images/` or `Image.network` for online links) and sizes it cleanly to fit the card.

Separating this into its own widget keeps `newsfeed_card.dart` cleaner, easier to read, and reusable across different posts.
