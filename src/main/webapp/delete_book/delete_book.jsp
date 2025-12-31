<link rel="stylesheet" type="text/css" href="delete_book.css">
<link rel="stylesheet" type="text/css" href="../sideDrawer.css">
<link rel="stylesheet" type="text/css" href="../header.css">
<script src="../Function.js"></script>

<title>Delete Book Page</title>
<div id="sideDrawer" class="side-drawer">
    <div class="drawer-header">
        <h3>Menu</h3>
        <button class="close-btn" onclick="toggleSidebar()">&times;</button>
    </div>
    <div class="drawer-content">
        <a href="../index.jsp">Home</a>
        <hr>
        <p class="section-title">User Account</p>
        <a href="#">My Profile</a>
        <a href="#">Settings</a>
        <hr>
        <p class="section-title">Book Management</p>
        <a href="../add_book/add_book.jsp">Add Book</a>
        <a href="../edit_book/edit_book.jsp">Edit Book</a>
        <a href="delete_book.jsp">Delete Book</a>
    </div>
</div>

<div class="header">
    <div class="left-section">
        <button class="menu-trigger" onclick="toggleSidebar()">
            <img class="three-line-icon" alt="hamburgerIcon" src="../image/images%20(1).png">
        </button>
        <img class="icon" alt="icon" src="../image/icon.webp">
        <span class="icon">NOVEL NEST</span>
    </div>
</div>

<div class="main-content">
    <div class="form-container delete-border">
        <h2 class="delete-title">Delete Book from Inventory</h2>

        <div class="search-edit-section">
            <input type="text" id="deleteBookId" placeholder="Enter Book ID to Delete">
            <button type="button" class="fetch-btn">Preview Book</button>
        </div>

        <hr class="divider">

        <div class="delete-preview">
            <img src="../image/placeholder.jpg" class="current-cover-preview" alt="Book Cover">
            <div class="book-details">
                <p><strong>Title:</strong> <span id="displayTitle">Book Title</span></p>
                <p><strong>Author:</strong> <span id="displayAuthor">Book Author</span></p>
                <p class="warning-text">Warning: This action cannot be undone.</p>
            </div>
        </div>

        <form action="../servlets/DeleteBookServlet" method="post">
            <input type="hidden" name="bookId" id="confirmBookId" value="">

            <div class="button-group">
                <button type="submit" class="delete-btn" onclick="return confirm('Are you absolutely sure?')">
                    Permanently Delete
                </button>
                <a href="../index.jsp" class="cancel-btn">Back to Home Page</a>
            </div>
        </form>
    </div>
</div>