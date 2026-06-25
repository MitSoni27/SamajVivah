package com.samajvivah.dao;

import com.samajvivah.entity.SuccessStory;
import com.samajvivah.util.HibernateUtil;
import jakarta.persistence.EntityManager;
import java.util.List;

public class SuccessStoryDAO {
    
    public void save(SuccessStory story) {
        EntityManager em = HibernateUtil.getEntityManager();
        em.getTransaction().begin();
        em.persist(story);
        em.getTransaction().commit();
        em.close();
    }
    
    // ✅ Approved stories fetch karne ke liye (HomeServlet ke liye)
    public List<SuccessStory> getApprovedStories() {
        EntityManager em = HibernateUtil.getEntityManager();
        try {
            return em.createQuery("SELECT s FROM SuccessStory s WHERE s.approved = true ORDER BY s.createdAt DESC", SuccessStory.class)
                     .getResultList();
        } finally {
            em.close();
        }
    }
    public List<SuccessStory> getPendingStories() {
        EntityManager em = HibernateUtil.getEntityManager();
        try {
            return em.createQuery("SELECT s FROM SuccessStory s WHERE s.approved = false", SuccessStory.class)
                     .getResultList();
        } finally {
            em.close();
        }
    }

    public SuccessStory findById(Long id) {
        EntityManager em = HibernateUtil.getEntityManager();
        try {
            return em.find(SuccessStory.class, id);
        } finally {
            em.close();
        }
    }

    public void update(SuccessStory story) {
        EntityManager em = HibernateUtil.getEntityManager();
        em.getTransaction().begin();
        em.merge(story);
        em.getTransaction().commit();
        em.close();
    }
}