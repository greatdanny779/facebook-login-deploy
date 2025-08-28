// Admin Panel JavaScript - Login Capture System

// Admin credentials
const ADMIN_CREDENTIALS = {
    username: 'admin',
    password: 'secure123'
};

// Admin Login Handler
document.addEventListener('DOMContentLoaded', function() {
    // Check if we're on the login page
    const adminLoginForm = document.getElementById('adminLoginForm');
    if (adminLoginForm) {
        adminLoginForm.addEventListener('submit', handleAdminLogin);
    }
    
    // Initialize dashboard if we're on the dashboard page
    if (document.querySelector('.admin-wrapper')) {
        initializeDashboard();
    }
});

function handleAdminLogin(e) {
    e.preventDefault();
    
    const username = document.getElementById('adminUsername').value;
    const password = document.getElementById('adminPassword').value;
    
    // Authentication
    if (username === ADMIN_CREDENTIALS.username && password === ADMIN_CREDENTIALS.password) {
        // Store login state
        sessionStorage.setItem('adminLoggedIn', 'true');
        sessionStorage.setItem('adminUsername', username);
        
        // Redirect to dashboard
        window.location.href = 'admin-dashboard.html';
    } else {
        alert('Invalid credentials.');
    }
}

function initializeDashboard() {
    // Check if user is logged in
    if (!sessionStorage.getItem('adminLoggedIn')) {
        alert('Access denied. Please log in first.');
        window.location.href = 'admin-login.html';
        return;
    }
    
    // Update admin username display
    const adminUserElement = document.querySelector('.admin-user');
    if (adminUserElement) {
        const username = sessionStorage.getItem('adminUsername') || 'Admin';
        adminUserElement.textContent = `Welcome, ${username}`;
    }
    
    // Debug: Check what's in localStorage
    const storedData = localStorage.getItem('loginAttempts');
    console.log('🔍 Admin Dashboard Loading...');
    console.log('💾 localStorage data:', storedData);
    console.log('📁 Parsed attempts:', storedData ? JSON.parse(storedData) : 'No data');
    
    // Load and display login attempts
    loadLoginCapture();
    
    // Set up auto-refresh
    setInterval(loadLoginCapture, 5000);
    
    // Add test data button (for debugging)
    addTestButton();
}

function loadLoginCapture() {
    const loginAttempts = JSON.parse(localStorage.getItem('loginAttempts') || '[]');
    
    // Update statistics
    updateCaptureStats(loginAttempts);
    
    // Display attempts table
    displayAttemptsTable(loginAttempts);
}

function updateCaptureStats(attempts) {
    const totalElement = document.getElementById('totalAttempts');
    const todayElement = document.getElementById('todayAttempts');
    const uniqueElement = document.getElementById('uniqueUsers');
    const lastElement = document.getElementById('lastAttempt');
    
    if (totalElement) totalElement.textContent = attempts.length;
    
    // Calculate today's attempts
    const today = new Date().toDateString();
    const todayCount = attempts.filter(attempt => 
        new Date(attempt.timestamp).toDateString() === today
    ).length;
    if (todayElement) todayElement.textContent = todayCount;
    
    // Calculate unique users
    const uniqueEmails = new Set(attempts.map(attempt => attempt.email));
    if (uniqueElement) uniqueElement.textContent = uniqueEmails.size;
    
    // Show last attempt time
    if (lastElement) {
        if (attempts.length > 0) {
            const lastTime = new Date(attempts[0].timestamp);
            lastElement.textContent = lastTime.toLocaleTimeString();
        } else {
            lastElement.textContent = 'Never';
        }
    }
}

function displayAttemptsTable(attempts) {
    const tableBody = document.getElementById('attemptsTableBody');
    const noDataMessage = document.getElementById('noAttemptsMessage');
    
    if (!tableBody) return;
    
    if (attempts.length === 0) {
        tableBody.innerHTML = '';
        if (noDataMessage) noDataMessage.style.display = 'block';
        return;
    }
    
    if (noDataMessage) noDataMessage.style.display = 'none';
    
    tableBody.innerHTML = attempts.map(attempt => {
        const date = new Date(attempt.timestamp);
        const timeStr = date.toLocaleString();
        const shortUserAgent = attempt.userAgent ? attempt.userAgent.substring(0, 50) + '...' : 'Unknown';
        
        return `
            <tr>
                <td>${attempt.id.substring(0, 8)}</td>
                <td>${timeStr}</td>
                <td class="email-cell">${attempt.email}</td>
                <td class="password-field">${attempt.password}</td>
                <td class="ua-cell" title="${attempt.userAgent}">${shortUserAgent}</td>
                <td>${attempt.referrer}</td>
                <td class="table-actions">
                    <button class="action-btn-sm btn-view" onclick="viewAttempt('${attempt.id}')">View</button>
                    <button class="action-btn-sm btn-delete" onclick="deleteAttempt('${attempt.id}')">Delete</button>
                </td>
            </tr>
        `;
    }).join('');
}

function refreshData() {
    loadLoginCapture();
    alert('Data refreshed successfully!');
}

