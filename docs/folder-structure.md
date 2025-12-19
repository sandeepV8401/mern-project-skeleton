# Project Folder Structure

# This file is auto-generated. Run `generateFolderStructure.js` to update.

└─ mern-project-skeleton
├─ backend
│ ├─ server.js
│ ├─ src
│ │ ├─ app.js
│ │ ├─ config
│ │ │ ├─ db.js
│ │ │ ├─ env.js
│ │ │ ├─ logger.js
│ │ │ └─ swagger.js
│ │ ├─ middlewares
│ │ │ ├─ auth.middleware.js
│ │ │ ├─ error.middleware.js
│ │ │ └─ validate.middleware.js
│ │ ├─ modules
│ │ │ ├─ auth
│ │ │ │ ├─ auth.controller.js
│ │ │ │ ├─ auth.routes.js
│ │ │ │ ├─ auth.schema.js
│ │ │ │ ├─ auth.service.js
│ │ │ │ ├─ auth.swagger.yaml
│ │ │ │ └─ auth.test.js
│ │ │ ├─ product
│ │ │ │ ├─ product.controller.js
│ │ │ │ ├─ product.model.js
│ │ │ │ ├─ product.routes.js
│ │ │ │ └─ product.swagger.js
│ │ │ └─ user
│ │ │ ├─ user.controller.js
│ │ │ ├─ user.model.js
│ │ │ ├─ user.routes.js
│ │ │ ├─ user.schema.js
│ │ │ ├─ user.service.js
│ │ │ ├─ user.swagger.yaml
│ │ │ └─ user.test.js
│ │ ├─ routes
│ │ │ └─ index.routes.js
│ │ └─ utils
│ │ ├─ jwt.js
│ │ └─ response.js
│ ├─ swagger
│ │ └─ components.yaml
│ └─ test
│ ├─ integration
│ ├─ setup.js
│ └─ unit
├─ frontend
│ └─ src
│ ├─ app
│ │ ├─ rootReducer.js
│ │ └─ store.js
│ ├─ App.jsx
│ ├─ features
│ │ └─ auth
│ │ ├─ auth.constants.js
│ │ ├─ components
│ │ │ ├─ AuthForm.jsx
│ │ │ ├─ LogoutButton.jsx
│ │ │ └─ ProfileCard.jsx
│ │ ├─ pages
│ │ │ ├─ DashboardPage.jsx
│ │ │ ├─ LoginPage.jsx
│ │ │ └─ RegisterPage.jsx
│ │ ├─ routes
│ │ │ └─ authRoutes.jsx
│ │ ├─ services
│ │ │ └─ authService.js
│ │ └─ store
│ │ ├─ authSelectors.js
│ │ ├─ authSlice.js
│ │ └─ authThunks.js
│ ├─ main.jsx
│ ├─ routes
│ │ └─ AppRoutes.jsx
│ ├─ shared
│ │ ├─ components
│ │ │ ├─ Navbar.jsx
│ │ │ └─ ProtectedRoute.jsx
│ │ ├─ services
│ │ │ └─ api.js
│ │ └─ utils
│ │ └─ storage.js
│ └─ styles
│ └─ global.css
├─ postman
└─ scripts
└─ generateFolderStructure.js
