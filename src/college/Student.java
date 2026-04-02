package college;

public class Student {
    private int id;
    private String name;
    private int age;
    private String email;
    private String semester;
    private String department;
    private String collegeName;


    // Default constructor
    public Student() {}

    // Parameterized constructor
    public Student(int id, String name, int age, String email, String semester, String department, String collegeName ) {
        this.id = id;
        this.name = name;
        this.age = age;
        this.email = email;
        this.semester=semester;
        this.department=department;
        this.collegeName=collegeName;
    }

    // --- Getters and Setters ---

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getSemester() {
        return semester;
    }

    public void setSemester(String semester) {
        this.semester = semester;
    }

    public String getDepartment() {
        return department;
    }

    public void setDepartment(String department) {
        this.department = department;
    }

    public String getCollegeName() {
        return collegeName;
    }

    public void setCollegeName(String collegeName) {
        this.collegeName = collegeName;
    }
}