package college;

public class Book {
    private int id;
    private String title;
    private String author;
    private String status;
    private int studentId;
    private String studentName;

    public Book() {}

    public Book(int id, String title, String author, String status, int studentId, String studentName) {
        this.id = id;
        this.title = title;
        this.author = author;
        this.status = status;
        this.studentId = studentId;
        this.studentName = studentName;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getAuthor() { return author; }
    public void setAuthor(String author) { this.author = author; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public int getStudentId() { return studentId; }
    public void setStudentId(int studentId) { this.studentId = studentId; }

    public String getStudentName() { return studentName; }
    public void setStudentName(String studentName) { this.studentName = studentName; }
}