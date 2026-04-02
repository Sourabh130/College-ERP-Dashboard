package college;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentDAOImpl implements StudentDAO {
    @Override
    public void createStudent(Student student) {
        String sql = "INSERT INTO students (name, age, email, semester, department, college_name) VALUES (?,?,?,?,?,?)";
        try (Connection conn = DatabaseConfig.establishConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, student.getName());
            pstmt.setInt(2, student.getAge());
            pstmt.setString(3, student.getEmail());
            pstmt.setString(4, student.getSemester());
            pstmt.setString(5, student.getDepartment());
            pstmt.setString(6, student.getCollegeName());


            pstmt.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    @Override
    public List<Student> getAllStudents() {
        List<Student> list = new ArrayList<>();
        String sql = "SELECT * FROM students";
        try (Connection conn = DatabaseConfig.establishConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Student s = new Student();
                s.setId(rs.getInt("id"));
                s.setName(rs.getString("name"));
                s.setAge(rs.getInt("age"));
                s.setEmail(rs.getString("email"));
                s.setSemester(rs.getString("semester"));
                s.setDepartment(rs.getString("department"));
                s.setCollegeName(rs.getString("college_name"));

                list.add(s);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
}