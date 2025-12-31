<link rel="stylesheet" type="text/css" href="add_book.css">
<link rel="stylesheet" type="text/css" href="../sideDrawer.css">
<link rel="stylesheet" type="text/css" href="../header.css">
<script src="../Function.js"></script>

<title>Add Book Page</title>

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
        <a href="add_book.jsp">Add Book</a>
        <a href="../edit_book/edit_book.jsp">Edit Book</a>
        <a href="../delete_book/delete_book.jsp">Delete Book</a>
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
    <div class="form-container">
        <h2>Add New Book to Collection</h2>
        <form action="AddBookServlet" method="post" enctype="multipart/form-data">
            <div class="input-group">
                <label for="title">Book Title</label>
                <input type="text" id="title" name="title" placeholder="Enter book title" required>
            </div>

            <div class="input-group">
                <label for="author">Author Name</label>
                <input type="text" id="author" name="author" placeholder="Enter author name" required>
            </div>

            <div class="row">
                <div class="input-group">
                    <label for="price">Price ($)</label>
                    <input type="number" id="price" name="price" step="0.01" placeholder="0.00" required>
                </div>
                <div class="input-group">
                    <label for="quantity">Quantity</label>
                    <input type="number" id="quantity" name="quantity" placeholder="0" required>
                </div>
            </div>

            <div class="input-group">
                <label for="category">Category</label>
                <select id="category" name="category">
                    <option value="Classic">Classic</option>
                    <option value="Education">Education</option>
                    <option value="Fantasy">Fantasy</option>
                    <option value="Other">Other</option>
                </select>
            </div>

            <div class="input-group">
                <label for="bookImage">Book Cover Image</label>
                <input type="file" id="bookImage" name="bookImage" accept="image/*" required>
            </div>

            <button type="submit" class="submit-btn">Add Book</button>
        </form>
    </div>
</div>