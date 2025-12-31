package novelnest.model;

import java.io.*;
import java.util.*;

public class BookManager {
    public List<BOOK> getCatalog(String filePath) {
        List<BOOK> allBooks = new ArrayList<>();
        // Use the filePath variable passed from the JSP
        try (BufferedReader br = new BufferedReader(new FileReader(filePath))) {
            String line;
            while ((line = br.readLine()) != null) {
                String[] details = line.split(",");
                if (details.length == 6) {
                    BOOK b = new BOOK(
                            details[0].trim(),
                            details[1].trim(),
                            Double.parseDouble(details[2].trim()),
                            details[3].trim(),
                            Integer.parseInt(details[4].trim()),
                            details[5].trim()
                    );
                    allBooks.add(b);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return allBooks;
    }
}
