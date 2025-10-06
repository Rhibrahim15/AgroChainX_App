# 🚀 AgrochainX: Cultivating the Future of Agriculture with Aptos, AI & Web3 🌾

[](https://opensource.org/licenses/MIT)
[](https://www.google.com/search?q=https://https://github.com/Rhibrahim15/AgroChainX_App/tree/main) [](https://www.google.com/search?q=https://devpost.com/software/agrochainx) [](https://flutter.dev/)
[](https://fastapi.tiangolo.com/)
[](https://aptos.dev/)
[](https://www.mongodb.com/)

## ✨ Inspiration: The Seed of Innovation

Agriculture, the oldest industry, faces modern challenges: **lack of transparency, inefficient resource management, and limited access to verifiable data.** Farmers struggle with trust in supply chains, while consumers demand to know the origin and journey of their food.

**AgrochainX was born from the vision to bridge this gap.** We leverage the power of **blockchain (Aptos)** for trustless data, **AI** for intelligent insights, and a **user-friendly mobile app (Flutter)** to empower farmers and revolutionize the global food system.

## 💡 What it Does: From Soil to Smart Contract

AgrochainX is an end-to-end platform designed to bring transparency, efficiency, and intelligence to agriculture.

  * **Farmer Onboarding & Identity (Web3 Native):**

      * Farmers create a secure profile on our **Flutter mobile app**.
      * Behind the scenes, a unique **Aptos blockchain account** is generated for them, tying their digital identity directly to a verifiable on-chain `FarmerProfile`. This ensures authenticity and ownership.
      * MongoDB stores user details, while Aptos provides a decentralized, immutable record of their farming identity.

  * **Farm Management (Coming Soon):** While the core hackathon demo focuses on onboarding, the vision extends to:

      * Tracking crop cycles, inputs (fertilizers, seeds), and yields.
      * Utilizing **AI for predictive analytics** on optimal planting times, pest detection, and yield forecasting based on weather and soil data.
      * Creating immutable records of farm activities on Aptos.

  * **Supply Chain Transparency (Future Focus):**

      * Allowing consumers to scan QR codes on products to see the full journey: from farm to fork, validated by Aptos blockchain.
      * Enabling fair pricing and direct-to-consumer models.

**Imagine:** A farmer registers, and instantly, their immutable "Farmer Profile" is etched onto the Aptos blockchain, ready to power a new era of verifiable, transparent agriculture.

## ⚙️ How We Built It: The Tech Stack 🌱

Our project is a testament to the seamless integration of cutting-edge technologies:

  * **Frontend (Mobile App):**

      * **Flutter:** For a beautiful, performant, and cross-platform mobile experience (Android/iOS). Designed with a modern, dark theme UI.
      * **`http` package:** For seamless communication with our FastAPI backend.
      * **`flutter_secure_storage`:** For secure client-side token storage (future implementation).

  * **Backend (API & Logic):**

      * **FastAPI (Python):** A high-performance, easy-to-use web framework to serve our API endpoints.
      * **`python-dotenv`:** For secure environment variable management.
      * **`pymongo`:** Python driver for MongoDB interaction.
      * **Aptos Python SDK:** The bridge between our backend and the Aptos blockchain, enabling account creation, transaction signing, and module deployment.

  * **Blockchain (Decentralized Ledger):**

      * **Aptos Blockchain:** Chosen for its scalability, security, low latency, and developer-friendly Move language. We leverage its inherent strengths for creating verifiable identities and future data provenance.
      * **Move Language:** The smart contract language powering our `AgrochainX` module on Aptos, defining the `FarmerProfile` resource.
      * **Aptos CLI:** For local node management, account creation, and module deployment.

  * **Database (Flexible Data Storage):**

      * **MongoDB Atlas (NoSQL):** A flexible, scalable cloud database for storing user profiles, farm details, and other application data.

  * **AI Integration (Future Scope, currently conceptual):**

      * The architecture is primed for integrating AI models for predictive analytics, image-based pest detection, and yield optimization. Our FastAPI backend can easily serve as an inference layer for these models.

## 🏆 Accomplishments that Make Us Proud ✨

  * **Full Web3 Identity Lifecycle:** Successfully implemented the end-to-end flow from user signup in the Flutter app to the creation and funding of a dedicated Aptos account, and finally, the on-chain registration of a `FarmerProfile` resource.
  * **Seamless Cross-Stack Communication:** Demonstrated robust interaction between Flutter (mobile UI) ↔ FastAPI (backend API) ↔ MongoDB (database) ↔ Aptos Blockchain (smart contracts).
  * **Intuitive User Experience:** Despite complex backend processes, the Flutter app provides a clean, responsive, and easy-to-navigate interface for farmers.
  * **Robust Backend Architecture:** A scalable FastAPI backend ready for advanced features and heavy load.
  * **Secure & Verifiable Identity:** By tying farmer profiles to Aptos addresses, we lay the groundwork for a truly trustworthy agricultural ecosystem.

## 🚧 Challenges We Faced & Overcame ⛰️

  * **Aptos CLI Versioning:** Navigating subtle differences in `aptos-cli` commands and installation methods (especially for Windows) to ensure smooth local development and deployment.
  * **Environment Configuration:** Carefully managing `.env` variables (MongoDB URI, Aptos keys) across different development stages to prevent sensitive information exposure and ensure correct API/blockchain connections.
  * **Orchestration of Multiple Technologies:** Ensuring that MongoDB, Aptos local node, FastAPI, and Flutter all spun up, communicated, and synchronized data correctly was a significant but rewarding challenge.
  * **Asynchronous Blockchain Interactions:** Handling asynchronous calls to the Aptos blockchain within FastAPI, ensuring transactions were submitted and waited for correctly before updating database states or responding to the frontend.

## 🔮 What's Next for AgrochainX: The Future Harvest 🚀

The hackathon laid a strong foundation. Our immediate next steps include:

1.  **Farm & Crop Management:** Develop features for farmers to log crop cycles, input usage, and harvest data, storing verifiable hashes on Aptos.
2.  **AI-Powered Insights:** Integrate AI models for:
      * **Pest & Disease Detection:** Image recognition via phone camera.
      * **Yield Prediction:** Based on historical data, weather, and soil conditions.
      * **Optimal Resource Allocation:** Water, fertilizer recommendations.
3.  **Supply Chain Module:** Implement functionalities for buyers to track produce origin and journey using Aptos.
4.  **Farmer Marketplace:** Enable direct-to-consumer sales and fair trade opportunities, secured by Aptos smart contracts.
5.  **Tokenization of Assets:** Explore tokenizing farm assets or produce for financing and investment.

## 🛠️ Getting Started (For Developers)

To run AgrochainX locally, follow these steps:

### **1. Prerequisites**

  * **Flutter SDK:** [https://flutter.dev/docs/get-started/install](https://flutter.dev/docs/get-started/install)
  * **Python 3.9+:** [https://www.python.org/downloads/](https://www.python.org/downloads/)
  * **`pip` (Python package installer):** Comes with Python.
  * **MongoDB Atlas Account:** For cloud database.
  * **Aptos CLI:** (See installation instructions below)
  * **Docker Desktop (Recommended for Aptos Node):** If `aptos node run --local-swarm` causes issues, you can run a local node via Docker.

### **2. Backend Setup (FastAPI & Aptos Move)**

Navigate to the `agrochainx_backend/` directory.

**A. Aptos CLI Installation & Setup**

1.  **Install Aptos CLI:**

      * **Windows:** Download the latest `aptos-cli-x86_64-pc-windows-msvc.zip` from [Aptos Releases](https://github.com/aptos-labs/aptos-core/releases), extract `aptos.exe`, and add its folder to your system PATH.
      * **Mac/Linux:** `curl -fsSL "https://aptos.dev/aptos-cli/install.sh" | bash`
      * **Verify:** Open a new terminal and run `aptos --version`.

2.  **Start Local Aptos Node:**
    Open a **separate terminal** and run (leave this running):

    ```bash
    aptos node run --local-swarm
    ```

3.  **Create Aptos Deployer Account:**
    In your `agrochainx_backend` directory terminal:

    ```bash
    # Generate new key pair and get address (output will show address)
    aptos key generate --key-file aptos_deployer_key.txt

    # Fund the new account (REPLACE 0x... with the address from above)
    aptos account fund-with-faucet --account 0x... --assume-yes

    # Initialize profile (REPLACE 0x... with the private key from aptos_deployer_key.txt file)
    aptos init --private-key 0x... --profile agrochainx-deployer --assume-yes
    ```

      * **Important:** Copy the generated `Account Address` and `Private key`.

4.  **Configure Move Project (`agrochainx_backend/aptos_modules/agrochainx_aptos_app/Move.toml`):**

      * Open `Move.toml`.
      * Replace `0x<YOUR_DEPLOYER_ACCOUNT_ADDRESS>` with the `Account Address` you copied.

5.  **Configure Environment Variables (`agrochainx_backend/.env`):**

      * Create a `.env` file in `agrochainx_backend/`.
      * Add your MongoDB URI (from MongoDB Atlas) and the Aptos deployer account details:
        ```env
        MONGO_URI="mongodb+srv://<username>:<password>@cluster0.abcde.mongodb.net/?retryWrites=true&w=majority"
        APTOS_NODE_URL="http://127.0.0.1:8080/v1"
        APTOS_FAUCET_URL="http://127.0.0.1:8081"
        APTOS_DEPLOYER_PRIVATE_KEY="0x<YOUR_PRIVATE_KEY>"
        APTOS_DEPLOYER_ADDRESS="0x<YOUR_ACCOUNT_ADDRESS>"
        ```

6.  **Deploy Aptos Move Module:**
    In your terminal, navigate to `agrochainx_backend/aptos_modules/agrochainx_aptos_app/` and run:

    ```bash
    aptos move publish --profile agrochainx-deployer
    ```

      * Ensure `Success: true` is in the output.

**B. FastAPI Server Setup**

1.  **Install Python Dependencies:**

    ```bash
    pip install -r requirements.txt
    # If requirements.txt doesn't exist, create it:
    # pip install fastapi uvicorn python-dotenv pymongo aptos_sdk
    ```

2.  **Run FastAPI Server:**

    ```bash
    uvicorn main:app --reload --host 0.0.0.0 --port 8000
    ```

      * Your backend API will be running at `http://127.0.0.1:8000`.

### **3. Frontend Setup (Flutter App)**

Navigate to the `flutter_app/` directory.

1.  **Install Flutter Dependencies:**

    ```bash
    flutter pub get
    ```

2.  **Run Flutter App:**

    ```bash
    flutter run
    ```

      * Choose your desired emulator/device.
      * **Important:** If using an Android emulator, ensure the `_backendBaseUrl` in `lib/screens/auth/signup_screen.dart` is set to `http://10.0.2.2:8000`. For iOS simulator or physical devices, use `http://127.0.0.1:8000`.

## 🤝 Contributing

We welcome contributions to AgrochainX\! Feel free to fork the repository, open issues, and submit pull requests.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](https://www.google.com/search?q=LICENSE) file for details.

-----


# 🚀 AgrochainX: Cultivating the Future of Agriculture with Aptos, AI & Web3 🌾


```
