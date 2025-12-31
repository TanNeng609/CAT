<%@ page import="novelnest.model.BOOK" %>
<%@ page import="novelnest.model.BookManager" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    String path = application.getRealPath("/book.txt");
    BookManager manager = new BookManager();
    List<BOOK> allBooks = manager.getCatalog(path);

    String sortType = request.getParameter("sort");
    String filterCat = request.getParameter("category");
    String inStockOnly = request.getParameter("inStockOnly");

    if (filterCat == null || filterCat.isEmpty()) {
        filterCat = "All";
    }

    List<BOOK> filteredList = new ArrayList<>();

    for(BOOK b : allBooks) {
        boolean matchesCategory = false;
        boolean matchesAvailability = true;

        // Check Category Match
        if (filterCat.equalsIgnoreCase("All")) {
            matchesCategory = true;
        } else if (filterCat.equalsIgnoreCase("Other")) {
            String cat = b.getCategory();
            if (!cat.equalsIgnoreCase("Classic") && !cat.equalsIgnoreCase("Education") && !cat.equalsIgnoreCase("Fantasy")) {
                matchesCategory = true;
            }
        } else if (b.getCategory().equalsIgnoreCase(filterCat)) {
            matchesCategory = true;
        }

        // Check Availability Match (The New Logic)
        if (inStockOnly != null && inStockOnly.equals("true")) {
            if (b.getQuantity() <= 0) {
                matchesAvailability = false;
            }
        }

        // Only add book if it passes BOTH category and availability checks
        if (matchesCategory && matchesAvailability) {
            filteredList.add(b);
        }
    }
    allBooks = filteredList;

    if (sortType != null) {
        if (sortType.equals("title1")) {
            allBooks.sort((b1, b2) -> b1.getTitle().compareToIgnoreCase(b2.getTitle()));
        } else if (sortType.equals("title2")) {
            allBooks.sort((b1,b2)->b2.getTitle().compareToIgnoreCase(b1.getTitle()));
        } else if (sortType.equals("priceLow")) {
            allBooks.sort((b1, b2) -> Double.compare(b1.getPrice(), b2.getPrice()));
        }
        else if (sortType.equals("priceHigh")) {
            allBooks.sort((b1, b2) -> Double.compare(b2.getPrice(), b1.getPrice()));
        }
    }
%>

