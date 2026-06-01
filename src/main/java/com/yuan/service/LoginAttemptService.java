package com.yuan.service;

public interface LoginAttemptService {

    void loginFailed(String username);

    void loginSucceeded(String username);

    boolean isLocked(String username);

    int getRemainingAttempts(String username);

}
