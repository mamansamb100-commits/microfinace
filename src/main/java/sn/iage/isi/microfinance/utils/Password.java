package sn.iage.isi.microfinance.utils;
import java.nio.charset.StandardCharsets;import java.security.*;
public final class Password { private Password(){} public static String hash(String s){try{byte[] b=MessageDigest.getInstance("SHA-256").digest(s.getBytes(StandardCharsets.UTF_8));StringBuilder x=new StringBuilder();for(byte v:b)x.append(String.format("%02x",v));return x.toString();}catch(NoSuchAlgorithmException e){throw new IllegalStateException(e);}} }
