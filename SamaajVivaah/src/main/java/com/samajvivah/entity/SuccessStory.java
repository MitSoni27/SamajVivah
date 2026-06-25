package com.samajvivah.entity;

import lombok.*;
import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "success_stories")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class SuccessStory {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "user_id")
    private User user;

    private String title;
    @Column(columnDefinition = "TEXT")  // long description
    private String description;
    private String image; // file path
    
    private boolean approved = false;   // 🔥 Yeh field add karo

    private LocalDateTime createdAt = LocalDateTime.now();
}