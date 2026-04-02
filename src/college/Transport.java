package college;

public class Transport {
    private int id;
    private int studentId;
    private String studentName;
    private String routeName;
    private String pickupPoint;
    private String busNumber;

    public Transport() {}

    public Transport(int id, int studentId, String studentName, String routeName, String pickupPoint, String busNumber) {
        this.id = id;
        this.studentId = studentId;
        this.studentName = studentName;
        this.routeName = routeName;
        this.pickupPoint = pickupPoint;
        this.busNumber = busNumber;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getStudentId() { return studentId; }
    public void setStudentId(int studentId) { this.studentId = studentId; }

    public String getStudentName() { return studentName; }
    public void setStudentName(String studentName) { this.studentName = studentName; }

    public String getRouteName() { return routeName; }
    public void setRouteName(String routeName) { this.routeName = routeName; }

    public String getPickupPoint() { return pickupPoint; }
    public void setPickupPoint(String pickupPoint) { this.pickupPoint = pickupPoint; }

    public String getBusNumber() { return busNumber; }
    public void setBusNumber(String busNumber) { this.busNumber = busNumber; }
}