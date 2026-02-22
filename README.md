# Salon E-Commerce Website

A complete, responsive e-commerce website built with Next.js 14, TypeScript, MongoDB, and Razorpay payment integration. This project provides a full-featured online store for beauty and salon products.

## Features

### Customer Features
- **Homepage** with hero carousel, featured products, and about section
- **Product Listing** with category filters and search functionality
- **Product Detail** page with image slider, size/color selection, and add to cart
- **Shopping Cart** with quantity management
- **Checkout** with shipping form and Razorpay payment integration
- **Order Confirmation** page with order details

### Admin Features
- **Admin Dashboard** with statistics overview
- **Product Management** - Create, read, update, and delete products
- **Order Management** - View and update order status

## Tech Stack

- **Frontend**: Next.js 14 (App Router), React, TypeScript
- **Styling**: Tailwind CSS
- **State Management**: Zustand
- **Database**: MongoDB with Mongoose
- **Payment Gateway**: Razorpay
- **Image Carousel**: Swiper.js
- **Notifications**: React Hot Toast

## Prerequisites

Before you begin, ensure you have the following installed:
- Node.js 18+ and npm/yarn
- MongoDB (local or MongoDB Atlas account)
- Razorpay account (for payment integration)

## Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd salon-website
   ```

2. **Install dependencies**
   ```bash
   npm install
   # or
   yarn install
   ```

3. **Set up environment variables**
   
   Create a `.env.local` file in the root directory:
   ```env
   # MongoDB Connection
   MONGODB_URI=mongodb://localhost:27017/salon-ecommerce
   # Or use MongoDB Atlas:
   # MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/salon-ecommerce

   # Razorpay Keys (Get from Razorpay Dashboard)
   RAZORPAY_KEY_ID=your_razorpay_key_id
   RAZORPAY_KEY_SECRET=your_razorpay_key_secret

   # JWT Secret (for admin authentication - optional)
   JWT_SECRET=your_jwt_secret_key_here

   # Next.js App URL
   NEXT_PUBLIC_APP_URL=http://localhost:3000
   ```

4. **Set up MongoDB**
   
   - **Local MongoDB**: Make sure MongoDB is running on your machine
   - **MongoDB Atlas**: 
     1. Create a free account at [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
     2. Create a new cluster
     3. Get your connection string and add it to `.env.local`

5. **Set up Razorpay**
   
   1. Sign up at [Razorpay](https://razorpay.com/)
   2. Go to Settings → API Keys
   3. Generate Test/Live keys
   4. Add `Key ID` and `Key Secret` to `.env.local`

6. **Run the development server**
   ```bash
   npm run dev
   # or
   yarn dev
   ```

7. **Open your browser**
   
   Navigate to [http://localhost:3000](http://localhost:3000)

## Project Structure

```
salon-website/
├── app/
│   ├── api/              # API routes
│   │   ├── products/      # Product CRUD operations
│   │   ├── orders/        # Order management
│   │   └── razorpay/      # Payment integration
│   ├── admin/             # Admin panel pages
│   ├── cart/              # Shopping cart page
│   ├── checkout/          # Checkout page
│   ├── order-confirmation/ # Order confirmation page
│   ├── products/          # Product listing and detail pages
│   ├── about/             # About page
│   ├── contact/           # Contact page
│   ├── layout.tsx         # Root layout
│   ├── page.tsx           # Homepage
│   └── globals.css        # Global styles
├── components/            # React components
│   ├── Navbar.tsx
│   ├── Footer.tsx
│   ├── HeroCarousel.tsx
│   └── ProductCard.tsx
├── lib/                   # Utility functions
│   ├── mongodb.ts         # MongoDB connection
│   └── cart-store.ts      # Zustand cart store
├── models/                # Mongoose models
│   ├── Product.ts
│   ├── Order.ts
│   └── User.ts
└── public/                # Static assets
```

## API Routes

### Products
- `GET /api/products` - Get all products (with optional filters)
- `GET /api/products/[slug]` - Get single product
- `POST /api/products` - Create product (Admin)
- `PUT /api/products/[slug]` - Update product (Admin)
- `DELETE /api/products/[slug]` - Delete product (Admin)

### Orders
- `GET /api/orders` - Get all orders
- `GET /api/orders/[id]` - Get single order
- `POST /api/orders` - Create order
- `PUT /api/orders/[id]` - Update order status

### Razorpay
- `POST /api/razorpay/create-order` - Create Razorpay order
- `POST /api/razorpay/verify-payment` - Verify payment signature
- `GET /api/razorpay/get-key` - Get Razorpay public key

## Usage

### Adding Products (Admin)

1. Navigate to `/admin/products`
2. Click "Add Product"
3. Fill in the product details:
   - Name, description, category
   - Price and original price (for discounts)
   - Stock quantity
   - Images (comma-separated URLs)
   - Sizes and colors (optional, comma-separated)
   - Mark as featured if needed
4. Click "Create Product"

### Managing Orders (Admin)

1. Navigate to `/admin/orders`
2. View all orders with their status
3. Update order status using the dropdown

### Shopping Flow

1. Browse products on the homepage or products page
2. Click on a product to view details
3. Select size/color and quantity
4. Add to cart
5. Go to cart and review items
6. Proceed to checkout
7. Fill shipping information
8. Complete payment via Razorpay
9. View order confirmation

## Deployment

### Deploy to Vercel (Recommended)

1. **Push your code to GitHub**

2. **Import to Vercel**
   - Go to [Vercel](https://vercel.com)
   - Click "New Project"
   - Import your GitHub repository

3. **Add Environment Variables**
   - Add all variables from `.env.local` to Vercel's environment variables

4. **Deploy**
   - Vercel will automatically deploy your app
   - Your app will be live at `https://your-project.vercel.app`

