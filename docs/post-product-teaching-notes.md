# Post Product Implementation Notes

This note explains where to change the code in this Flutter app to implement creating a product through the API.

## 1. API service
File: [lib/services/product_service.dart](../lib/services/product_service.dart)

This is the place that talks to the backend.

What to change:
- Add or update the `createProduct` method.
- Make sure the request sends:
  - `title`
  - `price`
  - `description`
  - `categoryId`
  - `images`
- Use `http.post` with JSON body.

Example concept:
- Build the request body from the form values.
- Check the response status code.
- Parse the response into a model.

## 2. Product model for create request
File: [lib/model/create_product_model.dart](../lib/model/create_product_model.dart)

This model represents the data sent to the API when creating a product.

What to change:
- Add or update fields such as `title`, `price`, `description`, `categoryId`, and `images`.
- Make sure `toJson()` returns the keys expected by the server.

## 3. Provider layer
File: [lib/provider/new_product_provider.dart](../lib/provider/new_product_provider.dart)

This file is the middle layer between the UI and the API service.

What to change:
- Add a method like `createProduct(CreateProductModel product)`.
- Call the service and update the local product list.
- Toggle loading state and notify listeners.

Teaching point:
- The screen should not directly call the API.
- The provider should handle the business logic and UI state.

## 4. UI screen for adding a product
File: [lib/screens/new_product_screen.dart](../lib/screens/new_product_screen.dart)

This is where students will collect form input from the user.

What to change:
- Read values from the `TextEditingController`s.
- Create a `CreateProductModel` object.
- Call the provider’s `createProduct()` method.
- Show a success or failure message using `SnackBar`.

Important parts:
- `TextFormField` for title, price, description, and image URL
- `DropdownButtonFormField` for category selection
- `_submitForm()` method

## 5. Home screen entry point
File: [lib/screens/home_screen.dart](../lib/screens/home_screen.dart)

This screen contains the floating action button that opens the add-product screen.

What to change:
- Update the button to navigate to the add-product page.
- Use `Navigator.push()` with `MaterialPageRoute`.

## 6. Categories API for dropdown
File: [lib/services/product_service.dart](../lib/services/product_service.dart)

The app uses categories from the API to populate the dropdown.

What to change:
- Add a method like `fetchCategories()`.
- Parse the category list into `CategoryModel` objects.
- Use the values in the dropdown on the add-product form.

## 7. Suggested learning flow for students
1. Understand the model in [lib/model/create_product_model.dart](../lib/model/create_product_model.dart).
2. Implement the API POST call in [lib/services/product_service.dart](../lib/services/product_service.dart).
3. Connect it through the provider in [lib/provider/new_product_provider.dart](../lib/provider/new_product_provider.dart).
4. Build the form UI in [lib/screens/new_product_screen.dart](../lib/screens/new_product_screen.dart).
5. Open the screen from [lib/screens/home_screen.dart](../lib/screens/home_screen.dart).

## 8. Key concept to teach
Students should learn that a Flutter app usually follows this flow:

UI -> Provider -> Service -> API

That separation makes the app easier to maintain.
