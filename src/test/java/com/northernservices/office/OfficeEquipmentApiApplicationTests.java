package com.northernservices.office;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.context.annotation.Import;

@Import(TestcontainersConfiguration.class)
@SpringBootTest
class OfficeEquipmentApiApplicationTests {

    @Test
    void contextLoads() {
    }

}
