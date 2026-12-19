# To-Do List App

Demo video: https://www.loom.com/share/31331c181faf4f3f8e61e8d9cdb20ca6

A simple two-screen to-do list app built with Flutter for my mobile development assignment. You can add todos with a note and an optional due date, tick them off, open one to edit it, and delete it (with an Undo button in case you deleted it by accident).

I used a maroon, beige and taupe palette from a moodboard I liked, and there is also a dark version.

## Screens

**1. Todo List (`/`)**
- Shows all todos with the title, a checkbox and the due date (if one is set)
- Tapping the checkbox marks a todo done or not done, and done todos show a struck-through title
- Tapping a todo opens its detail screen
- Each todo has a delete icon, and you can also swipe it to the left to delete it. A message with an Undo button appears after deleting
- The **+** button opens the detail screen for a new todo
- When the list is empty it shows a short message and an "Add your first todo" button
- Extras: filter by All, Active or Done, a progress bar, and a light/dark theme switch in the app bar

**2. Todo Detail (`/todo/:id` and `/todo/new`)**
- Fields: title (required), note (optional) and due date (optional, picked with `showDatePicker`)
- Save stores the todo and returns to the list. The Save button is disabled while the title is empty
- An existing todo also has a Delete button
- An id that doesn't exist shows "Todo not found"

## Animations

- New todos fade and slide into the list
- The progress bar fills smoothly when you finish a todo
- The title animates when it gets crossed out
- The theme button rotates and fades when you switch themes

## Tech used

- **Flutter** for the app
- **go_router** for navigation between the two screens
- **flutter_riverpod** for state management (the todo list, the filter, the theme mode, and actions like add, edit, toggle, delete and undo)

## Project structure

I followed the structure from Instructor Yonas's sample project.

```
lib/
  app/                    router, theme and theme mode provider
  domain/                 the Todo model and the repository interface
  features/
    todos/
      data/               where the todos are kept (in memory for now)
      presentation/       screens, providers and widgets
```

## How to run it

You need Flutter installed. From the project folder:

```
flutter pub get
flutter run -d chrome
flutter test
```

If the platform folders (android, ios, web and so on) are missing after cloning, run `flutter create . --project-name todo_app` once first.

## Keeping the data after a reload (shared_preferences)

Right now the todos only live in memory, so they disappear when the app restarts. I did not build persistence, but here is how I would add it with `shared_preferences`, a small package that saves simple key-value data on the device:

1. Add the package with `flutter pub add shared_preferences`.
2. Give the `Todo` model `toJson` and `fromJson` methods (the due date can be stored as an ISO text).
3. Write a `PrefsTodoRepository` that follows the same `TodoRepository` interface. Its `save` method turns the list into a JSON string and stores it with `prefs.setString('todos', ...)`. Its `load` method reads that string, or returns an empty list if nothing was saved yet.
4. In `main`, get the `SharedPreferences` instance before the app starts.
5. Give the new repository to Riverpod by overriding `todoRepoProvider` in the `ProviderScope`.

The screens and the `TodosNotifier` would not change, because they only depend on the repository interface.

## AI usage

I used an AI assistant to help me with this project. I want to be clear about what that means.

**What the AI did**
- It wrote the code for the app, based on the assignment instructions and Instructor Yonas's sample repository.
- It suggested the extra features (filters, the progress bar, the dark theme and the animations) and applied my color palette.
- It walked me through installing Flutter and setting up VS Code and Git, and helped me understand the messages I saw along the way.

**What I did**
- I read the assignment and the sample repo and decided what the app should include.
- I installed and set up Flutter on my own computer.
- I ran the app, tested every feature by hand, and ran `flutter analyze` and `flutter test`.
- I chose the colors and decided which features to keep.
- I recorded the demo video, put the project on GitHub and submitted it.

## Why I think this use is justified

I treated the AI like a tutor and a pair programmer, not a replacement for learning. This was my first time setting up Flutter on my machine, and having step-by-step help let me get a working project running instead of getting stuck on installation problems. I then tested the app myself, went through the code, and learned how Riverpod keeps the todo list in one place, how go_router moves between screens, and how the folder structure keeps each part of the app separate.

I know the final code was largely generated, and I am not claiming otherwise. I am being open about it here, I take responsibility for what I am submitting, and I am happy to explain how any part of it works.
