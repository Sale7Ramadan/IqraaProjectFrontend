# IQRA Equestrian Schools

Flutter Web/Mobile project for the IQRA Equestrian Schools system using Clean Architecture, Cubit/Bloc, Dio, GoRouter, GetIt, Flutter Secure Storage, JWT decoding, RTL Arabic UI, and responsive layouts.

## Project Structure

```text
lib/
  main.dart
  app/
    app.dart
    router/
      app_router.dart
      route_names.dart
    di/
      service_locator.dart
  core/
    constants/
      api_endpoints.dart
      app_constants.dart
    network/
      dio_client.dart
      auth_interceptor.dart
      api_exception.dart
    storage/
      token_storage.dart
    theme/
      app_theme.dart
      app_colors.dart
      app_text_styles.dart
    utils/
      jwt_helper.dart
      responsive.dart
    widgets/
      app_button.dart
      app_text_field.dart
      app_dropdown.dart
      app_loading.dart
      app_snackbar.dart
      app_shell.dart
      app_sidebar.dart
  features/
    auth/
    beneficiary/
    employee/
```

## Dependencies

The app uses:

```yaml
flutter_bloc
dio
go_router
flutter_secure_storage
get_it
jwt_decoder
equatable
```

## Run

```bash
flutter pub get
flutter run -d chrome
```

For mobile:

```bash
flutter run
```
