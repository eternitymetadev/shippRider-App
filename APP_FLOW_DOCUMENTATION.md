# ShipRider App Flow, API, Features, Branding Documentation

## 1) Project Overview
- App Name: `ShipRider`
- Tech Stack (main app): Flutter + GetX + Dio + Retrofit
- Version (pubspec): `2.0.5+16`
- Base API URL: `https://test.shiprider.in/`
- Main entrypoint: `lib/main.dart`
- Backend integration layer: `lib/ApiUtils/Apiservices.dart` (+ generated `Apiservices.g.dart`)

Note: This repo also contains a `react-native/` folder with equivalent screens/APIs for a parallel RN implementation.

## 2) High-Level User Flow
1. Splash screen opens (`Splash_Screen`) and waits ~2 seconds.
2. App checks `SharedPreferences.registered`:
- `"true"` -> goes to `Home`
- else -> goes to `Login`
3. Login flow:
- User enters mobile number
- App calls `send-otp`
- User enters OTP
- App calls `verify-otp`
- On success, token/user data are saved in local storage and user moves to `Home`
4. From `Home`, user can:
- Scan QR (FAB) -> verify LR -> upload POD
- Open `Verify LR` tab -> verify by LR number OR by regional client + consignor + invoice -> upload POD
- Open `Call` flow -> scan QR -> contact consignee/consignor directly
- Open `PRS` tab -> view pickup requests (Pending/Completed) -> accept request with actual invoice/box counts
- Open `Profile` tab -> view account details, toggle theme, logout

## 3) Screen-by-Screen Functionality

### Splash (`lib/main.dart`, `MainController`)
- Shows splash background image: `assets/image/splashcreen.jpg`
- Reads login state from shared prefs (`registered`)
- Navigates to `Login` or `Home`

### Login (`lib/Authentication/View/login.dart`)
- Input: 10-digit Indian mobile validation (starts with 6/7/8/9)
- Action: `GET OTP` button
- API: `POST api/send-otp`
- On success: navigates to OTP screen

### OTP (`lib/Authentication/View/otp.dart`)
- Input: 4-digit OTP pin UI
- Action: `VALIDATE OTP`
- API: `POST api/verify-otp`
- On success:
- Stores `registered`, `token`, `driverID`, `name`, `phone`, `licenseNumber`, `licenseImage`, `usertype`, `branchId`
- Navigates to `Home`

### Home (`lib/Home/View/home.dart`)
- App bar logo: `assets/image/ship-rider-logo.png`
- Bottom nav sections:
- `Profile` (`MyAccount`) [conditionally hidden when `usertype != ""`]
- `Call` (opens QR flow with `from: "call"`)
- `Verify LR`
- `PRS` [conditionally hidden when `usertype != ""`]
- Center FAB opens QR scanner (`from: ""`) for upload flow

### QR Scanner (`lib/Scanner/View/Qr.dart`, `QrController`)
- Uses `qr_code_scanner_plus`
- Parses scanned string, extracts LR number from first comma segment
- API: `POST api/verify-lr`
- If `from == ""`: navigate to `UploadPOD`
- If `from == "call"`: navigate to `Call`

### Verify LR (`lib/Verify_LR/View/Verify_LR.dart`)
- Supports two verification methods:
- By LR number
- By Regional Client + Consignor + Invoice Number (when `branchId` exists)
- APIs used:
- `GET api/clientList`
- `POST api/getConsigner`
- `POST api/verify-lr`
- On success: opens `UploadPOD`

### Upload POD (`lib/Upload_POD/View/UploadPod.dart`, `UploadPODController`)
- Shows consignment details from verify response
- Delivery date selection (default current date if backend date missing)
- POD file upload from camera/gallery/pdf
- Image crop + file size limit ~4MB
- OCR / text extraction:
- Images: ML Kit text recognition
- PDF: Syncfusion PDF text extraction
- Extracts 7-digit LR from document text (currently informative; strict match check is commented)
- Submit button uploads POD
- API: `POST api/upload-pod` (multipart)

### Call / Contact (`lib/POD/View/Call.dart`, `CallController`)
- Shows contact and consignment info
- `Call` CTA launches dialer via `tel:`
- Chooses contact based on `is_sale_return`:
- sale return -> consignor contact
- otherwise -> consignee contact
- No submit API call in this screen

### PRS (`lib/PRS/View/PRS.dart`, `PRScontroller`)
- Fetches driver task requests
- Toggle between `Pending` and `Completed`
- Expand card to see task details
- Accept popup to enter actual boxes/invoices with +/- and manual input
- APIs:
- `GET api/getdriver-task-request/{phone}`
- `POST api/pickup-requests/accept`

### My Account (`lib/MyAccount/View/myaccount.dart`)
- Displays profile basics from shared prefs
- Shows avatar (`assets/image/q.png`), name, phone, license number
- Theme toggle (light/dark)
- Logout via `Utility.LogOut()` (clears prefs + navigates to Login)
- Profile API method exists (`GET api/profile`) but live call is currently commented in controller

