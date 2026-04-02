package college;
import java.util.List;

public interface FeeDAO {
    void addFeeRecord(Fee fee);
    List<Fee> getAllFees();
}