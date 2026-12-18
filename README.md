# 🛋️ MyFurni AR
### AI-Powered Furniture Visualization and Recommendation Mobile Application

MyFurni AR is an Android mobile application developed as a Final Year Project that integrates Artificial Intelligence (AI), Augmented Reality (AR), and content-based recommendation systems to enhance the online furniture shopping experience.

The application aims to help users visualise furniture in their living spaces before making purchasing decisions. It also incorporates AI-powered 2D-to-3D model generation using the Meshy AI API, allowing furniture images to be transformed into 3D models for immersive product visualisation.

---

## ✨ Project Overview

Traditional online furniture shopping makes it difficult for customers to understand how furniture will look and fit within their actual living spaces.

MyFurni AR aims to address this challenge by combining mobile technology, AI and AR to provide a more interactive furniture shopping experience.

### Key Features

- **Furniture Browsing:** Browse furniture products and explore their details.
- **AI-Powered 3D Model Generation:** Convert 2D furniture images into 3D models using the Meshy AI API.
- **Augmented Reality (AR):** Visualise furniture models in real-world environments.
- **Content-Based Recommendation:** Recommend furniture based on product characteristics and user preferences.
- **Seller Product Management:** Allow sellers to add, view and manage furniture product listings.
- **Product Details:** Display product information, including descriptions, pricing, materials, colours and dimensions.
- **Product Management:** Support editing and updating existing furniture listings.

## 🛠️ Technology Stack

| Category | Technologies |
|---|---|
| Mobile Development | Flutter, Dart |
| Backend | Python, Flask |
| Database & Storage | Supabase |
| AI Integration | Meshy AI API |
| 3D Model Generation | Meshy AI (2D Image-to-3D) |
| Augmented Reality | Google ARCore |
| Recommendation System | Content-Based Filtering |
| API Communication | REST API |
| Development Tools | Visual Studio Code, Git, GitHub |

## 🤖 AI Integration

### Meshy AI – 2D-to-3D Model Generation

MyFurni AR integrates the Meshy AI API to generate 3D furniture models from uploaded 2D images.

The generated models are intended to support interactive furniture visualisation within the mobile application, providing users with a better understanding of furniture products.

### Content-Based Recommendation System

The application incorporates a content-based recommendation approach to support furniture discovery.

Recommendations are based on furniture product characteristics such as:

- Category
- Brand
- Material
- Colour
- Product attributes

This approach aims to help users discover furniture products based on their preferences and product similarities.

## 🏗️ System Architecture

MyFurni AR follows a client-server architecture consisting of three main components.

**1. Mobile Application – Flutter**

Provides the user interface for browsing furniture, viewing product details, managing product listings and accessing application features.

**2. Backend API – Flask**

Handles application requests, business logic, authentication and communication between the mobile application and backend services.

**3. Database & Storage – Supabase**

Manages product information, user-related data and product image storage.

### Architecture Overview

```text
          Flutter Mobile Application
                     |
                     | REST API Requests
                     v
                Flask Backend
                 /         \
                /           \
               v             v
          Supabase       Meshy AI API
       (Database &       (2D-to-3D
         Storage)         Generation)
```

## 📱 Application Modules

| Module | Description |
|---|---|
| Browse Screen | Explore available furniture products. |
| Product Details | View furniture descriptions, prices and specifications. |
| Seller Dashboard | Access seller-related product management features. |
| Add Product | Add new furniture listings. |
| Edit Product | Update existing product information. |
| AI 3D Generation | Generate 3D furniture models from 2D images using Meshy AI. |
| AI Recommendation | Support furniture discovery through content-based recommendations. |
| AR Visualisation | Visualise furniture models in real-world environments. |

*Note: Application modules and features reflect the project scope and implementation. Availability may vary depending on the current development status.*

## 📂 Project Structure

```text
myfurni_app/
│
├── android/              # Android application configuration
├── assets/               # Application assets
├── backend/              # Flask backend implementation
├── ios/                  # iOS application configuration
├── lib/                  # Flutter application source code
├── test/                 # Application tests
├── web/                  # Web configuration
├── windows/              # Windows application configuration
│
├── pubspec.yaml          # Flutter dependencies and configuration
├── pubspec.lock          # Dependency lock file
└── README.md             # Project documentation
```

## 🚀 Getting Started

### Prerequisites

Ensure that the following tools are installed:

- Flutter SDK
- Dart SDK
- Python
- Visual Studio Code or Android Studio
- Git

### 1. Clone the Repository

```bash
git clone https://github.com/imannadhirah/myfurni_app.git
```

### 2. Navigate to the Project Directory

```bash
cd myfurni_app
```

### 3. Install Flutter Dependencies

```bash
flutter pub get
```

### 4. Configure the Backend

Navigate to the `backend` directory and follow the backend setup instructions.

Install the required Python dependencies using the backend's dependency file, if provided.

Configure the necessary environment variables for:

- Flask backend configuration
- Supabase URL and API credentials
- Meshy AI API key

**Important:** Never commit API keys, database credentials or other sensitive information to the repository.

### 5. Run the Application

Connect an Android device or start an Android emulator, then execute:

```bash
flutter run
```

## 🎯 Project Objectives

1. To develop a mobile application that enables users to visualise furniture through Augmented Reality.
2. To integrate AI-based 2D-to-3D reconstruction for generating approximate 3D furniture models from 2D images.
3. To implement a content-based recommendation system for furniture discovery.
4. To provide an interactive platform for buyers and sellers to explore and manage furniture products.
5. To enhance the online furniture shopping experience through AI and immersive visualisation technologies.

## 🔮 Future Improvements

- Improve the accuracy and quality of generated 3D furniture models.
- Enhance recommendation relevance through additional product attributes and user preference data.
- Improve furniture scale estimation for more realistic AR placement.
- Enhance application performance and user experience.
- Expand furniture catalogue and product visualisation capabilities.

## 🎓 Project Background

MyFurni AR was developed as a Final Year Project for the Bachelor of Computer Science (Hons.) Software Engineering programme at Multimedia University (MMU).

The project explores the application of Artificial Intelligence, Augmented Reality and recommendation systems in the e-commerce industry.

## 👩‍💻 Developer

**Iman Nadhirah binti Mohd Hafiz**

Bachelor of Computer Science (Hons.) Software Engineering  
Multimedia University (MMU), Cyberjaya, Malaysia

- GitHub: [@imannadhirah](https://github.com/imannadhirah)

---

*Developed as an academic Final Year Project exploring the intersection of Artificial Intelligence, Augmented Reality and e-commerce.*
