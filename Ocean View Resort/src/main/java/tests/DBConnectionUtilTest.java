package tests;

import static org.junit.jupiter.api.Assertions.*;
import org.junit.jupiter.api.Test;
import java.sql.Connection;
import java.sql.SQLException;
import com.oceanview.util.DBConnection;

public class DBConnectionUtilTest {

    @Test
    void testGetConnectionSuccess() {
        
        Connection con = DBConnection.getConnection();
        
    
        assertNotNull(con, "Database connection should be established successfully.");
        
        try {
           
            assertFalse(con.isClosed(), "Connection should remain open.");
            
            
            con.close();
            
        } catch (SQLException e) {
            fail("SQL error occurred while testing the connection: " + e.getMessage());
        }
    }
}