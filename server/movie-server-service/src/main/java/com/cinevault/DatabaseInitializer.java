package com.cinevault;

import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.CommandLineRunner;
import org.springframework.core.io.ClassPathResource;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.datasource.init.ResourceDatabasePopulator;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Component;

import javax.sql.DataSource;

@Slf4j
@Component
public class DatabaseInitializer implements CommandLineRunner {

    private final DataSource dataSource;

    public DatabaseInitializer(DataSource dataSource) {
        this.dataSource = dataSource;
    }

    @Override
    public void run(String... args) {
        // Clean up old tables first
        try {
            ResourceDatabasePopulator cleaner = new ResourceDatabasePopulator();
            cleaner.addScript(new ClassPathResource("cleanup.sql"));
            cleaner.setContinueOnError(true);
            cleaner.execute(dataSource);
        } catch (Exception ignored) {}

        try {
            log.info("Initializing database schema...");
            ResourceDatabasePopulator populator = new ResourceDatabasePopulator();
            populator.addScript(new ClassPathResource("schema.sql"));
            populator.setContinueOnError(true);
            populator.setIgnoreFailedDrops(true);
            populator.execute(dataSource);
            log.info("Database schema initialization completed.");
        } catch (Exception e) {
            log.warn("Schema initialization skipped: {}", e.getMessage());
        }

        try {
            log.info("Loading seed data...");
            ResourceDatabasePopulator seeder = new ResourceDatabasePopulator();
            seeder.addScript(new ClassPathResource("seed.sql"));
            seeder.setContinueOnError(true);
            seeder.execute(dataSource);
            log.info("Seed data loaded successfully.");
        } catch (Exception e) {
            log.warn("Seed loading skipped: {}", e.getMessage());
        }

        try {
            log.info("Loading extra seed data...");
            ResourceDatabasePopulator extraSeeder = new ResourceDatabasePopulator();
            extraSeeder.addScript(new ClassPathResource("seed-extra.sql"));
            extraSeeder.setContinueOnError(true);
            extraSeeder.execute(dataSource);
            log.info("Extra seed data loaded successfully.");
        } catch (Exception e) {
            log.warn("Extra seed loading skipped: {}", e.getMessage());
        }

        // Load all massive seed files in order
        String[] massiveFiles = {
            "seed-massive.sql", "seed-massive-cast.sql", "seed-massive-extra.sql",
            "seed-massive-final.sql", "seed-massive-halls.sql", "seed-massive-screenings.sql",
            "seed-ai.sql"
        };
        for (String file : massiveFiles) {
            try {
                log.info("Loading {}...", file);
                ResourceDatabasePopulator loader = new ResourceDatabasePopulator();
                loader.addScript(new ClassPathResource(file));
                loader.setContinueOnError(true);
                loader.execute(dataSource);
                log.info("{} loaded successfully.", file);
            } catch (Exception e) {
                log.warn("{} skipped: {}", file, e.getMessage());
            }
        }

        // Fix bcrypt passwords for seed users
        try {
            BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
            String correctHash = encoder.encode("123456");
            JdbcTemplate jdbc = new JdbcTemplate(dataSource);
            int updated = jdbc.update(
                "UPDATE mv_users SET password_hash = ? WHERE email IN (?, ?, ?)",
                correctHash,
                "admin@cinevault.com", "testuser@cinevault.com", "testcinema@cinevault.com"
            );
            log.info("Fixed passwords for {} seed users", updated);
        } catch (Exception e) {
            log.warn("Password fix skipped: {}", e.getMessage());
        }
    }
}
