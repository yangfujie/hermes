package com.huobi.neptune.hermes.broker.controller;

import com.huobi.neptune.hermes.broker.common.CommonResult;
import com.huobi.neptune.hermes.broker.enums.PoolVersionEnum;
import com.huobi.neptune.hermes.broker.model.vo.req.PageReq;
import com.huobi.neptune.hermes.broker.model.vo.req.PoolListReqVO;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;
import java.util.HashMap;

@Slf4j
@SpringBootTest
class PersonControllerTest {

    @Resource
    private PoolController poolController;
    @Resource
    private PersonController personController;
    @Resource
    SettingV2Controller settingV2Controller;

    @Test
    void personalAssets() {
        PageReq req = new PageReq(1, 5);
        poolController.list("0x616b5575060F5F220d43a6CBB115eC7608aaE292", 128, new PoolListReqVO("single", 2L, 0, 0, 0, PoolVersionEnum.I.getLabel(), req));
//        personController.personalAssets("0x616b5575060F5F220d43a6CBB115eC7608aaE292", "single", 128);
    }

    @Test
    void contractSetting() {
        CommonResult<HashMap<String, Boolean>> white = settingV2Controller.white("0x81552027e4DE1Bd7a1B73631142E0DB73E6d523b", 56);
        System.out.println(white.data);
    }
}