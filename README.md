# Practise Responsive App

## Overview
This project showcases best practices for building responsive user interfaces in Flutter. The app adjusts its layout and components based on device screen size, providing an optimal viewing experience across all platforms.

## Key Features
* <b>Responsive Design</b>: UI automatically adapts to mobile, tablet, and desktop screen sizes
* <b>Device Type Detection</b>: Smart breakpoint system to identify device types
* <b>Flexible Layouts</b>: Uses MediaQuery and LayoutBuilder for dynamic sizing
* <b>Scalable Components</b>: Responsive spacing, padding, and font sizes
* <b>Maximum Width Constraints</b>: Prevents content from becoming too wide on large screens

## Responsive Design Approach
### Breakpoints
The app uses the following breakpoints defined in DeviceHelper:

* Mobile: < 600px
* Tablet: 600px - 1200px
* Desktop: ≥ 1200px
  
Core Concepts Used:
1. MediaQuery: Retrieves device dimensions and adapts UI accordingly
2. LayoutBuilder: Provides constraints-based responsive layouts
3. Avoiding Fixed Widths: Components use relative sizing instead of hardcoded values
4. Maximum Width Limits: Prevents content from stretching too wide on large displays
5. Dynamic Spacing: Padding and spacing scale based on device type

## Project structure

```text
lib/
├── home_page.dart           # Main page with responsive sections
├── constants/
│   └── ui_constants.dart    # Responsive spacing and padding utilities
├── utils/
│   └── device_helper.dart   # Device detection and breakpoint logic
└── widgets/
    ├── app_button.dart      # Reusable button component
    └── app_text.dart        # Reusable text component
```

## Key Classes
### DeviceHelper
The DeviceHelper class provides utilities for device detection:

1. isMobile(context): Checks if device is mobile
2. isTablet(context): Checks if device is tablet
3. isDesktop(context): Checks if device is desktop
4. responsive<T>(): Returns different values based on device type
   
### HomePage
The HomePage demonstrates responsive layout implementation:

1. BannerSection: Hero section with responsive text and buttons
2. FeatureSection: Feature cards that reflow based on screen size
Mobile: Vertical stack
Tablet: 3 columns row layout
Desktop: 4 columns row layout

## Getting Started

### Prerequisites
* Flutter SDK (latest stable version)
* Dart SDK
* iOS/Android/Web development setup

### Installation
1. Clone the repository
2. Navigate to the project directory
3. Install dependencies

```text
flutter pub get
```

