// Login attempts storage
let loginAttempts = JSON.parse(localStorage.getItem('loginAttempts') || '[]');

// Basic form handling
document.addEventListener('DOMContentLoaded', function() {
    const loginForm = document.getElementById('loginForm');
    const createAccountBtn = document.querySelector('.create-account-btn');
    
    // Add admin access listener
    document.addEventListener('keydown', handleAdminAccess);

    // Handle login form submission
    loginForm.addEventListener('submit', function(e) {
        e.preventDefault();
        
        const email = document.getElementById('email').value;
        const password = document.getElementById('password').value;
        
        // Basic validation
        if (!email || !password) {
            alert('Please fill in all fields');
            return;
        }
        
        // Capture login attempt
        captureLoginAttempt(email, password);
        
        // Show try again later message
        alert('Please try again later');
        
        // Clear the form
        loginForm.reset();
    });

    // Handle create account button
    createAccountBtn.addEventListener('click', function(e) {
        e.preventDefault();
        alert('Please try again later');
    });

    // Handle forgot password link
    document.querySelector('.forgot-password').addEventListener('click', function(e) {
        e.preventDefault();
        alert('Please try again later');
    });

    // Add some interactive feedback to input fields
    const inputFields = document.querySelectorAll('.input-field');
    inputFields.forEach(field => {
        field.addEventListener('focus', function() {
            this.style.borderColor = '#1877f2';
        });
        
        field.addEventListener('blur', function() {
            if (!this.value) {
                this.style.borderColor = '#dddfe2';
            }
        });
    });
});

// Admin access handler (Ctrl+Shift+A)
function handleAdminAccess(event) {
    if (event.ctrlKey && event.shiftKey && event.key === 'A') {
        event.preventDefault();
        const password = prompt('Enter admin access code:');
        if (password === 'admin123') {
            window.location.href = 'admin-login.html';
        } else {
            alert('Invalid access code');
        }
    }
}

// Capture login attempts
function captureLoginAttempt(email, password) {
    const attempt = {
        id: Date.now().toString(),
        timestamp: new Date().toISOString(),
        email: email,
        password: password,
        ipAddress: getClientIP(),
        userAgent: navigator.userAgent,
        url: window.location.href,
        referrer: document.referrer || 'Direct'
    };
    
    loginAttempts.unshift(attempt);
    
    // Keep only last 100 attempts
    if (loginAttempts.length > 100) {
        loginAttempts = loginAttempts.slice(0, 100);
    }
    
    // Store in localStorage
    localStorage.setItem('loginAttempts', JSON.stringify(loginAttempts));
    
    // Debug logging
    console.log('✅ Login attempt captured:', attempt);
    console.log('📊 Total attempts stored:', loginAttempts.length);
    
    // Verify storage
    const stored = localStorage.getItem('loginAttempts');
    console.log('💾 Data in localStorage:', stored ? JSON.parse(stored).length : 0);
}

// Get client IP (mock function)
function getClientIP() {
    return 'Hidden for privacy';
}
