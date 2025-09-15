package com.huobi.neptune.hermes.mgt;

import com.huobi.neptune.hermes.mgt.domains.auto_transfer.AllMarginBalanceTransferOutJobSubmitVO;
import com.huobi.neptune.hermes.mgt.domains.auto_transfer.IAutoTransferService;
import com.huobi.neptune.hermes.mgt.enums.AutoTransferChainEnum;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;
import java.util.Arrays;
import java.util.List;

/**
 * com.huobi.neptune.hermes.mgt
 *
 * @author zenghaifei
 * @version 1.0, 2021/12/6
 */
@SpringBootTest
@Slf4j
public class AutoTransferServiceTest {
    @Resource
    private IAutoTransferService autoTransferService;

    @Test
    public void submitImpermanentLossMarginPreparingTask() {
//        List<ImpermanentLossMarginPreparingJobSubmitVO.Item> lpList = Arrays.asList(
//                ImpermanentLossMarginPreparingJobSubmitVO.Item.builder()
//                        .chain(AutoTransferChainEnum.HECO)
//                        .lpTokenAddress("tokenAddr1")
//                        .lpAmount(BigDecimal.ONE)
//                        .token0OriginAmount(BigDecimal.ONE)
//                        .token1OriginAmount(BigDecimal.ONE)
//                        .build(),
//                ImpermanentLossMarginPreparingJobSubmitVO.Item.builder()
//                        .chain(AutoTransferChainEnum.HECO)
//                        .lpTokenAddress("tokenAddr2")
//                        .lpAmount(BigDecimal.TEN)
//                        .token0OriginAmount(BigDecimal.TEN)
//                        .token1OriginAmount(BigDecimal.TEN)
//                        .build()
//        );
//        ImpermanentLossMarginPreparingJobSubmitVO request =
//                ImpermanentLossMarginPreparingJobSubmitVO.builder()
//                        .bizNo("1")
//                        .lpList(lpList)
//                        .build();
//        this.autoTransferService.submitImpermanentLossMarginPreparingTask(request, "app1");
    }

    @Test
    public void submitTransferOutAllMarginBalanceTask() {
        List<AllMarginBalanceTransferOutJobSubmitVO.Item> lpList = Arrays.asList(
                AllMarginBalanceTransferOutJobSubmitVO.Item.builder()
                        .chain(AutoTransferChainEnum.HECO)
                        .lpTokenAddress("tokenAddr1")
                        .build(),
                AllMarginBalanceTransferOutJobSubmitVO.Item.builder()
                        .chain(AutoTransferChainEnum.HECO)
                        .lpTokenAddress("tokenAddr2")
                        .build()
        );
        AllMarginBalanceTransferOutJobSubmitVO request =
                AllMarginBalanceTransferOutJobSubmitVO.builder()
                        .bizNo("1")
                        .lpList(lpList)
                        .build();
        this.autoTransferService.submitTransferOutAllMarginBalanceTask("appId", request);
    }

    @Test
    public void test() {
        this.autoTransferService.forkSubTasksToTransferTasks();
    }
}
