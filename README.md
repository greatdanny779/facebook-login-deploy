# Facebook Login Clone

A responsive Facebook login page clone built with HTML, CSS, and JavaScript.

## Features

- Responsive design that matches Facebook's login page
- Form validation and interaction
- Admin access functionality
- Login attempt logging (local storage)
- Mobile-friendly design

## Live Demo

🚀 **Auto-deployed site will be available at:**
- Netlify: [Your site URL will appear here after deployment]
- Vercel: [Your site URL will appear here after deployment]

## Deployment

This project is configured for automatic deployment on multiple platforms:

### Netlify (Recommended)
1. Connect your GitHub repository to Netlify
2. Auto-deployment is configured via `netlify.toml`
3. Every push to main branch will trigger automatic deployment

### Vercel
1. Connect your GitHub repository to Vercel
2. Auto-deployment is configured via `vercel.json`
3. Every push to main branch will trigger automatic deployment

### GitHub Pages
1. Go to repository Settings > Pages
2. Select source branch (main)
3. Site will be available at `https://yourusername.github.io/facebook-login-deploy`

## Local Development

1. Clone the repository
2. Open `index.html` in your browser
3. No build process needed - it's a static site!

## Admin Access

- Hidden admin button in bottom-right corner (hover to see)
- Keyboard shortcut: Ctrl+Shift+A
- Default admin code: `admin123`

## File Structure

```
facebook-login-deploy/
├── index.html          # Main login page
├── script.js           # JavaScript functionality
├── styles.css          # Main styles
├── admin-login.html    # Admin login page
├── admin-dashboard.html# Admin dashboard
├── admin-script.js     # Admin functionality
├── admin-styles.css    # Admin styles
├── netlify.toml        # Netlify deployment config
├── vercel.json         # Vercel deployment config
└── README.md           # This file
```

## Security Note

This is a demonstration project. In production:
- Use HTTPS only
- Implement proper authentication
- Validate all inputs server-side
- Use secure password storage
- Add rate limiting

## License

This project is for educational purposes only.
