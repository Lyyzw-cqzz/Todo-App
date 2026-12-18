# To-Do List App
Demo video: https://www.loom.com/share/31331c181faf4f3f8e61e8d9cdb20ca6

A simple to-do list app built with Flutter for my mobile development assignment. You can add tasks, tick them off, open one to read the details, edit it, and swipe it away if you change your mind (with an Undo button in case you swiped by accident).

I used the maroon, beige and taupe palette from a moodboard I liked, so the app has a warm, calm look. There is also a dark version.

## What it can do

The app has two screens: the home screen with the list, and a details screen for a single task.

- See all your tasks on the home screen, with the newest one always at the top
- Add a task from a bottom sheet with a title (required) and a description (optional)
- Tick a task to mark it as done, and its title gets crossed out
- Tap a task to open the details screen with the full title and description
- Edit a task from the details screen (it opens the same bottom sheet)
- Swipe a task to the left to delete it, then tap Undo to bring it back
- Filter the list by All, Active or Done
- See a progress bar showing how many tasks are finished
- Switch between a light and a dark theme with the button in the app bar

## Animations

- New tasks fade and slide into the list
- The progress bar fills smoothly when you finish a task
- The task title animates when it gets crossed out
- The title flies from the list to the details screen (a Hero animation)
- The theme button rotates and fades when you switch themes

## Tech used

- **Flutter** for the app itself
- **go_router** for moving between the two screens
- **flutter_riverpod** for state management (the task list, the filter, the theme mode and all the actions like add, edit, toggle, delete and undo)

## Project structure

I followed the structure from Instructor Yonas's sample project.

```
lib/
  app/                    router, theme and theme mode provider
  domain/                 the Todo model and the repository interface
  features/
    todos/
      data/               where the tasks are kept (in memory for now)
      presentation/       screens, providers and widgets
```

## How to run it

You need Flutter installed. Then, from the project folder:

```
flutter pub get
flutter run -d chrome
```

To run the test:

```
flutter test
```

If the platform folders (android, ios, web and so on) are missing after cloning, run `flutter create . --project-name todo_app` once first.

## Keeping the data after a reload (shared_preferences)

Right now the tasks only live in memory, so they disappear when the app restarts. I did not build persistence, but here is how I would add it with `shared_preferences`, a small package that saves simple key-value data on the device:

1. Add the package with `flutter pub add shared_preferences`.
2. Give the `Todo` model `toJson` and `fromJson` methods so it can be turned into text and back.
3. Write a new `PrefsTodoRepository` that follows the same `TodoRepository` interface. Its `save` method would turn the list into a JSON string and store it with `prefs.setString('todos', ...)`. Its `load` method would read that string, or return an empty list if nothing was saved yet.
4. In `main`, get the `SharedPreferences` instance before the app starts.
5. Hand the new repository to Riverpod by overriding `todoRepoProvider` in the `ProviderScope`.

The screens and the `TodosNotifier` would not need to change, because they only depend on the repository interface. That is the main reason the code is split into layers.

## AI usage

I used an AI assistant to help me with this project. I want to be clear about what that means.

**What the AI did**
- It wrote the code for the app, based on the assignment instructions and Instructor Yonas's sample repository.
- It suggested the extra features (filters, the progress bar, swipe to delete with Undo, the dark theme and the animations) and applied my color palette.
- It walked me through installing Flutter and setting up VS Code and Git, and helped me understand the messages I saw along the way.

**What I did**
- I read the assignment and the sample repo and decided what the app should include.
- I installed and set up Flutter on my own computer.
- I ran the app, tested every feature by hand, and ran `flutter analyze` and `flutter test`.
- I chose the colors and decided which features to keep.
- I put the project on GitHub and submitted it.

## Why I think this use is justified

I treated the AI like a tutor and a pair programmer, not a replacement for learning. This was my first time setting up Flutter on my machine, and having step-by-step help let me get a working project running instead of getting stuck on installation problems. I then tested the app myself, went through the code, and learned how Riverpod keeps the task list in one place, how go_router moves between screens, and how the folder structure keeps each part of the app separate.

I know the final code was largely generated, and I am not claiming otherwise. I am being open about it here, I take responsibility for what I am submitting, and I am happy to explain how any part of it works.
