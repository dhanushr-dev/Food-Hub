document.addEventListener('DOMContentLoaded', function() {
    // 0. Dark Mode Theme Toggle & Persistence
    const currentTheme = localStorage.getItem('foodhub-theme');
    if (currentTheme === 'dark') {
        document.body.classList.add('dark-mode');
    }

    function updateThemeBtnLabels() {
        const isDark = document.body.classList.contains('dark-mode');
        document.querySelectorAll('.theme-toggle-btn').forEach(b => {
            b.innerHTML = isDark ? '☀️ Light' : '🌙 Dark';
        });
    }

    updateThemeBtnLabels();

    document.addEventListener('click', function(e) {
        const btn = e.target.closest('.theme-toggle-btn');
        if (btn) {
            e.preventDefault();
            document.body.classList.toggle('dark-mode');
            const isDark = document.body.classList.contains('dark-mode');
            localStorage.setItem('foodhub-theme', isDark ? 'dark' : 'light');
            updateThemeBtnLabels();
        }
    });



    // 1. Navigation Toggle (Mobile)
    const navToggle = document.getElementById('navToggle');
    const navLinks = document.getElementById('navLinks');
    if (navToggle && navLinks) {
        navToggle.addEventListener('click', function() {
            navLinks.classList.toggle('nav-active');
        });
    }


    // 2. Admin Sidebar Toggle (Mobile)
    const sidebarToggle = document.getElementById('sidebarToggle');
    const adminSidebar = document.querySelector('.admin-sidebar');
    if (sidebarToggle && adminSidebar) {
        sidebarToggle.addEventListener('click', function() {
            adminSidebar.classList.toggle('nav-active');
            adminSidebar.classList.toggle('sidebar-active');
        });
    }

    // 4. Quantity Controls
    function initQuantityControls() {
        document.querySelectorAll('.qty-btn-minus').forEach(btn => {
            btn.addEventListener('click', function() {
                const input = this.parentElement.querySelector('.qty-input');
                if(input) {
                    let val = parseInt(input.value) || 1;
                    if (val > 1) input.value = val - 1;
                }
            });
        });
        document.querySelectorAll('.qty-btn-plus').forEach(btn => {
            btn.addEventListener('click', function() {
                const input = this.parentElement.querySelector('.qty-input');
                if(input) {
                    let val = parseInt(input.value) || 1;
                    if (val < 99) input.value = val + 1;
                }
            });
        });
    }

    // 5. Delete Confirmation
    document.querySelectorAll('form[data-confirm]').forEach(form => {
        form.addEventListener('submit', function(e) {
            if (!confirm(this.dataset.confirm || 'Are you sure you want to proceed?')) {
                e.preventDefault();
            }
        });
    });

    // 6. Image Error Handling
    function handleImageErrors() {
        document.querySelectorAll('img[data-fallback]').forEach(img => {
            img.addEventListener('error', function() {
                this.onerror = null;
                this.style.display = 'none';
                const fallback = document.createElement('div');
                fallback.className = 'image-unavailable';
                fallback.innerHTML = '<span>Image unavailable</span>';
                this.parentElement.appendChild(fallback);
                this.parentElement.classList.add('image-error');
            });
        });
    }

    // 7. Image URL Preview (Admin)
    function initImagePreview() {
        const imageInput = document.getElementById('foodImageUrl');
        const imagePreview = document.getElementById('imagePreview');
        if (imageInput && imagePreview) {
            imageInput.addEventListener('input', function() {
                const url = this.value.trim();
                if (url && (url.startsWith('http://') || url.startsWith('https://'))) {
                    imagePreview.innerHTML = '<img src="' + url + '" alt="Preview" style="max-width:300px;max-height:200px;border-radius:8px;" onerror="this.parentElement.innerHTML=\'<p class=\\\'text-secondary\\\'>Cannot load image preview</p>\'"/>';
                } else {
                    imagePreview.innerHTML = '<p class="text-secondary">Enter a valid image URL to see preview</p>';
                }
            });
        }
    }

    // 8. Alert Auto-dismiss
    function initAlertDismiss() {
        document.querySelectorAll('.alert').forEach(alert => {
            setTimeout(() => {
                alert.style.transition = 'opacity 0.5s, transform 0.5s';
                alert.style.opacity = '0';
                alert.style.transform = 'translateY(-20px)';
                setTimeout(() => alert.remove(), 500);
            }, 5000);
        });
    }

    // 9. Search Filter Interaction
    function initFilterControls() {
        const sortSelect = document.getElementById('sortBy');
        const vegCheckbox = document.getElementById('vegOnly');
        
        if (sortSelect) {
            sortSelect.addEventListener('change', function() {
                const form = this.closest('form');
                if(form) form.submit();
            });
        }
        if (vegCheckbox) {
            vegCheckbox.addEventListener('change', function() {
                const form = this.closest('form');
                if(form) form.submit();
            });
        }
    }

    // 10. Smooth Scroll
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function(e) {
            const href = this.getAttribute('href');
            if (href && href !== '#') {
                e.preventDefault();
                const target = document.querySelector(href);
                if (target) target.scrollIntoView({ behavior: 'smooth' });
            }
        });
    });

    // 11. Navbar scroll effect
    window.addEventListener('scroll', function() {
        const navbar = document.querySelector('.navbar');
        if (navbar) {
            if (window.scrollY > 10) {
                navbar.classList.add('navbar-scrolled');
            } else {
                navbar.classList.remove('navbar-scrolled');
            }
        }
    });

    // Initialize all functions
    initQuantityControls();
    handleImageErrors();
    initImagePreview();
    initAlertDismiss();
    initFilterControls();
});

