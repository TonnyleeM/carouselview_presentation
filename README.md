# Flutter CarouselView Widget Demo

A Flutter demo showcasing the **CarouselView** widget through a real-world product gallery use case.

## Presentation Details

**Presentation Date:** Thursday, October 9th, 2024  
**Presentation Recording:** [View on Google Drive](https://drive.google.com/file/d/1lZTNCXEY7wqFF4K-ytHgXt1AxUnOHQbk/view?usp=sharing)

## Widget Overview

The `CarouselView` widget displays a scrollable list of items in a carousel format, perfect for showcasing products, images, or featured content in mobile applications.

## Getting Started

### Prerequisites
- Flutter SDK (version 3.0 or higher)
- Dart SDK
- An IDE (VS Code, Android Studio, or IntelliJ)

### Installation & Running

1. Clone this repository:
```bash
   git clone <your-repo-url>
   cd carouselview_presentation
```

2. Install dependencies:
```bash
   flutter pub get
```

3. Run the application:
```bash
   flutter run
```

## Three Key Attributes Demonstrated

### 1. **itemExtent**
   - Controls the width/size of each item in the carousel
   - Demonstrated in the code by setting different sizes for carousel items
   - Impact: Determines how much of each item is visible and affects scrolling behavior

### 2. **itemSnappingAlignment**
   - Defines where items snap to when scrolling stops (start, center, or end)
   - Shown by aligning items to specific positions within the viewport
   - Impact: Creates smooth, predictable stopping points for better UX

### 3. **children**
   - The list of widgets displayed in the carousel
   - Demonstrated by populating the carousel with multiple product/image cards
   - Impact: Defines the actual content users scroll through

## UI Screenshots

### Main Screen
![CarouselView Demo - Main Screen](screenshot1.png)
*Main screen showing Multi-browse layout (weighted) and Uncontained layout (fixed itemExtent) with navigation buttons*

### Hero Layout View
![CarouselView Demo - Hero Layout](screenshot2.png)
*Hero layout (weighted) view showcasing the featured carousel with larger center item and multi-browse layout*

## Real-World Use Case

This demo implements a product gallery carousel commonly seen in e-commerce apps, allowing users to browse through featured items with smooth horizontal scrolling and automatic snapping behavior.

## Code Structure
```
lib/
  ├── main.dart          # Main application entry point with CarouselView implementation
  └── ...
```

## Resources & References

- [Flutter CarouselView Documentation](https://api.flutter.dev/flutter/material/CarouselView-class.html)
- [Flutter Layout Widgets](https://docs.flutter.dev/ui/widgets/layout)

## Author

Presented as part of the Flutter Widget Presentation assignment.

---

**Note:** This project was created for educational purposes as part of a Flutter development course.
