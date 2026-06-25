package com.samajvivah.dao;

import com.samajvivah.entity.Interest;
import com.samajvivah.util.HibernateUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import java.util.List;

public class InterestDAO {
    public void save(Interest interest) {
        EntityManager em = HibernateUtil.getEntityManager();
        em.getTransaction().begin();
        em.persist(interest);
        em.getTransaction().commit();
        em.close();
    }

    public void update(Interest interest) {
        EntityManager em = HibernateUtil.getEntityManager();
        em.getTransaction().begin();
        em.merge(interest);
        em.getTransaction().commit();
        em.close();
    }

    public List<Interest> findByReceiver(Long receiverId) {
        EntityManager em = HibernateUtil.getEntityManager();
        try {
            return em.createQuery("SELECT i FROM Interest i WHERE i.receiver.id = :receiverId", Interest.class)
                     .setParameter("receiverId", receiverId)
                     .getResultList();
        } finally {
            em.close();
        }
    }

    public Interest findBySenderAndReceiver(Long senderId, Long receiverId) {
        EntityManager em = HibernateUtil.getEntityManager();
        try {
            return em.createQuery("SELECT i FROM Interest i WHERE i.sender.id = :senderId AND i.receiver.id = :receiverId", Interest.class)
                     .setParameter("senderId", senderId)
                     .setParameter("receiverId", receiverId)
                     .getSingleResult();
        } catch (NoResultException e) {
            return null;
        } finally {
            em.close();
        }
    }
}