# Bit-Coin-Tracker-Flutter

A real-time cryptocurrency price tracker built with Flutter that enables users to monitor Bitcoin, Ethereum, and Litecoin prices across 21 different global currencies with a seamless, platform-native user experience.

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Project Structure](#project-structure)
- [Usage](#usage)
- [Configuration](#configuration)
- [API Reference](#api-reference)
- [Known Issues](#known-issues)
- [Future Enhancements](#future-enhancements)
- [Contributing](#contributing)
- [License](#license)

## Overview

Bit-Coin-Tracker-Flutter is a cross-platform mobile application that provides real-time cryptocurrency pricing data. The app leverages the Bitcoin Average API to deliver accurate, up-to-date price information for three major cryptocurrencies across 21 fiat currencies worldwide. Built entirely with Flutter, it offers a native experience on both iOS and Android platforms with platform-specific UI components.

**Target Audience:** Cryptocurrency enthusiasts, traders, and investors seeking a lightweight, fast, and intuitive way to track crypto prices on mobile devices.

## Features

- **Real-Time Price Tracking**: Monitor live prices for Bitcoin (BTC), Ethereum (ETH), and Litecoin (LTC)
- **Multi-Currency Support**: Convert cryptocurrency prices to 21 different fiat currencies including USD, EUR, GBP, JPY, INR, AUD, and more
- **Platform-Native UI**: 
  - iOS: Smooth CupertinoPicker for currency selection
  - Android: Native DropdownButton menu
- **Clean Card-Based Design**: Intuitive UI with visually distinct cards displaying price information
- **Asynchronous Data Fetching**: Non-blocking API calls ensuring smooth user experience
- **Dark Theme**: Professional dark interface with light blue accents
- **Instant Currency Conversion**: Seamlessly switch between currencies with immediate price updates

## Tech Stack

| Technology | Version | Purpose |
|-----------|---------|---------|
| Flutter | Latest | Cross-platform mobile framework |
| Dart | Latest | Programming language |
| HTTP | Latest | HTTP client for API requests |
| Bitcoin Average API | v2 | Real-time cryptocurrency pricing |
| Material Design | 3+ | UI/UX framework (Android) |
| Cupertino Widgets | Latest | iOS-native design components |

## Prerequisites

Before you begin, ensure you have the following installed:

- **Flutter SDK**: Download here - https://flutter.dev/docs/get-started/install
- **Dart SDK**: Included with Flutter
- **Android SDK** (for Android development) or **Xcode** (for iOS development)
- **Git**: Version control system
- **Valid Bitcoin Average API Key**: Get your free API key - https://bitcoinaverage.com/

## Installation

### 1. Clone the Repository

```bash
git clone https://github.com/yourusername/Bit-Coin-Tracker-Flutter.git
cd Bit-Coin-Tracker-Flutter
```

### 2. Install Flutter Dependencies

```bash
flutter pub get
```

### 3. Update API Key

Open `lib/coin_data.dart` and replace the API key:

```dart
String apiKey = 'YOUR_BITCOIN_AVERAGE_API_KEY_HERE';
```

### 4. Run the Application

For development:
```bash
flutter run
```

For production (Android):
```bash
flutter build apk --release
```

For production (iOS):
```bash
flutter build ios --release
```

## Project Structure

```
lib/
├── main.dart              # Application entry point and app configuration
├── price_screen.dart      # Main screen with price display and currency picker
├── coin_data.dart         # API service for cryptocurrency data
└── main_card.dart         # Card component (expandable for future use)
```

### File Descriptions

| File | Purpose |
|------|---------|
| main.dart | Initializes the Flutter app, configures themes, and sets up the home screen |
| price_screen.dart | Manages the main UI, displays cryptocurrency prices, handles currency selection |
| coin_data.dart | Communicates with Bitcoin Average API, fetches and parses price data |
| main_card.dart | Reusable card component for future UI enhancements |

## Usage

### Basic Operations

1. **Launch the Application**: Start the app on your device or emulator
2. **View Prices**: Three cards display current prices for BTC, ETH, and LTC
3. **Switch Currency**: 
   - iOS: Scroll through the CupertinoPicker at the bottom
   - Android: Tap the dropdown menu and select your preferred currency
4. **Instant Updates**: Prices update automatically when you change the currency

### Code Example: Fetching Price Data

```dart
CoinData coinData = CoinData();
double bitcoinPrice = await coinData.getCoinData('USD', 'BTC');
print('Bitcoin price in USD: \$$bitcoinPrice');
```

## Configuration

### Supported Currencies

The app supports the following 21 fiat currencies:

```
AUD, BRL, CAD, CNY, EUR, GBP, HKD, IDR, ILS, INR, JPY, 
MXN, NOK, NZD, PLN, RON, RUB, SEK, SGD, USD, ZAR
```

### Supported Cryptocurrencies

Currently tracks three major cryptocurrencies:

```
BTC (Bitcoin)
ETH (Ethereum)
LTC (Litecoin)
```

### Customizing Supported Assets

To add more currencies or cryptocurrencies, edit the lists in `coin_data.dart`:

```dart
const List<String> currenciesList = [
  // Add your currencies here
];

const List<String> cryptoList = [
  // Add your cryptocurrencies here
];
```

## API Reference

### Bitcoin Average API

Base URL: `https://apiv2.bitcoinaverage.com/indices/global/ticker`

Endpoint Structure:
```
GET /{COIN}{CURRENCY}
```

Required Headers:
```
x-ba-key: YOUR_API_KEY
```

Example Request:
```
GET https://apiv2.bitcoinaverage.com/indices/global/ticker/BTUSD
Headers: x-ba-key: your_api_key_here
```

Response Format:
```json
{
  "last": 45000.50,
  "bid": 45000.00,
  "ask": 45001.00,
  ...
}
```

Response Parsing:
The app extracts the `last` field which represents the most recent traded price.

## Known Issues

1. **API Rate Limiting**: Bitcoin Average API has rate limits. Rapid currency switches may hit the limit temporarily
2. **Network Dependency**: Requires active internet connection to fetch prices
3. **Empty MainCard Component**: main_card.dart is a placeholder and not currently used
4. **Error Handling**: Limited error handling for failed API requests or network issues

## Future Enhancements

- Add error handling and user-friendly error messages
- Implement price history charts and candlestick visualizations
- Add favorite/watchlist functionality
- Implement local caching with SQLite or Hive
- Add price alert notifications
- Support for additional cryptocurrencies (ADA, XRP, SOL, etc.)
- Dark/Light theme toggle
- Offline mode with cached data
- Push notifications for significant price changes
- Portfolio tracking and valuation
- Multi-language support

## Contributing

Contributions are welcome! Please follow these guidelines:

1. **Fork the repository**
   ```bash
   git clone https://github.com/yourusername/Bit-Coin-Tracker-Flutter.git
   ```

2. **Create a feature branch**
   ```bash
   git checkout -b feature/amazing-feature
   ```

3. **Commit your changes**
   ```bash
   git commit -m 'Add some amazing feature'
   ```

4. **Push to the branch**
   ```bash
   git push origin feature/amazing-feature
   ```

5. **Open a Pull Request**

### Code Style Guidelines

- Follow Dart Code Style Guide at https://dart.dev/guides/language/effective-dart/style
- Use meaningful variable and function names
- Add comments for complex logic
- Maintain consistent indentation (2 spaces)

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Author

Your Name/Organization

- GitHub: https://github.com/yourusername
- Email: your.email@example.com

## Acknowledgments

- Bitcoin Average API - https://bitcoinaverage.com/ for providing real-time price data
- Flutter Team - https://flutter.dev/ for the excellent cross-platform framework
- Material Design - https://material.io/ for UI/UX principles

## Support

For issues, questions, or suggestions:

1. Check existing GitHub Issues - https://github.com/yourusername/Bit-Coin-Tracker-Flutter/issues
2. Create a new issue with detailed description
3. Include steps to reproduce bugs
4. Attach relevant logs and screenshots

## Project Statistics

- **Language**: Dart
- **Framework**: Flutter
- **Platforms**: iOS, Android
- **Min SDK Version**: Android 16.0+, iOS 11.0+
- **Lines of Code**: 400+

---

**Last Updated**: March 2025

Made with dedication for the crypto community