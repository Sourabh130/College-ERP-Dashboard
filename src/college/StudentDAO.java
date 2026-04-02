package college;

import java.util.List;
public interface StudentDAO {
    void createStudent(Student student);
    List<Student> getAllStudents();
}