package com.huobi.neptune.hermes.mgt.config.properties;


import lombok.Data;
import lombok.ToString;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Configuration;

import java.util.List;
import java.util.Map;
import java.util.function.Function;
import java.util.stream.Collectors;

/**
 * 自动划转参数
 *
 * @author zhaoxiangyu
 * @since 2021/12/5 6:56 下午
 */
@Data
@ToString
@Configuration
@ConfigurationProperties(prefix = "auto-transfer")
public class AutoTransferProperties {
    /**
     * api keys
     */
    private List<API> api;


    public API getByApiId(String appId) {
        Map<String, API> apiMap = api.stream().collect(Collectors.toMap(API::getAppId, Function.identity(), (a, b) -> a));
        return apiMap.get(appId);
    }

    @Data
    public static class API {
        private String appId;
        private String secretKey;
        private String bizType;
        private String remark;
    }
}
