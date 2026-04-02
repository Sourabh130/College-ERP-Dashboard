package college;

import java.util.List;

public interface TransportDAO {
    void allocateTransport(Transport transport);
    List<Transport> getAllAllocations();
}