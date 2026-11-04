# Design Document: E-commerce Platform

## Overview

The E-commerce Platform adds full shopping functionality to the existing React/Vite portfolio website. The system follows a client-server architecture with a React frontend and Express/SQLite backend. The design prioritizes seamless integration with the existing portfolio components, maintainable code structure, and secure transaction handling.

**Key Design Decisions:**
- Leverage existing tech stack (React, Tailwind CSS, Express, SQLite)
- Use REST API architecture for frontend-backend communication
- Store cart data in session storage for unauthenticated users
- Implement JWT-based authentication for admin routes
- Use Stripe as payment gateway for secure transaction processing
- Follow the existing component structure pattern from the portfolio

**Technology Stack:**
- Frontend: React 18, Vite, Tailwind CSS, Framer Motion, React Icons
- Backend: Node.js, Express 5, SQLite3
- Authentication: JSON Web Tokens (JWT), bcrypt for password hashing
- Payment Processing: Stripe API
- Email: Nodemailer

## Architecture

### System Architecture

The system follows a three-tier architecture:

1. **Presentation Layer** (React SPA)
   - Product catalog display
   - Shopping cart management
   - Checkout flow
   - Admin dashboard
   - Integrated with existing portfolio components

2. **Application Layer** (Express API)
   - RESTful API endpoints
   - Business logic validation
   - Authentication middleware
   - Payment processing coordination
   - Email notification service

3. **Data Layer** (SQLite Database)
   - Product catalog storage
   - Order management
   - Inventory tracking
   - Admin credentials

### Data Flow

```
Customer → React Component → API Request → Express Route → 
Business Logic → Database Query → Response → State Update → UI Render
```

### Key Architectural Patterns

- **Component-based UI**: React components for modularity and reusability
- **RESTful API**: Standard HTTP methods for CRUD operations
- **Repository Pattern**: Database access abstraction for maintainability
- **Middleware Chain**: Express middleware for authentication, validation, error handling
- **Session Management**: JWT tokens for admin, session storage for cart

## Components and Interfaces

### Frontend Components

#### Store Components
```javascript
// Shop.jsx - Main store page
<Shop>
  - ProductGrid: displays product cards
  - CategoryFilter: filters by category
  - SearchBar: searches products
  - SortControls: sorts by price/name/date
</Shop>

// ProductCard.jsx - Individual product display
<ProductCard product={product}>
  - Product image
  - Name, price, category
  - Add to cart button
  - Link to detail page
</ProductCard>

// ProductDetail.jsx - Detailed product view
<ProductDetail productId={id}>
  - Large product image
  - Full description
  - Price and availability
  - Quantity selector
  - Add to cart action
  - Variant selector (if applicable)
</ProductDetail>

// Cart.jsx - Shopping cart display
<Cart>
  - CartItem[]: list of items with quantities
  - Subtotal, tax, total calculations
  - Update quantity controls
  - Remove item buttons
  - Checkout button
</Cart>

// Checkout.jsx - Multi-step checkout
<Checkout>
  - Step 1: Review order
  - Step 2: Shipping information
  - Step 3: Payment information
  - Step 4: Confirmation
</Checkout>

// OrderConfirmation.jsx - Success page
<OrderConfirmation orderId={id}>
  - Order number display
  - Order summary
  - Customer information
  - Next steps message
</OrderConfirmation>
```

#### Admin Components
```javascript
// AdminDashboard.jsx - Admin home
<AdminDashboard>
  - Revenue summary
  - Order count by status
  - Recent orders list
  - Quick actions
</AdminDashboard>

// AdminProducts.jsx - Product management
<AdminProducts>
  - Product list table
  - Add product button
  - Edit/delete actions
  - Image upload
</AdminProducts>

// AdminOrders.jsx - Order management
<AdminOrders>
  - Order list with filters
  - Status update controls
  - Order detail view
  - Export to CSV
</AdminOrders>

// AdminLogin.jsx - Authentication
<AdminLogin>
  - Username/password form
  - Session creation
  - Error handling
</AdminLogin>
```

### Backend API Endpoints

#### Product Endpoints
```
GET    /api/products              - Get all products (with filters)
GET    /api/products/:id          - Get single product
POST   /api/products              - Create product (admin)
PUT    /api/products/:id          - Update product (admin)
DELETE /api/products/:id          - Delete product (admin)
GET    /api/products/category/:cat - Get by category
POST   /api/products/:id/image    - Upload product image (admin)
```

#### Cart Endpoints
```
GET    /api/cart                  - Get cart (from session)
POST   /api/cart/add              - Add item to cart
PUT    /api/cart/update           - Update item quantity
DELETE /api/cart/remove/:id       - Remove item from cart
DELETE /api/cart/clear             - Clear entire cart
```

