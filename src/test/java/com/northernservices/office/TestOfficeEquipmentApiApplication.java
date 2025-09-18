package com.northernservices.office;

import org.springframework.boot.SpringApplication;

public class TestOfficeEquipmentApiApplication {

    public static void main(String[] args) {
        SpringApplication.from(OfficeEquipmentApiApplication::main).with(TestcontainersConfiguration.class).run(args);
    }

}
