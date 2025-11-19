# Using `envied` for Environment Variables

This guide explains how to set up and use the `envied` package for managing environment variables in your Flutter project.

---

## **Setup and Folder Structure**

1. **Install the `envied` package:**
   Add the following dependencies in your `pubspec.yaml`:
   ```yaml
   dependencies:
     envied: ^<latest_version>
   dev_dependencies:
     envied_generator: ^<latest_version>
     build_runner: ^<latest_version>
   ```

2. **Create the environment folder:**
   Inside your project, create an `env` folder at the root. This folder will contain the environment files:
   ```
   env/
   ├── .env.dev
   ├── .env.prod
   ├── .env.stage
   ```

   - `.env.dev` for development environment variables
   - `.env.prod` for production environment variables
   - `.env.stage` for staging environment variables

3. **Example content for `.env` files:**
   ```dotenv
   # .env.dev
   API_URL=https://api.dev.example.com
   API_KEY=dev_key
   ```

   ```dotenv
   # .env.prod
   API_URL=https://api.example.com
   API_KEY=prod_key
   ```

   ```dotenv
   # .env.stage
   API_URL=https://api.stage.example.com
   API_KEY=stage_key
   ```

---

## **Generate Environment Files**

Run the following commands every time you create or modify `.env` files:

1. **Clean your Flutter project:**
   ```bash
   flutter clean
   ```

2. **Get dependencies:**
   ```bash
   flutter pub get
   ```

3. **Clean up old generated files (if any):**
   ```bash
   dart run build_runner clean
   ```

4. **Generate new environment files:**
   ```bash
   dart run build_runner build -d
   ```

---


## **Implementing Environment Variables in Code**

### **1. Define an Environment Class**
Create a Dart file (e.g., `env.dart`) to define your environment variables:

```dart
import 'package:envied/envied.dart';

part 'env.g.dart';

@Envied(path: 'env/.env.dev') // Specify your default .env file
abstract class Env {
  @EnviedField(varName: 'API_URL')
  static const apiUrl = _Env.apiUrl;

  @EnviedField(varName: 'API_KEY')
  static const apiKey = _Env.apiKey;
}
```

- Adjust the `path` parameter in `@Envied()` to the `.env` file you want to use for the current environment.

### **2. Use Variables in App**
Access the variables in application via the `Env` class:

```dart
void main() {
  print('API URL: ${Env.apiUrl}');
  print('API Key: ${Env.apiKey}');
}
```

---

## **Switching Between Environments**

To switch environments (e.g., development, staging, production), change the `path` in the `@Envied()` annotation of your `Env` class:

```dart
@Envied(path: 'env/.env.prod') // For production
@Envied(path: 'env/.env.stage') // For staging
@Envied(path: 'env/.env.dev')  // For development
```

---

## **Best Practices for Handling Environment Files**

1. **Do Not Commit `.env` Files:**
   Add `.env` files to `.gitignore` to prevent them from being added to version control:
   ```
   env/.env.*
   ```

2. **Share Environment Files Securely:**
   Share the `.env` files with your team members using secure methods, such as:
   - Encrypted file-sharing tools
   - Password-protected cloud storage

3. **Backup Sensitive Data:**
   Keep a secure backup of your `.env` files in case they are accidentally deleted.

4. **Use CI/CD for Secure Environment Management:**
   For production environments, store your secrets (like API keys) in CI/CD pipelines or secure vaults instead of bundling them into app.

---

## **Benefits of Using `envied`**

- **Obfuscated Variables:** Environment variables are embedded into the compiled code, making them harder to extract.
- **Compile-Time Safety:** Missing or invalid variables are detected during build-time.
- **Environment Flexibility:** Easily switch between environments by changing the `.env` file path.

---

## **Troubleshooting**

- **File Not Found Error:**
  Ensure your `.env` files are correctly named and located inside the `env` folder.
  
- **Build Runner Issues:**
  Always run `flutter clean` and `dart run build_runner clean` before generating new files.

---
