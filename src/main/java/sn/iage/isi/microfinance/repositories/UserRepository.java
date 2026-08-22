package sn.iage.isi.microfinance.repositories;

import jakarta.persistence.EntityManager;
import sn.iage.isi.microfinance.config.JPA;
import sn.iage.isi.microfinance.models.Role;
import sn.iage.isi.microfinance.models.User;
import sn.iage.isi.microfinance.utils.Password;

public class UserRepository {
    public User login(String login, String password) {
        EntityManager em = JPA.em();
        try {
            createDefaultAdminIfNeeded(em);
            return em.createQuery("select u from User u where u.login=:login and u.password=:password and u.actif=true", User.class)
                    .setParameter("login", login)
                    .setParameter("password", password)
                    .getResultStream().findFirst().orElse(null);
        } finally { em.close(); }
    }
    private void createDefaultAdminIfNeeded(EntityManager em) {
        Long count = em.createQuery("select count(u) from User u", Long.class).getSingleResult();
        if (count == 0) {
            em.getTransaction().begin();
            em.persist(new User("Admin", "MicroBank", "admin", Password.hash("admin123"), Role.ADMIN));
            em.getTransaction().commit();
        }
    }
}
