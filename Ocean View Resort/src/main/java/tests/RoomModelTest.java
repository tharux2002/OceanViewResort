package tests;

import static org.junit.jupiter.api.Assertions.*;
import org.junit.jupiter.api.Test;
import com.oceanview.model.Room;

public class RoomModelTest {

    @Test
    void testRoomConstructorAndGetters() {
        // 1. Setup Test Data
        String roomNum = "105-A";
        String type = "Deluxe";
        String climate = "Air Conditioned";
        double price = 18500.00;
        String bedType = "Double King Size";
        String status = "Available";

   
        Room room = new Room(roomNum, type, climate, price, bedType, status);

        // 3. Verification (Checking if data is correct via Getters)
        assertEquals(roomNum, room.getRoomNum(), "Room number should be correct.");
        assertEquals(type, room.getType(), "Room type should be correct.");
        assertEquals(climate, room.getClimate(), "Climate condition (AC/Non-AC) should be correct.");
        assertEquals(price, room.getPrice(), 0.001, "Room price should be correct.");
        assertEquals(bedType, room.getBedType(), "Bed type should be correct.");
        assertEquals(status, room.getStatus(), "Room status should be correct.");
    }
}