// 3. Form Validation (Global scope so it can be called from onsubmit)
function validateRegistrationForm(form) {
    const password = form.querySelector('[name="password"]');
    const confirmPassword = form.querySelector('[name="confirmPassword"]');
    const phone = form.querySelector('[name="phone"]');
    
    if (password && confirmPassword && password.value !== confirmPassword.value) {
        showAlert('Passwords do not match!', 'error');
        return false;
    }
    if (password && password.value.length < 8) {
        showAlert('Password must be at least 8 characters!', 'error');
        return false;
    }
    if (phone && !/^\d{10}$/.test(phone.value)) {
        showAlert('Phone must be 10 digits!', 'error');
        return false;
    }
    return true;
}

// 5. Confirm Action (Global scope)
function confirmAction(message) {
    return confirm(message || 'Are you sure you want to proceed?');
}

// 12. Show alert helper (Global scope)
function showAlert(message, type) {
    const existing = document.querySelector('.js-alert');
    if (existing) existing.remove();
    
    const alertDiv = document.createElement('div');
    // Map error to danger for Bootstrap-like styling if needed
    const alertType = type === 'error' ? 'danger' : (type || 'info');
    alertDiv.className = 'alert alert-' + alertType + ' js-alert';
    alertDiv.textContent = message;
    
    // Add some inline styles for the alert to ensure it's visible at the top
    alertDiv.style.position = 'fixed';
    alertDiv.style.top = '20px';
    alertDiv.style.left = '50%';
    alertDiv.style.transform = 'translateX(-50%)';
    alertDiv.style.zIndex = '9999';
    alertDiv.style.padding = '15px 20px';
    alertDiv.style.borderRadius = '5px';
    alertDiv.style.boxShadow = '0 4px 6px rgba(0,0,0,0.1)';
    if(alertType === 'danger') {
        alertDiv.style.backgroundColor = '#f8d7da';
        alertDiv.style.color = '#721c24';
        alertDiv.style.border = '1px solid #f5c6cb';
    } else {
        alertDiv.style.backgroundColor = '#d1ecf1';
        alertDiv.style.color = '#0c5460';
        alertDiv.style.border = '1px solid #bee5eb';
    }

    document.body.appendChild(alertDiv);
    
    setTimeout(() => {
        alertDiv.style.transition = 'opacity 0.5s';
        alertDiv.style.opacity = '0';
        setTimeout(() => alertDiv.remove(), 500);
    }, 4000);
}
