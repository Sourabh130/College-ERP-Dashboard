package college;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TransportDAOImpl implements TransportDAO {

    @Override
    public void allocateTransport(Transport transport) {
        String sql = "INSERT INTO transport (student_id, route_name, pickup_point, bus_number) VALUES (?,?,?,?)";

        try (Connection conn = DatabaseConfig.establishConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, transport.getStudentId());
            pstmt.setString(2, transport.getRouteName());
            pstmt.setString(3, transport.getPickupPoint());
            pstmt.setString(4, transport.getBusNumber());

            pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<Transport> getAllAllocations() {
        List<Transport> transportList = new ArrayList<>();
        String sql = "SELECT t.*, s.name FROM transport t JOIN students s ON t.student_id = s.id";

        try (Connection conn = DatabaseConfig.establishConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Transport t = new Transport();
                t.setId(rs.getInt("id"));
                t.setStudentId(rs.getInt("student_id"));
                t.setStudentName(rs.getString("name"));
                t.setRouteName(rs.getString("route_name"));
                t.setPickupPoint(rs.getString("pickup_point"));
                t.setBusNumber(rs.getString("bus_number"));

                transportList.add(t);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return transportList;
    }
}