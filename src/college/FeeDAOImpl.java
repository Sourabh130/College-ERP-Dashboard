package college;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FeeDAOImpl implements FeeDAO {
    @Override
    public void addFeeRecord(Fee fee) {
        String sql = "INSERT INTO fees (student_id, total_amount, amount_paid, status) VALUES (?,?,?,?)";
        try (Connection conn = DatabaseConfig.establishConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, fee.getStudentId());
            pstmt.setDouble(2, fee.getTotalAmount());
            pstmt.setDouble(3, fee.getAmountPaid());
            pstmt.setString(4, fee.getStatus());
            pstmt.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    @Override
    public List<Fee> getAllFees() {
        List<Fee> feeList = new ArrayList<>();
        // JOIN query to get the student's name from the students table
        String sql = "SELECT f.*, s.name FROM fees f JOIN students s ON f.student_id = s.id";

        try (Connection conn = DatabaseConfig.establishConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Fee f = new Fee();
                f.setId(rs.getInt("id"));
                f.setStudentId(rs.getInt("student_id"));
                f.setStudentName(rs.getString("name")); // From the JOIN
                f.setTotalAmount(rs.getDouble("total_amount"));
                f.setAmountPaid(rs.getDouble("amount_paid"));
                f.setStatus(rs.getString("status"));
                feeList.add(f);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return feeList;
    }
}