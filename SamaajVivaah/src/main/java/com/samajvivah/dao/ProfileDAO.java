package com.samajvivah.dao;

import com.samajvivah.entity.Profile;
import com.samajvivah.util.HibernateUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import java.util.List;

public class ProfileDAO {
    public void save(Profile profile) {
        EntityManager em = HibernateUtil.getEntityManager();
        em.getTransaction().begin();
        em.persist(profile);
        em.getTransaction().commit();
        em.close();
    }

    public Profile findByUserId(Long userId) {
        EntityManager em = HibernateUtil.getEntityManager();
        try {
            return em.createQuery("SELECT p FROM Profile p WHERE p.user.id = :userId", Profile.class)
                     .setParameter("userId", userId)
                     .getSingleResult();
        } catch (NoResultException e) {
            return null;
        } finally {
            em.close();
        }
    }
   
    public void update(Profile profile) {
        EntityManager em = HibernateUtil.getEntityManager();
        em.getTransaction().begin();
        em.merge(profile);
        em.getTransaction().commit();
        em.close();
    }

 // 🔥 NEW: Get pending profiles (approved = false)
    public List<Profile> getPendingProfiles() {
        EntityManager em = HibernateUtil.getEntityManager();
        try {
            return em.createQuery("SELECT p FROM Profile p WHERE p.approved = false", Profile.class)
                     .getResultList();
        } finally {
            em.close();
        }
    }

    // 🔥 NEW: Get approved profiles (approved = true)
    public List<Profile> getApprovedProfiles() {
        EntityManager em = HibernateUtil.getEntityManager();
        try {
            return em.createQuery("SELECT p FROM Profile p WHERE p.approved = true", Profile.class)
                     .getResultList();
        } finally {
            em.close();
        }
    }

    // 🔥 NEW: Get profile by ID
    public Profile findById(Long id) {
        EntityManager em = HibernateUtil.getEntityManager();
        try {
            return em.find(Profile.class, id);
        } finally {
            em.close();
        }
    }

    // 🔥 NEW: Get total users count (for admin dashboard)
    public int getTotalUsers() {
        EntityManager em = HibernateUtil.getEntityManager();
        try {
            Long count = em.createQuery("SELECT COUNT(u) FROM User u", Long.class).getSingleResult();
            return count.intValue();
        } finally {
            em.close();
        }
    }
    public int getApprovedCount() {
        EntityManager em = HibernateUtil.getEntityManager();
        try {
            Long count = em.createQuery("SELECT COUNT(p) FROM Profile p WHERE p.approved = true", Long.class).getSingleResult();
            return count.intValue();
        } finally {
            em.close();
        }
    }
}