### Additional / Secondary Screens
- `PickUp_Drop` (`lib/PickUp_Drop/View/PickUp_Drop.dart`): UI scaffold for pickup/drop flow, not integrated in primary nav.
- `Scanner` (`lib/Scanner/View/scanner.dart`): alternate scanner implementation using `mobile_scanner`; appears legacy/alternate.

## 4) Complete API Inventory

Base URL: `https://test.shiprider.in/`

| Method | Endpoint | Purpose | Called From |
|---|---|---|---|
| POST | `api/send-otp` | Send OTP to mobile | `LoginController.Login()` |
| POST | `api/verify-otp` | Validate OTP and fetch auth/user data | `OtpController.Verify_OTP()` |
| GET | `api/clientList` | Fetch regional client list | `VerifyLRController.get_Regional_Client()` |
| POST | `api/getConsigner` | Fetch consignors by regional client | `VerifyLRController.get_Consignor_Name()` |
| POST | `api/verify-lr` | Verify LR by LR number | `VerifyLRController.Verify_LR()`, `QrController.Verify_LR()` |
| POST | `api/verify-lr` | Verify by client+consignor+invoice | `VerifyLRController.Verify_LR()` |
| GET | `api/profile` | Profile details | `MyAccountController.get_profile_details()` (currently not auto-called) |
| GET | `api/getdriver-task-request/{phone}` | Driver pickup task list | `PRScontroller.Driver_Task_List()` |
| POST | `api/pickup-requests/accept` | Accept pickup request with actual counts | `PRScontroller.Accept_Request()` |
| POST | `api/upload-pod` | Upload POD file + delivery data | `UploadPODController.Upload_POD()` (manual Dio multipart call) |

Auth header for protected APIs: `Authorization: Bearer <token>`

## 5) Local Storage / Session Keys
Stored in `SharedPreferences`:
- `registered`
- `token`
- `driverID`
- `name`
- `phone`
- `licenseNumber`
- `licenseImage`
- `usertype`
- `branchId`

Used for:
- Auto-login on splash
- API authorization
- UI role behavior (`usertype`, `branchId`)

## 6) Color Scheme and Theme

Primary colors (`lib/Util/Color.dart`):
- Primary Blue: `#11345C` (`appcolor1`)
- Accent Orange: `#FEA918` (`appcolor`)
- White: `#FFFFFF`
- Black: `#000000`

Semantic colors:
- Success: `#17C964`
- Warning: `#F5A524`
- Error: `#F31260`

Theme (`lib/Util/themes.dart`):
- Light theme:
- Primary `appcolor1`
- Background `#FAFAFA`
- Font family: Google Fonts `Barlow`
- Dark theme:
- Primary `appcolor`
- Background `#0A131E`
- Same `Barlow` font

Theme control:
- Managed by `ThemeController` (GetX RxBool toggle)
- Exposed in My Account screen via `Light Mode` toggle

## 7) Logo, Icon, and Branding Assets

### Primary in-app branding
- Home/AppBar logo: `assets/image/ship-rider-logo.png`
- Login/OTP logo: `assets/image/applogo.png`
- Profile avatar placeholder: `assets/image/q.png`
- Splash background: `assets/image/splashcreen.jpg`

### App launcher icons
Configured in `pubspec.yaml` (`flutter_launcher_icons`):
- Source icon: `assets/image/DEMO.png`
- Adaptive foreground: `assets/image/DEMO.png`
- Adaptive background color: `#FFFFFF`

Generated icons live under:
- Android: `android/app/src/main/res/mipmap-*` (`ic_launcher`)
- iOS: `ios/Runner/Assets.xcassets/AppIcon.appiconset/*`
- Web icons: `web/icons/*`, `web/favicon.png`

### App display name
- Android label: `ShipRider`
- iOS display name: `ShipRider`

## 8) Permissions and Device Features

Android (`AndroidManifest.xml`):
- Internet
- Read/Write external storage (legacy)
- Network/media access entries
- FileProvider for picked/captured files

iOS (`Info.plist`):
- Camera usage description
- Photo library usage description

Feature usage in app:
- Camera/gallery/file picker for POD
- QR scanning
- Dialer launch (`tel:`)
- OCR/text extraction from image/pdf

## 9) Error Handling and Session Expiry Behavior
- Internet check before API calls via `Utility.checkConnection()`
- Global loading overlay via `flutter_easyloading`
- Success/error/info toasts/snackbars via Utility methods
- On `401`, many controllers call `Utility.auto_Logout()` -> clear prefs -> navigate to Login

## 10) Important Implementation Notes
- `api/upload-pod` is not in Retrofit service; it is called directly with multipart in `UploadPODController`.
- My Account profile API fetch is currently present but not actively invoked by default (commented path).
- Alternate/legacy modules (`PickUp_Drop`, `Scanner`) exist and are partially disconnected from primary navigation flow.

## 11) Suggested Flow Diagram (Text)
`Splash -> (registered?) -> Login -> OTP -> Home`

From `Home`:
- `FAB QR -> Verify LR -> Upload POD -> Home`
- `Verify LR tab -> Upload POD -> Home`
- `Call tab -> QR -> Contact Details -> Dial`
- `PRS tab -> Task List -> Accept Request`
- `Profile tab -> View details / Theme toggle / Logout`

