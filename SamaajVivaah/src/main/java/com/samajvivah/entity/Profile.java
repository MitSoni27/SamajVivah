package com.samajvivah.entity;

import lombok.*;
import jakarta.persistence.*;

import jakarta.persistence.Column;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.OneToOne;

import java.time.LocalDateTime;

@Entity
@Table(name = "profiles")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Profile {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @OneToOne
    @JoinColumn(name = "user_id", unique = true)
    private User user;

    @Column(columnDefinition = "TEXT")  // 🔥 CHANGE: LONG TEXT
    private String photo;

    private Integer age;
    private Integer height;
    private String education;
    private String occupation;
    private Long salary;
    private String city;
    private String nativePlace;
    private String community;

    @Column(columnDefinition = "TEXT")  // 🔥 CHANGE: LONG TEXT
    private String familyDetails;

    @Column(columnDefinition = "TEXT")  // 🔥 CHANGE: LONG TEXT
    private String horoscope;

    @Column(columnDefinition = "TEXT")  // 🔥 CHANGE: LONG TEXT
    private String partnerPreferences;

    private boolean phoneHidden = true;
    private boolean emailHidden = true;
    private boolean addressHidden = true;

    private boolean verifiedBadge = false;
    private boolean approved = false;

    private LocalDateTime createdAt = LocalDateTime.now();
    private LocalDateTime updatedAt = LocalDateTime.now();
}