<%
    // 1. Create a copy of the list so we don't mess up the "All Books" sorting
    List<BOOK> shuffleList = new ArrayList<>(allBooks);

    // 2. Randomize the order of the copy
    java.util.Collections.shuffle(shuffleList);

    // 3. Select the first 4 from the randomized list
    List<BOOK> recommendedBooks = new ArrayList<>();
    for(int i = 0; i < Math.min(shuffleList.size(), 4); i++) {
        recommendedBooks.add(shuffleList.get(i));
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title class="Title"> Novel Nest Product</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">


    <link rel="stylesheet" type="text/css" href="styles.css">
    <link rel="stylesheet" type="text/css" href="header.css">
    <link rel="stylesheet" type="text/css" href="sidebar.css">
    <link rel="stylesheet" type="text/css" href="sideDrawer.css">
</head>
<body>
        <div id="sideDrawer" class="side-drawer">
            <div class="drawer-header">
                <h3>Menu</h3>
                <button class="close-btn" onclick="toggleSidebar()">&times;</button>
            </div>
            <div class="drawer-content">
                <a href="index.jsp">Home</a>
                <hr>
                <p class="section-title">User Account</p>
                <a href="#">My Profile</a>
                <a href="#">Settings</a>
                <hr>
                <p class="section-title">Book Management</p>
                <a href="add_book/add_book.jsp">Add Book</a>
                <a href="edit_book/edit_book.jsp">Edit Book</a>
                <a href="delete_book/delete_book.jsp">Delete Book</a>
            </div>
        </div>

        <div id="sidebarOverlay" class="sidebar-overlay" onclick="toggleSidebar()"></div>
    <div class="header">
        <div class="left-section">
            <button class="menu-trigger" onclick="toggleSidebar()">
                <img class="three-line-icon" alt="hamburgerIcon" src="image/images%20(1).png">
            </button>
            <img class="icon" alt="icon" src="image/icon.webp">
            <span class="icon">NOVEL NEST</span>
        </div>
        <div class="middle-section">
            <input class="text" type="text" placeholder="Search">
            <button class="search-icon">
                <img class="search-button" src="image/search.png">
                <div class="tooltip" >Search </div>
            </button>
        </div>
        <div class="right-section">
            <button class="cart-icon">
                <img class="cart-button" src="image/shopping-cart.png">
                <span class="cart-button">SHOPPING CART</span>
                <div class="tooltip" >This show your cart</div>
            </button>
        </div>
    </div>
    <div class="side-bar">

        <%
            // Prepare the current stock status to append to links
            String inStockStatus = (request.getParameter("inStockOnly") != null) ? "&inStockOnly=true" : "";
        %>

        <div class="sort-section">
            <p>Sort By:</p>
            <a href="?sort=title1&category=<%= filterCat %><%= inStockStatus %>" class="sort-link">Title (A-Z)</a>
            <a href="?sort=title2&category=<%= filterCat %><%= inStockStatus %>" class="sort-link">Title (Z-A)</a>
            <a href="?sort=priceLow&category=<%= filterCat %><%= inStockStatus %>" class="sort-link">Price (Low-High)</a>
            <a href="?sort=priceHigh&category=<%= filterCat %><%= inStockStatus %>" class="sort-link">Price (High-Low)</a>
        </div>
        <form action="index.jsp" method="get" id="filterForm">
            <input type="hidden" name="sort" value="<%= (sortType != null) ? sortType : "" %>">

            <div class="category-section">
                <p>Filter by Category:</p>
                <select name="category" class="category-select" onchange="this.form.submit()">
                    <option value="All" <%= "All".equals(filterCat) ? "selected" : "" %>>All Books</option>
                    <option value="Classic" <%= "Classic".equals(filterCat) ? "selected" : "" %>>Classics</option>
                    <option value="Education" <%= "Education".equals(filterCat) ? "selected" : "" %>>Education</option>
                    <option value="Fantasy" <%= "Fantasy".equals(filterCat) ? "selected" : "" %>>Fantasy</option>
                    <option value="Other" <%= "Other".equals(filterCat) ? "selected" : "" %>>Other</option>
                </select>
            </div>

            <div class="sold_section">
                <p>Availability</p>
                <label class="checkbox-container">
                    <input type="checkbox" name="inStockOnly" value="true"
                           class="sold-tickbox" onchange="this.form.submit()"
                        <%= "true".equals(request.getParameter("inStockOnly")) ? "checked" : "" %>>
                    <span class="checkbox-text">In Stock Only</span>
                </label>
            </div>
        </form>

        <div class="reset-section" style="margin-top: 20px;">
            <a href="index.jsp" class="sort-link" style="text-align: center">
                ✕ Clear All Filters
            </a>
        </div>
    </div>


        <div class="product-container">
            <div class="recommendation-header">
                <h2>Recommended for You</h2>
            </div>

            <div class="recommendation-row">
                <% for(BOOK rb : recommendedBooks) { %>
                <div class="book-card rec-style">
                    <div class="badge"><strong>Must Read</strong></div>
                    <img src="<%= rb.getImagePath() %>" class="book-img">
                    <h3><%= rb.getTitle() %></h3>
                    <p>By <%= rb.getAuthor() %></p>
                    <p><strong>$<%= rb.getPrice() %></strong></p>

                    <% if(rb.getQuantity() > 0) { %>
                    <button class="buy-btn" onclick="addToCart('<%= rb.getTitle() %>')">Add to Cart</button>
                    <% } else { %>
                    <p class="out-of-stock">Sold Out</p>
                    <% } %>
                </div>
                <% } %>
            </div>

            <hr class="section-divider">

            <div class="catalogue-header">
                <h2>All Books</h2>
            </div>

            <div class="book-grid">
                <% for(BOOK b : allBooks) { %>
                <div class="book-card">
                    <img src="<%= b.getImagePath() %>" class="book-img">
                    <h3><%= b.getTitle() %></h3>
                    <p>By <%= b.getAuthor() %></p>
                    <p><strong>$<%= b.getPrice() %></strong></p>
                    <p>Category: <%= b.getCategory() %></p>

                    <% if(b.getQuantity() > 0) { %>
                    <p class="stock">In Stock: <%= b.getQuantity() %></p>
                    <button class="buy-btn" onclick="addToCart('<%= b.getTitle() %>')">Add to Cart</button>
                    <% } else { %>
                    <p class="out-of-stock">Sold Out</p>
                    <button class="buy-btn disabled" disabled>Out of Stock</button>
                    <% } %>
                </div>
                <% } %>
            </div>
        </div> <script src="Function.js"></script>
</body>
</html>