package com.yuan.service.impl;

import com.google.common.cache.Cache;
import com.google.common.cache.CacheBuilder;
import com.yuan.service.LoginAttemptService;
import org.springframework.stereotype.Service;

import java.util.concurrent.TimeUnit;

@Service
public class LoginAttemptServiceImpl implements LoginAttemptService {

    private static final int MAX_ATTEMPTS = 5;

    private static final long LOCK_TIME_MINUTES = 5;

    private final Cache<String, Integer> attemptCache;

    public LoginAttemptServiceImpl() {
        this.attemptCache = CacheBuilder.newBuilder()
                .expireAfterWrite(LOCK_TIME_MINUTES, TimeUnit.MINUTES)
                .maximumSize(1000)
                .build();
    }

    @Override
    public void loginFailed(String username) {
        int attempts = attemptCache.getIfPresent(username) == null ? 0 : attemptCache.getIfPresent(username);
        attempts++;
        attemptCache.put(username, attempts);
    }

    @Override
    public void loginSucceeded(String username) {
        attemptCache.invalidate(username);
    }

    @Override
    public boolean isLocked(String username) {
        Integer attempts = attemptCache.getIfPresent(username);
        return attempts != null && attempts >= MAX_ATTEMPTS;
    }

    @Override
    public int getRemainingAttempts(String username) {
        Integer attempts = attemptCache.getIfPresent(username);
        if (attempts == null) {
            return MAX_ATTEMPTS;
        }
        return Math.max(0, MAX_ATTEMPTS - attempts);
    }

}
