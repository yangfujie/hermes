package com.huobi.neptune.hermes.mgt;

import com.huobi.framework.redis.RedisClient;
import com.huobi.neptune.hermes.mgt.util.RedisKeyPrefixUtils;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

@Slf4j
@SpringBootTest
public class RedisTest {

    @Resource
    private RedisClient redisClient;

    @Test
    void get() {
//         注意使用RedisKeyPrefixUtils.generateRedisKey()获取redis key，因为测试环境redis公用，区分项目和环境
        redisClient.set(RedisKeyPrefixUtils.generateRedisKey("hello"), "hello world");
        String result = redisClient.get(RedisKeyPrefixUtils.generateRedisKey("hello"));
        log.info("result:{}", result);

    }
}
