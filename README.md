#  SocialFeed+

##  App Overview  
**SocialFeed+** is a simple, Instagram-inspired Flutter application where users can log in, create posts with captions or images, like and comment on posts, and even generate AI-powered captions using a mock API.  
All data (posts, likes, and comments) are stored locally using Shared Preferences — no backend required.

---

## Features Implemented  
- Dummy **Login Screen** (email + password, no backend authentication)  
- **Scrollable Feed** displaying all user posts  
- **Create Post Screen** with caption text and optional image picker  
- **AI Caption Generator** using a mock API (`dummyjson.com/quotes`)  
- **Like ** and **Comment ** functionality (local-only state)  
- Persistent storage using **Shared Preferences**  
- **Delete Post** option with confirmation dialog  
- **Logout** functionality  
- Modern, **Instagram-inspired gradient UI**  
- Works on both **Android and iOS**

---

##  Libraries Used  
| Package | Purpose |
|----------|----------|
| `provider` | State management |
| `shared_preferences` | Local storage persistence |
| `image_picker` | Pick images from gallery or camera |
| `intl` | Date and time formatting |
| `uuid` | Generate unique post IDs |
| `http` | Fetch mock AI captions |
| `flutter_launcher_icons` | Custom app icon setup |

---

##  How to Run the App  

### 1️ Clone the repository  
```bash
git clone https://github.com/shyamilaEa/socialfeedplus_shyamila.git
cd socialfeedplus_shyamila
flutter pub get
flutter run

 Notes About Mock AI API
The “Generate Caption with AI” button simulates smart caption suggestions.
It does this by:
Fetching random quotes from https://dummyjson.com/quotes, or
Generating expressive captions locally with a short delay to mimic AI processing.
This creates a realistic user experience without needing a backend or OpenAI API.