#### Order Endpoints
```
POST   /api/orders                - Create order
GET    /api/orders/:id            - Get order details
GET    /api/orders/admin          - Get all orders (admin)
PUT    /api/orders/:id/status     - Update order status (admin)
POST   /api/orders/export         - Export orders to CSV (admin)
```

#### Payment Endpoints
```
POST   /api/payment/intent        - Create Stripe payment intent
POST   /api/payment/confirm       - Confirm payment
```

#### Auth Endpoints
```
POST   /api/auth/login            - Admin login
POST   /api/auth/logout           - Admin logout
GET    /api/auth/verify           - Verify JWT token
```

### Data Models

#### Product Model
```javascript
{
  id: INTEGER PRIMARY KEY,
  name: TEXT NOT NULL,
  description: TEXT,
  price: INTEGER NOT NULL,        // stored in cents
  category: TEXT,
  image_url: TEXT,
  stock_quantity: INTEGER DEFAULT 0,
  is_digital: BOOLEAN DEFAULT 0,
  is_available: BOOLEAN DEFAULT 1,
  variants: TEXT,                 // JSON string for size/color options
  created_at: TIMESTAMP,
  updated_at: TIMESTAMP
}
```

#### Order Model
```javascript
{
  id: INTEGER PRIMARY KEY,
  order_number: TEXT UNIQUE NOT NULL,
  customer_name: TEXT NOT NULL,
  customer_email: TEXT NOT NULL,
  shipping_address: TEXT,         // JSON string
  billing_info: TEXT,             // JSON string (no sensitive data)
  items: TEXT NOT NULL,           // JSON array of {productId, name, price, quantity}
  subtotal: INTEGER NOT NULL,     // in cents
  tax: INTEGER NOT NULL,          // in cents
  total: INTEGER NOT NULL,        // in cents
  status: TEXT DEFAULT 'pending', // pending, processing, shipped, completed, cancelled
  payment_intent_id: TEXT,        // Stripe payment intent ID
  created_at: TIMESTAMP,
  updated_at: TIMESTAMP
}
```

#### Cart Item Model (Session Storage)
```javascript
{
  productId: NUMBER,
  name: STRING,
  price: NUMBER,                  // in cents
  quantity: NUMBER,
  image_url: STRING,
  variant: OBJECT || NULL
}
```

#### Admin Model
```javascript
{
  id: INTEGER PRIMARY KEY,
  username: TEXT UNIQUE NOT NULL,
  password_hash: TEXT NOT NULL,   // bcrypt hashed
  email: TEXT,
  created_at: TIMESTAMP,
  last_login: TIMESTAMP
}
```

### Database Schema

```sql
CREATE TABLE IF NOT EXISTS products (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  description TEXT,
  price INTEGER NOT NULL,
  category TEXT,
  image_url TEXT,
  stock_quantity INTEGER DEFAULT 0,
  is_digital INTEGER DEFAULT 0,
  is_available INTEGER DEFAULT 1,
  variants TEXT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS orders (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  order_number TEXT UNIQUE NOT NULL,
  customer_name TEXT NOT NULL,
  customer_email TEXT NOT NULL,
  shipping_address TEXT,
  billing_info TEXT,
  items TEXT NOT NULL,
  subtotal INTEGER NOT NULL,
  tax INTEGER NOT NULL,
  total INTEGER NOT NULL,
  status TEXT DEFAULT 'pending',
  payment_intent_id TEXT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS admins (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  username TEXT UNIQUE NOT NULL,
  password_hash TEXT NOT NULL,
  email TEXT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  last_login DATETIME
);

CREATE INDEX idx_products_category ON products(category);
CREATE INDEX idx_products_available ON products(is_available);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_orders_email ON orders(customer_email);
```

### Service Layer Interfaces

#### ProductService
```javascript
class ProductService {
  async getAllProducts(filters = {})
  async getProductById(id)
  async createProduct(productData)
  async updateProduct(id, productData)
  async deleteProduct(id)
  async updateStock(id, quantity)
  async checkAvailability(id, quantity)
  async searchProducts(query)
}
```

#### OrderService
```javascript
class OrderService {
  async createOrder(orderData)
  async getOrderById(id)
  async getAllOrders(filters = {})
  async updateOrderStatus(id, status)
  async calculateTotals(items)
  async generateOrderNumber()
  async exportOrders(filters = {})
}
```

#### CartService (Frontend)
```javascript
class CartService {
  getCart()
  addItem(product, quantity)
  updateQuantity(productId, quantity)
  removeItem(productId)
  clearCart()
  getItemCount()
  calculateSubtotal()
  calculateTotal()
}
```

