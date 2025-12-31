function toggleSidebar() {
    const sidebar = document.getElementById("sideDrawer");
    const overlay = document.getElementById("sidebarOverlay");

    // Add or remove the 'active' class
    sidebar.classList.toggle("active");
    overlay.classList.toggle("active");

    // Optional: Prevent the main page from scrolling while menu is open
    if (sidebar.classList.contains("active")) {
        document.body.style.overflow = "hidden";
    } else {
        document.body.style.overflow = "auto";
    }
}

