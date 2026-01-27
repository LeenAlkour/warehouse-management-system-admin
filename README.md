
# 📦  Warehouse Management System

**A comprehensive system to efficiently and professionally manage daily warehouse operations**
<h1>you can view demo => ../vedio </h1>
<video width="600" controls>
  <source src="demo/demo.mp4.mp4" type="video/mp4">
</video>
<video width="600" controls>
  <source src="demo/senario.mp4" type="video/mp4">
</video>
<video width="600" controls>
  <source src="demo/add_coordinators.mp4" type="video/mp4">
</video>
<video width="600" controls>
  <source src="demo/add_zones.mp4" type="video/mp4">
</video>
<video width="600" controls>
  <source src="demo/validity.mp4" type="video/mp4">
</video>
<video width="600" controls>
  <source src="demo/inventory.mp4" type="video/mp4">
</video>

---

## 🎯 Project Overview

**Warehouse Management System** is a modern application designed specifically for warehouse managers, providing a comprehensive, easy-to-use solution to manage all warehouse operations, from initial planning to inventory control and secure storage.

The system combines:

* 🌍 **Full Arabic interface support** (RTL - Right To Left)
* 🎯 **Advanced case handling** using BLoC Pattern
* 🎨 **Interactive 3D warehouse layout design**
* 🔒 **Secure and reliable data management**
* ⚡ **High performance and fast responsiveness**

---

## ✨ Key Features

### 1️⃣ **Product & Inventory Management**

* ✅ Add new products with detailed information:

  * Available quantity, minimum and maximum limits
  * Price, product code, and barcode
  * Image and description
* ✅ View product list with search and filters
* ✅ Update or delete product information
* ✅ Support multiple measurement units per product
* ✅ Manage storage conditions:

  * Temperature (min & max)
  * Humidity (min & max)
  * Lighting & ventilation

### 2️⃣ **Inventory Operations**

* ✅ Create immediate or scheduled inventory requests
* ✅ View report lists with status:

  * 🟢 Completed
  * 🟠 In Progress
  * 🟡 Pending
  * 🔴 Cancelled
* ✅ Accurate comparison between expected and counted quantities
* ✅ Detailed information for each inventory:

  * Creation & completion dates
  * Notes and comments
  * List of checked items
* ✅ Filter reports by status and date range

### 3️⃣ **Suppliers & Purchase Orders**

* ✅ Add new suppliers (companies or individuals)
* ✅ View supplier information:

  * Name, email, phone
  * Address and type (Company/Individual)
* ✅ Display each supplier’s products with prices
* ✅ Create purchase orders with:

  * Quantities and prices per product
  * Selection of different units
  * Expected delivery date
  * Additional notes
* ✅ View pending and completed orders
* ✅ Download purchase invoices

### 4️⃣ **3D Warehouse Planning**

* ✅ Interactive 3D warehouse layout
* ✅ Define areas based on a grid system
* ✅ Divide warehouse into:

  * **Zones** with detailed storage conditions
  * **Cabinets/Shelves** with logical arrangement
* ✅ Manage zone properties:

  * Temperature & humidity
  * Ventilation & lighting
  * Type (Storage, Loading, Receiving, Processing, Aisle)
* ✅ Save and retrieve design from the database
* ✅ Delete zones and cabinets with instant updates
* ✅ Display zone details in a side panel

### 5️⃣ **Orders & Promotions Management**

* ✅ Receive and view new registration requests
* ✅ Process installment requests
* ✅ View complete user profile:

  * Personal info
  * Uploaded documents (images/files)
  * Order history
* ✅ Accept or reject requests with:

  * Instant status update
  * User notification
* ✅ Add promotional offers for products
* ✅ Manage flexible discounts (percentage or fixed price)

### 6️⃣ **Smart Notification System**

* ✅ Notifications for new orders
* ✅ Alerts for low stock
* ✅ Direct navigation to action from notification
* ✅ Unread notification counter
* ✅ Manual refresh option

### 7️⃣ **System Settings & Administration**

* ✅ Points & rewards management
* ✅ Configure order and installment policies
* ✅ Create new warehouse staff accounts
* ✅ Role and permission management
* ✅ Activity logging


### **3D Design Tools**

```
- Three.js (r146+)
- WebGL (modern browser)
- HTML5 Canvas
```
---

## 📋 Project Structure

