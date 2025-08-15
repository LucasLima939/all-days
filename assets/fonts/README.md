# Fonts Directory

This directory contains the Inter font family used throughout the All Days app.

## Required Font Files

To complete the font setup, download the following Inter font files from [Google Fonts](https://fonts.google.com/specimen/Inter) and place them in this directory:

- `Inter-Regular.ttf` - Regular weight (400)
- `Inter-Medium.ttf` - Medium weight (500)
- `Inter-SemiBold.ttf` - Semi-bold weight (600)
- `Inter-Bold.ttf` - Bold weight (700)

## Download Instructions

1. Visit [Google Fonts - Inter](https://fonts.google.com/specimen/Inter)
2. Click "Download family"
3. Extract the downloaded ZIP file
4. Copy the required `.ttf` files to this directory

## Alternative: Use Google Fonts Package

If you prefer to use the Google Fonts package instead of local font files:

1. Add `google_fonts: ^6.1.0` to your `pubspec.yaml` dependencies
2. Remove the `fonts` section from `pubspec.yaml`
3. Use `GoogleFonts.inter()` in your app theme

## Usage in App

The Inter font family is configured in the app theme and can be used throughout the application for consistent typography. 