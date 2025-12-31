package novelnest.model;

public class BOOK {
    private String title;
    private double price;
    private String author;
    private String imagePath;
    private int quantity;
    private String category;

    // Constructor to demonstrate OOP
    public BOOK(String title, String author, double price, String imagePath, int quantity, String category) {
        this.title = title;
        this.author = author;
        this.price = price;
        this.imagePath = imagePath;
        this.quantity = quantity;
        this.category=category;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getAuthor() {
        return author;
    }

    public void setAuthor(String author) {
        this.author = author;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getTitle() {
        return title;
    }

    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }
}