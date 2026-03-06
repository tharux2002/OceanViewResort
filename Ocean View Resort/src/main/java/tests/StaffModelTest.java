package tests;

import static org.junit.jupiter.api.Assertions.*;
import org.junit.jupiter.api.Test;
import com.oceanview.model.Staff;

public class StaffModelTest {

    @Test
    void testStaffConstructorAndGetters() {
        // 1. Setup Test Data
        String username = "receptionist_01";
        String password = "securePassword123";
        String role = "Receptionist";

       
        Staff staff = new Staff(username, password, role);

      
        assertEquals(username, staff.getUsername(), "Username should be correct.");
        assertEquals(password, staff.getPassword(), "Password should be correct.");
        assertEquals(role, staff.getRole(), "Staff role should be correct.");
    }
}