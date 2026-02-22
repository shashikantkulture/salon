# Quick Start Guide

Get your Salon E-Commerce website up and running in 5 minutes!

## Prerequisites Checklist

- [ ] Node.js 18+ installed
- [ ] MongoDB running (local or Atlas account)
- [ ] Razorpay account (free test account)

## Quick Setup

### 1. Install Dependencies
```bash
npm install
```

### 2. Create `.env.local` file
```env
MONGODB_URI=mongodb://localhost:27017/salon-ecommerce
RAZORPAY_KEY_ID=your_test_key_id
RAZORPAY_KEY_SECRET=your_test_key_secret
JWT_SECRET=any_random_string
NEXT_PUBLIC_APP_URL=http://localhost:3000
```

### 3. Seed Sample Products (Optional)
```bash
npx ts-node scripts/seed-products.ts
```

### 4. Start Development Server
```bash
npm run dev
```

### 5. Open Browser
Navigate to: http://localhost:3000

## Test the Application

1. **Browse Products**: Go to `/products`
2. **View Product**: Click any product to see details
3. **Add to Cart**: Select options and add to cart
4. **Checkout**: Go to cart → Checkout
5. **Test Payment**: Use Razorpay test card:
   - Card: 4111 1111 1111 1111
   - CVV: Any 3 digits
   - Expiry: Any future date

## Admin Access

- **Dashboard**: `/admin`
- **Products**: `/admin/products`
- **Orders**: `/admin/orders`

## Common Commands

```bash
# Development
npm run dev

# Production Build
npm run build
npm start

# Lint
npm run lint

# Seed Products
npx ts-node scripts/seed-products.ts
```

## Need Help?

- See [SETUP.md](SETUP.md) for detailed setup instructions
- See [README.md](README.md) for full documentation
- Check browser console for errors
- Verify environment variables are set correctly

## Next Steps

1. Customize products and branding
2. Add your own products via admin panel
3. Test complete shopping flow
4. Deploy to production (see README.md)

Happy coding! 🚀