### Deploy to Other Platforms

#### Netlify
1. Build command: `npm run build`
2. Publish directory: `.next`
3. Add environment variables in Netlify dashboard

#### Render
1. Create a new Web Service
2. Connect your repository
3. Build command: `npm install && npm run build`
4. Start command: `npm start`
5. Add environment variables

### MongoDB Atlas Setup for Production

1. Create a MongoDB Atlas cluster
2. Add your production IP to whitelist (or use 0.0.0.0/0 for all IPs)
3. Create a database user
4. Get connection string and add to environment variables

### Razorpay Production Setup

1. Switch to Live mode in Razorpay dashboard
2. Get Live API keys
3. Update environment variables with Live keys
4. Test payments in production mode

## Environment Variables Reference

| Variable | Description | Required |
|----------|-------------|----------|
| `MONGODB_URI` | MongoDB connection string | Yes |
| `RAZORPAY_KEY_ID` | Razorpay API Key ID | Yes |
| `RAZORPAY_KEY_SECRET` | Razorpay API Key Secret | Yes |
| `JWT_SECRET` | Secret for JWT tokens (admin auth) | Optional |
| `NEXT_PUBLIC_APP_URL` | Your app URL | Yes |

## Troubleshooting

### MongoDB Connection Issues
- Ensure MongoDB is running (if local)
- Check connection string format
- Verify network access (for Atlas)

### Razorpay Payment Issues
- Verify API keys are correct
- Check if you're using Test/Live keys appropriately
- Ensure webhook URLs are configured (if using webhooks)

### Build Errors
- Clear `.next` folder: `rm -rf .next`
- Delete `node_modules` and reinstall: `rm -rf node_modules && npm install`
- Check Node.js version (should be 18+)

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is open source and available under the [MIT License](LICENSE).

## Support

For support, email info@salonstore.com or create an issue in the repository.

## Acknowledgments

- [Next.js](https://nextjs.org/)
- [Tailwind CSS](https://tailwindcss.com/)
- [Razorpay](https://razorpay.com/)
- [MongoDB](https://www.mongodb.com/)
