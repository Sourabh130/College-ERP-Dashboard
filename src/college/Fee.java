package college;

public class Fee {
    private int id;
    private int studentId;
    private String studentName; // We will grab this from the students table
    private double totalAmount;
    private double amountPaid;
    private String status;

    public Fee() {}

    public Fee(int id, int studentId, String studentName, double totalAmount, double amountPaid, String status) {
        this.id = id; this.studentId = studentId; this.studentName = studentName;
        this.totalAmount = totalAmount; this.amountPaid = amountPaid; this.status = status;
    }

    // Getters
    public int getId() { return id; }
    public int getStudentId() { return studentId; }
    public String getStudentName() { return studentName; }
    public double getTotalAmount() { return totalAmount; }
    public double getAmountPaid() { return amountPaid; }
    public String getStatus() { return status; }

    // Setters
    public void setId(int id) { this.id = id; }
    public void setStudentId(int studentId) { this.studentId = studentId; }
    public void setStudentName(String studentName) { this.studentName = studentName; }
    public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }
    public void setAmountPaid(double amountPaid) { this.amountPaid = amountPaid; }
    public void setStatus(String status) { this.status = status; }
}