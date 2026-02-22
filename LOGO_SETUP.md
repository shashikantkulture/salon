# Logo Setup Instructions

## How to Add Your Alankriti Logo

1. **Prepare your logo file:**
   - Format: PNG (recommended) or SVG
   - Recommended size: 180px width × 50px height (or proportional)
   - Background: Transparent or white (will work best on the navbar)

2. **Add the logo file:**
   - Place your logo file in the `public` folder
   - Name it exactly: `logo.png`
   - Full path should be: `public/logo.png`

3. **If your logo is a different format:**
   - If you have `logo.jpg`, rename it to `logo.png` or update `components/Logo.tsx`:
     ```tsx
     src="/logo.jpg"  // Change this line
     ```
   - If you have `logo.svg`, update `components/Logo.tsx`:
     ```tsx
     src="/logo.svg"  // Change this line
     ```

4. **Test the logo:**
   - The navbar will automatically show your logo
   - If the image doesn't load, it will fallback to text: "Alankriti Makeup Studio & Salon"

## Current Setup

- **Logo Component**: `components/Logo.tsx`
- **Logo Location**: `/public/logo.png`
- **Fallback**: Text logo with green "Alankriti" text

## Logo Specifications

Based on your logo design:
- **Colors**: Green (#16a34a) for text, Pink for lotus flower
- **Style**: Modern, elegant
- **Brand Name**: Alankriti
- **Tagline**: Makeup Studio & Salon

The logo component is already set up and will automatically:
- Display your logo image if `public/logo.png` exists
- Fallback to styled text logo if image is not found
- Maintain proper sizing and responsive behavior

## Quick Steps

1. Copy your logo file to: `public/logo.png`
2. Refresh your browser
3. Your logo should appear in the navbar!

If you need to adjust the logo size, edit `components/Logo.tsx`:
- Change `width={180}` and `height={50}` to your preferred dimensions
- Adjust `h-12` class for height (currently 48px / 3rem)