#### PaymentService
```javascript
class PaymentService {
  async createPaymentIntent(amount)
  async confirmPayment(paymentIntentId, paymentMethod)
  async handleWebhook(event)
}
```

#### EmailService
```javascript
class EmailService {
  async sendOrderConfirmation(order, customerEmail)
  async sendShippingNotification(order, customerEmail)
  async sendAdminNotification(order)
}
```

#### AuthService
```javascript
class AuthService {
  async login(username, password)
  async verifyToken(token)
  generateToken(payload)
  hashPassword(password)
  comparePassword(password, hash)
}
```

## Error Handling

### Error Response Format
All API errors return consistent JSON format:
```javascript
{
  error: {
    message: "Human-readable error message",
    code: "ERROR_CODE",
    field: "fieldName" // optional, for validation errors
  }
}
```

### Error Categories

1. **Validation Errors (400)**
   - Missing required fields
   - Invalid email format
   - Negative quantities
   - Invalid price values

2. **Authentication Errors (401)**
   - Invalid credentials
   - Expired session token
   - Missing authorization header

3. **Authorization Errors (403)**
   - Non-admin accessing admin routes
   - Insufficient permissions

4. **Not Found Errors (404)**
   - Product not found
   - Order not found
   - Invalid route

5. **Conflict Errors (409)**
   - Duplicate product name
   - Insufficient stock
   - Product unavailable

6. **Payment Errors (402)**
   - Payment declined
   - Invalid payment method
   - Payment processing timeout

7. **Server Errors (500)**
   - Database connection failure
   - External service unavailable
   - Unexpected exceptions

### Error Handling Strategy

**Frontend:**
- Display user-friendly error messages
- Preserve form data on validation errors
- Show retry option for transient failures
- Log errors to console for debugging
- Graceful degradation for non-critical features

**Backend:**
- Structured error logging with timestamps
- Stack traces in development mode only
- Sanitize error messages before sending to client
- Transaction rollback on database errors
- Circuit breaker for external service calls

## Testing Strategy

### Unit Tests
Unit tests will verify specific examples, edge cases, and error conditions:

**Frontend Unit Tests:**
- Component rendering with various props
- Event handler functions
- Form validation logic
- Cart calculation functions
- Error state handling

**Backend Unit Tests:**
- Service layer functions with mock data
- Price calculation logic
- Order number generation
- Email template rendering
- Validation functions

**Example Test Cases:**
- Adding product with valid data creates database entry
- Adding product with negative price returns validation error
- Cart total calculation with multiple items
- Empty cart displays appropriate message
- Order confirmation email contains order number and items
- Admin login with correct credentials returns JWT token
- Admin login with incorrect password returns error

### Integration Tests
Integration tests will verify component interactions and external service connections:

- Product creation through full API flow
- Complete checkout process from cart to order confirmation
- Payment processing with Stripe test mode
- Email delivery with test SMTP server
- Database transactions and rollbacks
- Admin authentication flow
- Cart persistence across page reloads
- Image upload and retrieval

### Property-Based Testing Assessment

After reviewing the requirements and design, property-based testing is **partially applicable** to this e-commerce platform:

**PBT IS appropriate for:**
- Data transformation and serialization (JSON encoding/decoding of orders, cart items)
- Price calculations and monetary operations
- Input validation and sanitization
- Search and filter operations
- Order number generation uniqueness

**PBT is NOT appropriate for:**
- UI rendering components (use snapshot tests)
- External API integration (Stripe, email) - use mocked integration tests
- Database CRUD operations - use example-based tests with test database
- Authentication flow - use example-based security tests

**Decision:** Include a Correctness Properties section for the data transformation, calculation, and validation logic that benefits from property-based testing.

## Correctness Properties

*A property is a characteristic or behavior that should hold true across all valid executions of a system—essentially, a formal statement about what the system should do. Properties serve as the bridge between human-readable specifications and machine-verifiable correctness guarantees.*

### Property 1: Form Validation Rejects Missing Required Fields

*For any* product or checkout form data with randomly missing required fields, the validation logic SHALL reject the submission and return specific error messages identifying the missing fields.

**Validates: Requirements 1.2, 4.4, 13.5**

### Property 2: Product Filtering Returns Only Available Products

*For any* set of products with mixed availability flags, filtering for available products SHALL return only products where `is_available` is true.

**Validates: Requirements 1.7**

### Property 3: Product Cards Contain All Required Fields

*For any* valid product, rendering the product card SHALL produce output containing the product's image, name, price, and category.

**Validates: Requirements 2.2**

