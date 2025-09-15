package com.huobi.neptune.hermes.broker;

import com.huobi.neptune.hermes.broker.config.AwsProperties;
import com.huobi.neptune.hermes.broker.service.AwsStorageService;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.UUID;

@Slf4j
@SpringBootTest
public class AwsTest {

    /**
     * envName
     */
    @Value("${ENV_NAME}")
    private String envName;

    @Resource
    private AwsProperties awsProperties;

    @Resource
    private AwsStorageService awsStorageService;

    @Test
    void getDownloadAddress() {
        String key = "test-15/neptune-hermes-mgt/2021-08-16-23/6b0bc80150a14b6fbf8335e2b19a092f.png";
        String url = awsStorageService.genDownloadAddress(key);
        log.info("url:{}", url);
    }

    @Test
    void upload() throws IOException {
        log.info("------------------------------开始上传------------------------------");
        File file = new File("/Users/miuzhihong/Downloads/pool-1.png");
        log.info("------------------------------转为InputStream------------------------------");
        try (InputStream inputStream = new FileInputStream(file)) {
            String fileName = UUID.randomUUID().toString().replace("-", "") + ".png";
            log.info("------------------------------开始上传------------------------------");
            String key = awsStorageService.upload(getPath(), fileName, inputStream);
            log.info("------------------------------上传完成------------------------------");
            log.info("result:{}", key);
        }
    }

    /**
     * 根据附件名称拼接附件路径
     *
     * @return 附件路径
     * @author Zhihong Miao
     */
    public String getPath() {
        LocalDateTime dateTime = LocalDateTime.now(ZoneId.of("Asia/Shanghai"));
        DateTimeFormatter fmt24 = DateTimeFormatter.ofPattern("yyyy-MM-dd-HH");
        String dateStr24 = dateTime.format(fmt24);
        return envName + File.separator + awsProperties.getAppFolder() + File.separator + dateStr24;
    }
}