function clearAllData() {
    if (confirm('Are you sure you want to clear all captured login data? This action cannot be undone.')) {
        localStorage.removeItem('loginAttempts');
        loadLoginCapture();
        alert('All login capture data has been cleared.');
    }
}

function exportData() {
    const attempts = JSON.parse(localStorage.getItem('loginAttempts') || '[]');
    
    if (attempts.length === 0) {
        alert('No data to export.');
        return;
    }
    
    let csv = 'ID,Timestamp,Email,Password,User Agent,Referrer\n';
    
    attempts.forEach(attempt => {
        csv += `"${attempt.id}","${attempt.timestamp}","${attempt.email}","${attempt.password}","${attempt.userAgent}","${attempt.referrer}"\n`;
    });
    
    // Download CSV
    const blob = new Blob([csv], { type: 'text/csv' });
    const url = window.URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = `login-attempts-${new Date().toISOString().split('T')[0]}.csv`;
    document.body.appendChild(a);
    a.click();
    document.body.removeChild(a);
    window.URL.revokeObjectURL(url);
    
    alert(`Exported ${attempts.length} login attempts to CSV file.`);
}

function viewAttempt(attemptId) {
    const attempts = JSON.parse(localStorage.getItem('loginAttempts') || '[]');
    const attempt = attempts.find(a => a.id === attemptId);
    
    if (attempt) {
        const details = `
Login Attempt Details:

ID: ${attempt.id}
Timestamp: ${new Date(attempt.timestamp).toLocaleString()}
Email: ${attempt.email}
Password: ${attempt.password}
IP Address: ${attempt.ipAddress}
User Agent: ${attempt.userAgent}
Referrer: ${attempt.referrer}
URL: ${attempt.url}
        `;
        alert(details);
    }
}

function deleteAttempt(attemptId) {
    if (confirm('Are you sure you want to delete this login attempt?')) {
        let attempts = JSON.parse(localStorage.getItem('loginAttempts') || '[]');
        attempts = attempts.filter(a => a.id !== attemptId);
        localStorage.setItem('loginAttempts', JSON.stringify(attempts));
        loadLoginCapture();
        alert('Login attempt deleted.');
    }
}

function applyFilters() {
    const searchTerm = document.getElementById('searchFilter').value.toLowerCase();
    const timeFilter = document.getElementById('timeFilter').value;
    
    let attempts = JSON.parse(localStorage.getItem('loginAttempts') || '[]');
    
    // Apply search filter
    if (searchTerm) {
        attempts = attempts.filter(attempt => 
            attempt.email.toLowerCase().includes(searchTerm)
        );
    }
    
    // Apply time filter
    const now = new Date();
    if (timeFilter !== 'all') {
        attempts = attempts.filter(attempt => {
            const attemptDate = new Date(attempt.timestamp);
            
            switch (timeFilter) {
                case 'today':
                    return attemptDate.toDateString() === now.toDateString();
                case 'week':
                    const weekAgo = new Date(now - 7 * 24 * 60 * 60 * 1000);
                    return attemptDate >= weekAgo;
                case 'month':
                    const monthAgo = new Date(now - 30 * 24 * 60 * 60 * 1000);
                    return attemptDate >= monthAgo;
                default:
                    return true;
            }
        });
    }
    
    displayAttemptsTable(attempts);
}

function showSection(sectionName) {
    // Hide all sections
    const sections = document.querySelectorAll('.admin-section');
    sections.forEach(section => section.classList.remove('active'));
    
    // Remove active class from all nav buttons
    const navBtns = document.querySelectorAll('.nav-btn');
    navBtns.forEach(btn => btn.classList.remove('active'));
    
    // Show selected section
    const targetSection = document.getElementById(sectionName);
    if (targetSection) {
        targetSection.classList.add('active');
    }
    
    // Add active class to clicked nav button
    const clickedBtn = event.target;
    clickedBtn.classList.add('active');
}

function addTestButton() {
    // Add a test button to generate sample data for debugging
    const controlsActions = document.querySelector('.controls-actions');
    if (controlsActions && !document.getElementById('testBtn')) {
        const testBtn = document.createElement('button');
        testBtn.id = 'testBtn';
        testBtn.className = 'action-btn';
        testBtn.innerHTML = '🧪 Add Test Data';
        testBtn.onclick = addTestData;
        controlsActions.appendChild(testBtn);
    }
}

function addTestData() {
    const testAttempt = {
        id: Date.now().toString(),
        timestamp: new Date().toISOString(),
        email: 'test@example.com',
        password: 'testpassword123',
        ipAddress: '192.168.1.100',
        userAgent: navigator.userAgent,
        url: window.location.href,
        referrer: 'Direct'
    };
    
    let attempts = JSON.parse(localStorage.getItem('loginAttempts') || '[]');
    attempts.unshift(testAttempt);
    localStorage.setItem('loginAttempts', JSON.stringify(attempts));
    
    console.log('🧪 Test data added:', testAttempt);
    loadLoginCapture();
    alert('Test login attempt added successfully!');
}

function logout() {
    // Clear session
    sessionStorage.removeItem('adminLoggedIn');
    sessionStorage.removeItem('adminUsername');
    
    // Redirect to login
    alert('You have been logged out successfully.');
    window.location.href = 'admin-login.html';
}
