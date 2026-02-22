# Setup Guide

This guide will help you set up the Salon E-Commerce website on your local machine.

## Step 1: Install Dependencies

```bash
npm install
```

## Step 2: Set Up MongoDB

### Option A: Local MongoDB

1. Install MongoDB on your machine:
   - **Windows**: Download from [MongoDB Download Center](https://www.mongodb.com/try/download/community)
   - **Mac**: `brew install mongodb-community`
   - **Linux**: Follow [MongoDB Installation Guide](https://docs.mongodb.com/manual/installation/)

2. Start MongoDB service:
   ```bash
   # Windows
   net start MongoDB
   
   # Mac/Linux
   mongod
   ```

3. Your connection string will be: `mongodb://localhost:27017/salon-ecommerce`

### Option B: MongoDB Atlas (Cloud)

1. Go to [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
2. Create a free account
3. Create a new cluster (Free tier M0)
4. Create a database user
5. Whitelist your IP address (or use 0.0.0.0/0 for development)
6. Get your connection string from "Connect" → "Connect your application"
7. Replace `<password>` with your database user password

## Step 3: Set Up Razorpay

1. Go to [Razorpay](https://razorpay.com/)
2. Sign up for a free account
3. Go to Settings → API Keys
4. Generate **Test Keys** (for development)
5. Copy the **Key ID** and **Key Secret**

## Step 4: Create Environment File

1. Copy `.env.example` to `.env.local`:
   ```bash
   cp .env.example .env.local
   ```

2. Edit `.env.local` and add your values:
   ```env
   MONGODB_URI=mongodb://localhost:27017/salon-ecommerce
   # OR for MongoDB Atlas:
   # MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/salon-ecommerce

   RAZORPAY_KEY_ID=rzp_test_xxxxxxxxxxxxx
   RAZORPAY_KEY_SECRET=your_razorpay_key_secret

   JWT_SECRET=your_random_secret_key_here

   NEXT_PUBLIC_APP_URL=http://localhost:3000
   ```

## Step 5: Seed Sample Data (Optional)

To add sample products to your database:

```bash
# Make sure your .env.local is set up first
npx ts-node scripts/seed-products.ts
```

This will add 8 sample products to your database.

## Step 6: Run the Development Server

```bash
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) in your browser.

## Step 7: Access Admin Panel

Navigate to `/admin` to access the admin dashboard where you can:
- View statistics
- Manage products
- Manage orders

## Troubleshooting

### MongoDB Connection Error

- **Local MongoDB**: Ensure MongoDB service is running
- **MongoDB Atlas**: 
  - Check your IP is whitelisted
  - Verify connection string has correct password
  - Ensure cluster is running (not paused)

### Razorpay Payment Not Working

- Verify you're using Test keys (not Live keys) for development
- Check that `RAZORPAY_KEY_ID` and `RAZORPAY_KEY_SECRET` are correct
- Ensure Razorpay checkout script is loading (check browser console)

### Build Errors

```bash
# Clear cache and reinstall
rm -rf .next node_modules
npm install
npm run dev
```

### Port Already in Use

If port 3000 is already in use:

```bash
# Kill the process using port 3000
# Windows
netstat -ano | findstr :3000
taskkill /PID <PID> /F

# Mac/Linux
lsof -ti:3000 | xargs kill -9

# Or use a different port
PORT=3001 npm run dev
```

## Next Steps

1. Customize the design and branding
2. Add more products through the admin panel
3. Test the complete shopping flow
4. Set up production environment variables
5. Deploy to Vercel/Netlify/Render

## Production Deployment

Before deploying to production:

1. Switch Razorpay to **Live mode** and get Live API keys
2. Set up MongoDB Atlas production cluster
3. Update all environment variables in your hosting platform
4. Test payment flow in production mode

For detailed deployment instructions, see [README.md](README.md#deployment).
