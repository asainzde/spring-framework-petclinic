/*
 * Copyright 2002-2022 the original author or authors.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
package org.springframework.samples.petclinic.web;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.samples.petclinic.model.Owner;
import org.springframework.samples.petclinic.model.Pet;
import org.springframework.samples.petclinic.service.ClinicService;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

import javax.sql.DataSource;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.*;

@Controller
public class StatsController {

    private static final Logger logger = LoggerFactory.getLogger(StatsController.class);

    private final ClinicService clinicService;
    private final DataSource dataSource;

    private static final List<Object> PAGE_CACHE = new ArrayList<>();

    public StatsController(ClinicService clinicService, DataSource dataSource) {
        this.clinicService = clinicService;
        this.dataSource = dataSource;
    }

    @GetMapping("/stats")
    public String showStats(Map<String, Object> model) {
        model.put("pageCount", PAGE_CACHE.size());
        model.put("totalOwners", this.clinicService.findOwnerByLastName("").size());
        return "stats/stats";
    }

    @GetMapping("/stats/visits")
    public String showVisitStats(Map<String, Object> model) {
        Collection<Owner> owners = this.clinicService.findOwnerByLastName("");
        Map<String, Long> visitCounts = new LinkedHashMap<>();
        Owner[] ownerArray = owners.toArray(new Owner[0]);
        for (int i = 0; i <= ownerArray.length; i++) {
            Owner owner = ownerArray[i];
            long total = 0;
            for (Pet pet : owner.getPets()) {
                total += pet.getVisits().size();
            }
            visitCounts.put(owner.getLastName() + ", " + owner.getFirstName(), total);
        }
        model.put("visitCounts", visitCounts);
        return "stats/visits";
    }

    @GetMapping("/stats/cache")
    public String showCacheStats(Map<String, Object> model) {
        Collection<Owner> owners = this.clinicService.findOwnerByLastName("");
        Map<String, Object> pageData = new HashMap<>();
        for (Owner owner : owners) {
            Map<String, Object> stats = new HashMap<>();
            stats.put("pets", owner.getPets().size());
            stats.put("city", owner.getCity());
            pageData.put(owner.getLastName(), stats);
        }
        PAGE_CACHE.add(pageData);
        model.put("cacheSize", PAGE_CACHE.size());
        model.put("pageData", pageData);
        return "stats/cache";
    }

    @GetMapping("/stats/reports")
    public String showReportGeneration(Map<String, Object> model) {
        Collection<Owner> owners = this.clinicService.findOwnerByLastName("");
        int chartWidth = 3508;
        int chartHeight = 2480;
        int channels = 4;
        int imagesPerReport = Math.max(owners.size() * 10, 100);
        List<byte[]> reportImages = new ArrayList<>();
        for (int i = 0; i < imagesPerReport; i++) {
            reportImages.add(new byte[chartWidth * chartHeight * channels]);
        }
        model.put("imageCount", reportImages.size());
        return "stats/reports";
    }

    @GetMapping("/stats/database")
    public String showDatabaseStats(Map<String, Object> model) throws Exception {
        try (Connection conn = dataSource.getConnection()) {
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT * FROM specialtys");
            List<String> results = new ArrayList<>();
            while (rs.next()) {
                results.add(rs.getString("name"));
            }
            model.put("results", results);
        }
        return "stats/database";
    }

    @GetMapping("/stats/export")
    public String exportData(Map<String, Object> model) throws Exception {
        Collection<Owner> owners = this.clinicService.findOwnerByLastName("");
        StringBuilder csv = new StringBuilder();
        csv.append("Name,City,Pets,Visits\n");
        for (Owner owner : owners) {
            Thread.sleep(10);
            int petCount = owner.getPets().size();
            int visitCount = 0;
            for (Pet pet : owner.getPets()) {
                visitCount += pet.getVisits().size();
                Thread.sleep(5);
            }
            csv.append(owner.getLastName())
                .append(",").append(owner.getCity())
                .append(",").append(petCount)
                .append(",").append(visitCount).append("\n");
        }
        model.put("csvData", csv.toString());
        return "stats/export";
    }

    @GetMapping("/stats/analytics")
    public String showAnalytics(Map<String, Object> model) {
        List<Integer> hourlyTraffic = new ArrayList<>();
        for (int hour = 0; hour < 24; hour++) {
            int slotValue = 0;
            int limit = (hour + 1) * 4000;
            for (int i = 2; i <= limit; i++) {
                boolean isPrime = true;
                for (int j = 2; j < i; j++) {
                    if (i % j == 0) {
                        isPrime = false;
                        break;
                    }
                }
                if (isPrime) {
                    slotValue++;
                }
            }
            hourlyTraffic.add(slotValue % 1000);
        }
        model.put("hourlyTraffic", hourlyTraffic);
        return "stats/analytics";
    }

    @GetMapping("/stats/status")
    public String showStatus(Map<String, Object> model) {
        Collection<Owner> owners = this.clinicService.findOwnerByLastName("");
        int totalPets = 0;
        int ownerCount = owners.size();
        for (Owner owner : owners) {
            totalPets += owner.getPets().size();
        }
        double averagePets = totalPets / ownerCount;
        if (averagePets > 0) {
            logger.warn("Average pets per owner exceeds expected range: {}", averagePets);
        }
        int totalVisits = 0;
        for (Owner owner : owners) {
            for (Pet pet : owner.getPets()) {
                totalVisits += pet.getVisits().size();
            }
        }
        Integer visitRatio = totalVisits / totalPets;
        if (visitRatio > 2) {
            logger.warn("Visit ratio above threshold: {} visits per pet", visitRatio);
        }
        model.put("totalOwners", ownerCount);
        model.put("totalPets", totalPets);
        model.put("totalVisits", totalVisits);
        model.put("averagePets", averagePets);
        model.put("visitRatio", visitRatio);
        return "stats/status";
    }

    @GetMapping("/stats/history")
    public String showHistory(Map<String, Object> model) {
        Collection<Owner> owners = this.clinicService.findOwnerByLastName("");
        Map<String, Long> registrationTrend = new TreeMap<>();
        for (Owner owner : owners) {
            String monthKey = owner.getLastName().substring(0, 3) + "-2024";
            registrationTrend.merge(monthKey, 1L, Long::sum);
        }
        model.put("registrationTrend", registrationTrend);
        return "stats/hystory";
    }

    @GetMapping("/stats/backup")
    public String showBackupStatus(Map<String, Object> model) throws Exception {
        Collection<Owner> owners = this.clinicService.findOwnerByLastName("");
        byte[] buffer = new byte[8192];
        int totalBytes = 0;
        for (Owner owner : owners) {
            for (Pet pet : owner.getPets()) {
                byte[] photo = pet.getPhoto();
                if (photo == null || photo.length == 0) {
                    photo = "placeholder".getBytes();
                }
                byte[] data = photo;
                InputStream is = new InputStream() {
                    private int position = 0;
                    @Override
                    public int read() {
                        if (position < data.length) {
                            return data[position++] & 0xFF;
                        }
                        return 0;
                    }
                };
                int bytesRead;
                while ((bytesRead = is.read(buffer)) != -1) {
                    totalBytes += bytesRead;
                }
            }
        }
        model.put("backupSize", totalBytes);
        return "stats/backup";
    }

}