```
warehouse_management/
│
├── lib/
│   ├── core/                   
│   ├── features/                     
│   │   ├── auth/
│   │   ├── chart/
│   │   ├── group/
│   │   ├── inventory/
│   │   ├── suppliers/
│   │   ├── settings/
│   │   ├── requests/
│   │   ├── item/
│   │   ├── offers/
│   │   ├── purchase/
│   │   ├── validity/
│   │   ├── unit/
│   │   ├── report/
│   │   └── notifications/
│   ├── firebase_options.dart                      
│   ├── home_screen.dart                      
│   ├── injection_container.dart               
│   ├── main.dart                     
│   ├── nav_bar.dart                       
│   ├── network_info.dart                   
│   └── imports.dart
├── web/                            
│   ├── add_coordinators.html                     
│   ├── add_cabinet.html
│   ├── add_zones.html  
│   └── show.html                         
├── video/                          # Video demonstrations
├── test/
├── pubspec.yaml
├── .env
├── .gitignore
└── README.md
```

---

---

## 📱 **Main Screens**

### 🏠 **Home Page**

**Function:** Display a comprehensive summary of the warehouse status.

**Components:**

* ✨ Transparent AppBar with notification icon and counter.
* 📊 Summary Cards:

  * Total number of products
  * Number of pending inventories
  * Number of pending orders
  * Total inventory value
* 🔔 Latest notifications
* 🚀 Quick buttons:

  * Add Product
  * Create Inventory
  * Add Order
  * Manage Suppliers

**Interaction:**

* Tap on the notification icon → Open a Drawer with the notifications list.
* Tap on any card → Navigate to the related page.

---

### 📦 **Products Management**

#### **Products List Screen**

* Display all products in an organized table.
* Table columns:

  * Product ID
  * Product Name
  * Code/Barcode
  * Available Quantity
  * Price
  * Actions (View, Update, Delete)
* 🔍 Search and filter by:

  * Name
  * Code
  * Product Type

#### **Add New Product Screen**

**Required Fields:**

* 📄 Product Image (optional)
* 📝 Product Name
* 📊 Product Description
* 🔢 Barcode
* 🆔 Internal Code
* 📦 Available Quantity
* ⬇️ Minimum Stock
* ⬆️ Maximum Stock
* 💰 Selling Price
* 📏 Base Unit (piece, weight, volume, etc.)
* 🏢 Related Supplier (optional)
* 📂 Product Category/Group
* 🌡️ Storage Conditions:

  * Temperature (min & max)
  * Humidity (min & max)
  * Ventilation, Light, Darkness

**Validation:**

* All fields marked with * are mandatory.
* Quantities must be positive numbers.
* Price must be greater than zero.
* Minimum must be less than Maximum.

#### **Product Details Screen**

* Display full product information.
* Image and description.
* Inventory and price data.
* Storage conditions.
* List of associated units.
* Buttons: Update, Delete, Add Unit.

#### **Add Unit to Product Window**

* Select a product from dropdown.
* Select or add a new unit:

  * Unit Name (meter, kilo, liter, etc.)
  * Unit Type (piece, weight, volume)
* Enter selling price for the unit.
* Enter conversion factor (e.g., 1 carton = 12 boxes).
* Set default unit.

---

### 🔍 **Inventory Operations**

#### **Reports List Screen**

**Table displays:**

* Report ID
* Report Status (with color):

  * 🟢 Completed
  * 🟠 In Progress
  * 🟡 Pending
  * 🔴 Cancelled
* Inventory Type (Immediate/Scheduled)
* Request Date
* Completion Date (if any)
* Actions (View Details)

**Filter Options:**

* All Reports
* ✅ Completed
* ⏳ In Progress
* 🕒 Pending
* ❌ Cancelled

#### **Create New Inventory Window**

**Inventory Type:**

1. **Immediate Inventory:**

   * Executed immediately
   * No scheduling options

2. **Scheduled Inventory:**

   * Set frequency:

     * Daily
     * Weekly
     * Monthly
     * Yearly
   * Recurrence interval (e.g., every 7 days)
   * End date (optional)

**Fields:**

* Notes
* Minimum Quantity (optional)
* Target Areas (optional)

#### **Report Details Screen**

**General Information:**

* Report ID
* Current Status
* Inventory Type
* Request/Completion Dates
* Activation Status

**Scheduling Information (if any):**

* Recurrence Type
* Recurrence Interval
* End Date

**Notes:**

* Attached notes text

**Items Table:**

| Item Name | Item Code | Expected Qty | Counted Qty | Difference |
| --------- | --------- | ------------ | ----------- | ---------- |
| Product A | SKU001    | 100          | 98          | -2         |
| Product B | SKU002    | 50           | 50          | 0          |

---

### 🏢 **Suppliers Management**

#### **Suppliers List Screen**