### Property 4: Search Returns Matching Products

*For any* set of products and search query, the search results SHALL include only products where the query matches the name, description, or category (case-insensitive).

**Validates: Requirements 2.4**

### Property 5: Filtering Maintains Category and Status Constraints

*For any* collection of products or orders, filtering by category or status SHALL return only items matching the specified category or status.

**Validates: Requirements 2.5, 7.2**

### Property 6: Sorting Maintains Order Invariant

*For any* list of products or orders, sorting by a specified field (price, name, date) SHALL produce a list where each element compares correctly with adjacent elements according to the sort criteria.

**Validates: Requirements 2.6, 7.1**

### Property 7: Adding Same Product Aggregates Quantity

*For any* product and any two positive quantities, adding the product to an empty cart with quantity Q1, then adding it again with quantity Q2, SHALL result in a single cart entry with quantity (Q1 + Q2).

**Validates: Requirements 3.1, 3.2**

### Property 8: Price Calculations Are Mathematically Correct

*For any* cart containing items with quantities and prices, the calculated subtotal SHALL equal the sum of (quantity × price) for all items, and the total SHALL equal subtotal + tax.

**Validates: Requirements 3.3, 3.7, 7.5**

### Property 9: Cart Display Contains All Item Data

*For any* cart contents, rendering the cart view SHALL display all items with their name, quantity, price, and image URL.

**Validates: Requirements 3.6**

### Property 10: Checkout Validation Detects Unavailable Products

*For any* cart containing items where at least one product is unavailable, checkout validation SHALL detect and report the unavailable products.

**Validates: Requirements 4.1**

### Property 11: Credit Card Numbers Are Masked

*For any* credit card number, storing it SHALL result in only the last four digits being persisted in the database.

**Validates: Requirements 5.6, 15.4**

### Property 12: Order Identifiers Are Unique

*For any* set of generated order numbers or payment IDs, all identifiers SHALL be unique (no duplicates).

**Validates: Requirements 5.8, 6.4**

### Property 13: Order Details Contain Complete Information

*For any* order, displaying the order details SHALL show all items, quantities, prices, customer information, and status.

**Validates: Requirements 6.6**

### Property 14: CSV Export Produces Valid Format

*For any* collection of orders, exporting to CSV SHALL produce output where each row contains all order fields in the correct column order, properly escaped and formatted.

**Validates: Requirements 7.8**

### Property 15: Order Count By Status Is Accurate

*For any* collection of orders, grouping by status and counting SHALL produce counts where the sum equals the total number of orders.

**Validates: Requirements 7.6**

### Property 16: Inventory Decreases By Order Quantity

*For any* product with initial stock quantity S and order quantity Q (where Q ≤ S), completing the order SHALL result in stock quantity (S - Q).

**Validates: Requirements 8.2**

### Property 17: Quantity Validation Rejects Non-Positive Numbers

*For any* numeric input for quantity or price that is zero, negative, or non-numeric, validation SHALL reject it and return an error.

**Validates: Requirements 8.5, 13.8**

### Property 18: Order Quantity Capped To Available Stock

*For any* product with stock quantity S and order quantity Q (where Q > S), the system SHALL limit the order quantity to S.

**Validates: Requirements 8.8**

### Property 19: Passwords Are Hashed Before Storage

*For any* password string, storing it SHALL result in a hashed value that is different from the original password and cannot be reversed to the plaintext.

**Validates: Requirements 9.6**

### Property 20: Monetary Values Stored As Integer Cents

*For any* price or monetary amount, storage in the database SHALL use an integer representing cents (price × 100).

**Validates: Requirements 10.7**

### Property 21: Order JSON Serialization Round-Trip

*For any* valid Order object, serializing to JSON, parsing back to an object, and serializing again SHALL produce equivalent JSON output.

**Validates: Requirements 10.8**

### Property 22: Order Confirmation Email Contains Required Information

*For any* order, the confirmation email content SHALL include the order number, all items with quantities and prices, and the total amount.

**Validates: Requirements 11.2**

### Property 23: Cart Icon Count Matches Cart Size

*For any* cart contents, the item count displayed in the navigation cart icon SHALL equal the sum of quantities of all items in the cart.

**Validates: Requirements 12.4**

### Property 24: Email Validation Correctly Identifies Valid Emails

*For any* string, email validation SHALL accept it if and only if it matches the standard email format (local@domain).

**Validates: Requirements 13.4**

### Property 25: Input Sanitization Removes Malicious Content

*For any* user input string containing HTML tags, script tags, or SQL injection patterns, sanitization SHALL remove or escape the malicious content before storage.

**Validates: Requirements 15.2**

