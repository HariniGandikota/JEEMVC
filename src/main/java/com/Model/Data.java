package com.Model;
import java.io.Serializable;

public class Data implements Serializable {
    private Integer userId;
    private String password;
    private String fullName;
    private String email;
    private Long phoneno;
    private String gender;

    public Data() {}
    public Integer getUserId() { return userId; }
    public void setUserId(Integer userId) { this.userId = userId; }
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public Long getPhoneno() { return phoneno; }
    public void setPhoneno(Long phoneno) { this.phoneno = phoneno; }
    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }
}
