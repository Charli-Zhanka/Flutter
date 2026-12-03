# Interview Questions — Practice 14

## 1. What is Flutter? ⭐

Flutter is a framework for building applications. I used Flutter to create my Users App. It allows me to build mobile applications with one codebase.

**File:** `lib/main.dart`

## 2. What is Dart? ⭐

Dart is a programming language. I used Dart to write all the application logic. It supports classes, objects, and asynchronous operations.

**File:** `lib/features/users/user.dart`

## 3. What is a REST API? ⭐

A REST API allows applications to communicate with a server. My application is designed to work with user data from an API. The app can send requests and receive responses.

**File:** `lib/features/users/`

## 4. What is a Repository?

A Repository is a place where data operations are managed. I used the repository approach for user data. It separates data access from the user interface.

**File:** `lib/features/users/fake_user_repository.dart`

## 5. What is Provider? ⭐

Provider is a state management solution for Flutter. I used it to manage application state. It helps widgets access and listen to data changes.

**File:** `lib/`

## 6. What is a Widget?

A Widget is a basic building block of Flutter interfaces. I used widgets to create screens and buttons. Widgets can be combined to build complex interfaces.

**File:** `lib/features/profile/profile_screen.dart`

## 7. What is StatefulWidget?

StatefulWidget is a widget that can change its state. It is useful when the interface needs to update. Flutter rebuilds the widget when its state changes.

**File:** `lib/features/profile/profile_screen.dart`

## 8. What is StatelessWidget?

StatelessWidget is a widget without mutable state. It is useful for static interface elements. It does not update itself when internal data changes.

**File:** `lib/`

## 9. What is JSON?

JSON is a format for storing and transferring data. It is commonly used by REST APIs. Applications can convert JSON data into Dart objects.

**File:** `lib/features/users/user.dart`

## 10. What is asynchronous programming? ⭐

Asynchronous programming allows tasks to run without blocking the application. It is useful for network requests and loading data. Dart uses Future and async/await for asynchronous operations.

**File:** `lib/features/users/`

## 11. What is Future?

Future represents a value that will be available later. It is useful when an application waits for data. I can use Future with async and await.

**File:** `lib/features/users/`

## 12. What is error handling?

Error handling helps an application respond to problems. My project includes API error handling. It helps prevent unexpected application crashes.

**File:** `lib/features/users/`

## 13. What is offline caching?

Offline caching stores data locally for later use. It helps users access previously saved information without an internet connection. It improves the user experience when the network is unavailable.

**File:** `lib/features/users/`

## 14. What is fake data mode?

Fake data mode uses test data instead of real server data. I used it to run and test the application without depending on an API. It makes development easier.

**File:** `lib/features/users/fake_user_repository.dart`

## 15. What is environment configuration?

Environment configuration stores settings for different application environments. My project uses environment settings for development and production. It helps change configuration without changing the main application code.

**File:** `lib/core/env.dart`

## 16. What is application signing?

Application signing verifies the identity of an application developer. I configured a signing key for the release build. It is important for distributing Android applications.

**File:** `android/app/build.gradle.kts`

## 17. What is code obfuscation?

Code obfuscation makes source code harder to understand. I used obfuscation when building the release APK. It helps protect the application code.

**File:** `android/app/build.gradle.kts`

## 18. What is unit testing? ⭐

Unit testing checks small parts of an application. I used Flutter tests to check my project. Tests help find errors before releasing an application.

**File:** `test/`

## 19. What is Git?

Git is a version control system. I used Git to track changes in my project. It helps me save versions and return to previous changes.

**File:** `.gitignore`

## 20. What is GitHub?

GitHub is a platform for hosting Git repositories. I uploaded my Flutter project to GitHub. It allows me to share code and publish releases.

**File:** `README.md`

---

## Important questions to practise first

- ⭐ What is Flutter?
- ⭐ What is Dart?
- ⭐ What is a REST API?
- ⭐ What is Provider?
- ⭐ What is asynchronous programming?
- ⭐ What is unit testing?
# My Project Stories

## 1. Bug Story ⭐

During development, I had errors in my Flutter project. Some classes and methods were not recognized. At first, I thought the problem was in the code. Then I checked imports and fixed the missing dependencies and methods. After that, the project worked correctly. Now I check errors step by step.

## 2. Design Decision ⭐

In my Users App, I used the Repository pattern. I chose this approach because it separates data operations from the user interface. It also makes the project easier to test and maintain. Another option was to put all data logic inside the screen, but this would make the code harder to manage.

## 3. What I Would Improve ⭐

If I had more time, I would improve my Users App. I would add more unit tests and improve the user interface. I would also make error messages clearer. These changes would make the application more comfortable and reliable.