* Display suppliers in cards.
* Supplier info:

  * Name
  * Type (Company/Individual)
  * Phone
  * Email
* 🔍 Search by name
* ➕ Add new supplier button

#### **Add Supplier Window**

**Fields:**

* Supplier Name (required)
* Phone Number (numbers only)
* Email (must contain @)
* Address
* Supplier Type:

  * 🏢 Company
  * 👤 Individual

**Validation:**

* All fields are mandatory.
* Email must contain @.
* Phone must be numbers only.

#### **Supplier Products Screen**

* Table of supplier’s products.
* Columns:

  * Product Name
  * Product Code
  * Description
  * Supplier Cost
  * Actions
* ✅ Select multiple products
* ➕ "Create Order" button when selected

#### **Create Purchase Order Window**

**Components:**

1. **Selected Products:**

   * For each product:

     * Name & Code
     * Quantity (required)
     * Price (required)
     * Unit (choose from dropdown)
     * Unit weight

2. **Order Information:**

   * Expected delivery date
   * Additional notes

**Validation:**

* Quantities and prices are mandatory and must be positive.
* Unit must be selected for each product.

---

### 📋 **Requests & Offers**

#### **Registration Requests Screen**

**Requests Table:**

| Request ID | User Name | Email                                     | Phone  | Request Date | Action          |
| ---------- | --------- | ----------------------------------------- | ------ | ------------ | --------------- |
| REQ001     | Ahmed Ali | [ahmed@email.com](mailto:ahmed@email.com) | 123456 | 2024-01-15   | 👁️ View Record |

**Buttons:** Accept | Reject

#### **Installment Requests Screen**

* Same flow as registration requests with additional installment info.

#### **View Record Window (Documents)**

* Uploaded document image
* Preview option
* Open full-size image
* Close window

#### **Add Offer Screen**

**Discount Type:**

* Percentage (%)
* Fixed Amount (currency)

**Fields:**

* Enable/Disable offer
* Offer description (required)
* Start Date
* End Date
* Included products:

  * Select product
  * Specify quantity for the offer

---

### 🗂️ **Zones Management**

#### **Add Zones Page**

**Description:**
Advanced interactive page to manage warehouse areas with different storage conditions.

**Components:**

1. **Interactive 3D Interface:**

   * Grid representing warehouse (30×30 squares)
   * Each square = 1 sqm
   * Top-down view (OrthographicCamera)
   * Zoom enabled

2. **Main Sidebar:**

   * **Zone Fields:**

     * Zone Name
     * Zone Type:

       * 📦 Storage
       * 📥 Receiving
       * 📤 Loading
       * ⚙️ Processing
       * 🚶 Aisle

   * **Conditional Fields (Storage Only):**

     * Min Temp (°C)
     * Max Temp (°C)
     * Min Humidity (%)
     * Max Humidity (%)
     * ☑️ Ventilated
     * ☑️ Shaded
     * ☑️ Dark

   * **Buttons:**

     * 💾 Save Zone
     * ✅ All zones added (Proceed to next page)

3. **Details Sidebar (Selected Zone):**

   * Zone Name
   * Zone Type
   * Storage Conditions
   * Area (sqm)
   * Color Preview
   * 🗑️ Cancel Zone
   * ❌ Close

**Operations:**

* Select squares from grid (highlighted orange)
* Set zone properties
* Save zone (POST API)
* Display added zones with different colors
* Delete existing zone (DELETE API)

**Error Handling:**

* No squares selected → Show warning
* Missing data → Detailed error message
* Network error → Retry connection

---

### 🏛️ **Settings Management**

#### **General Settings Screen**

**Sections:**

1. **Points Settings**

   * Points per purchase
   * Redemption rate (points = currency)
   * Minimum points for redemption

2. **Orders Settings**

   * Minimum order value
   * Fixed delivery fees
   * Allowed payment methods
   * Return policy

3. **Installments Settings**

   * Maximum allowed installments
   * Interval between installments
   * Minimum installment value
   * Interest rate (optional)

4. **User Management**

   * List of warehouse admins
   * ➕ Add new admin:

     * Full Name
     * Email
     * Initial Password
     * Associated Department

---

### 🔔 **Notifications**

**Notifications Screen:**

* List of unread notifications
* Display:

  * Title
  * Short text
  * Date & Time
  * Read Status

**Actions:**

* Tap notification → Go to related operation
* Mark as read
* Delete notification
* Manual refresh (Pull to Refresh)

**Notification Types:**

1. 📝 New registration request
2. 💳 New installment request
3. ⬇️ Stock shortage
4. 📦 New product available
5. ✅ Request approved
6. ❌ Request rejected

---
