package com.huobi.neptune.hermes.broker;

import com.alicp.jetcache.anno.config.EnableCreateCacheAnnotation;
import com.alicp.jetcache.anno.config.EnableMethodCache;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@EnableCreateCacheAnnotation
@EnableMethodCache(basePackages = "com.huobi.neptune.hermes.broker")
public class NeptuneHermesBrokerApplication {

    public static void main(String[] args) {
        try {
            SpringApplication.run(NeptuneHermesBrokerApplication.class, args);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
