package sn.iage.isi.microfinance.config;
import jakarta.persistence.*;
public final class JPA { private static final EntityManagerFactory EMF=Persistence.createEntityManagerFactory("microfinancePU"); private JPA(){} public static EntityManager em(){return EMF.createEntityManager();} public static void close(){EMF.close();} }
