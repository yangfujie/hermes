package com.huobi.neptune.hermes.mgt.job.snapshot;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.huobi.neptune.hermes.mgt.contract.AbstractContractService;
import com.huobi.neptune.hermes.mgt.contract.ContractServiceMapping;
import com.huobi.neptune.hermes.mgt.enums.ChainTypeEnum;
import com.huobi.neptune.hermes.mgt.model.po.Pool;
import com.huobi.neptune.hermes.mgt.model.po.SnapshotInOut;
import com.huobi.neptune.hermes.mgt.model.po.UserTransaction;
import com.huobi.neptune.hermes.mgt.service.PoolService;
import com.huobi.neptune.hermes.mgt.service.SnapshotInOutService;
import com.huobi.neptune.hermes.mgt.service.UserTransactionService;
import com.huobi.neptune.hermes.mgt.service.v1.PoolServiceImplV1;
import com.huobi.neptune.hermes.mgt.service.v1.UserTransactionServiceImplV1;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import javax.annotation.Resource;
import java.math.BigDecimal;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@Component
public class SnapshotInOutJob {

    @Resource
    private PoolService poolService;

    @Resource
    private PoolServiceImplV1 poolServiceImplV1;

    @Resource
    private ContractServiceMapping contractServiceMapping;

    @Resource
    private UserTransactionService userTransactionService;

    @Resource
    private UserTransactionServiceImplV1 userTransactionServiceImplV1;

    @Resource
    private SnapshotInOutService snapshotInOutService;

    /**
     * 短同步任务
     */
    public void shortSnapshotInOut(Long time) {
        try{
            //存入
            List<UserTransaction> userDepositList = userTransactionService.selectTotal("success","deposit",null,null);
            List<UserTransaction> userDepositListV1 = userTransactionServiceImplV1.selectTotal("success","deposit",null,null);

            //取出
            List<UserTransaction> userWithdrawList = userTransactionService.selectTotal("success","withdraw",null,null);
            List<UserTransaction> userWithdrawListV1 = userTransactionServiceImplV1.selectTotal("success","withdraw",null,null);

            doSnapshotInOut(userDepositList,userWithdrawList,1,2, time);
            doSnapshotInOut(userDepositListV1,userWithdrawListV1,1,1, time);
        }catch (Exception e){
            log.error("",e);
        }
    }


    /**
     * 长时间同步任务
     */
    public void longSnapshotInOut(Long time) {
        try {
            //存入
            List<UserTransaction> userDepositList = userTransactionService.selectTotal("success", "deposit", null, null);
            List<UserTransaction> userDepositListV1 = userTransactionServiceImplV1.selectTotal("success", "deposit", null, null);

            //取出
            List<UserTransaction> userWithdrawList = userTransactionService.selectTotal("success", "withdraw", null, null);
            List<UserTransaction> userWithdrawListV1 = userTransactionServiceImplV1.selectTotal("success", "withdraw", null, null);

            doSnapshotInOut(userDepositList, userWithdrawList, 2, 2, time);
            doSnapshotInOut(userDepositListV1, userWithdrawListV1, 2, 1, time);
        }catch (Exception e){
            log.error("",e);
        }
    }


    /**
     * 同步收益快照
     * @param userDepositList
     * @param userWithdrawList
     * @param date_type
     * @param version
     */
    private void doSnapshotInOut(List<UserTransaction> userDepositList,List<UserTransaction> userWithdrawList,
                                   int date_type,int version, long time){
        Map<Long,SnapshotInOut> dataMap = new HashMap<>();
        for(UserTransaction userTransaction: userDepositList){
            SnapshotInOut snapshotInOut = dataMap.get(userTransaction.getPoolId() + version * 1000000L);
            if (snapshotInOut == null) {
                snapshotInOut = new SnapshotInOut();
                snapshotInOut.setPoolId(userTransaction.getPoolId() + version * 1000000L);
            }
            snapshotInOut.setInAmount(snapshotInOut.getInAmount().add(userTransaction.getInputAmount()));
            dataMap.put(snapshotInOut.getPoolId(),snapshotInOut);
        }

        for (UserTransaction userTransaction : userWithdrawList) {
            SnapshotInOut snapshotInOut = dataMap.get(userTransaction.getPoolId() + version * 1000000L);
            if (snapshotInOut == null) {
                snapshotInOut = new SnapshotInOut();
                snapshotInOut.setPoolId(userTransaction.getPoolId() + version * 1000000L);
            }
            snapshotInOut.setOutAmount(userTransaction.getInputAmount());
            dataMap.put(snapshotInOut.getPoolId(), snapshotInOut);
            //保存
        }

        for (SnapshotInOut value : dataMap.values()) {
            Pool pool = null;
            LambdaQueryWrapper<Pool> wrapper = Wrappers.<Pool>lambdaQuery()
                    .select(Pool::getId, Pool::getName, Pool::getInputAddress, Pool::getInputToken)
                    .eq(Pool::getId, value.getPoolId() - version * 1000000L)
                    .last("limit 1");
            if (version == 1) {
                pool = poolServiceImplV1.getOne(wrapper);
                value.setChainType(ChainTypeEnum.HECO.typeName);
            } else {
                pool = poolService.getOne(wrapper.select(Pool::getChainType,Pool::getId, Pool::getName, Pool::getInputAddress, Pool::getInputToken));
                value.setChainType(pool.getChainType());
            }
            if (pool == null){
                continue;
            }
            value.setPoolName(pool.getName());
            //计算价值
            AbstractContractService contractService = contractServiceMapping.getService(value.getChainType());
            String symbol = contractService.getTokenSymbol(pool.getInputAddress());
            value.setSymbol(pool.getInputToken());
            BigDecimal rate = contractService.getUsdtExchangeRate(pool.getInputAddress());
            value.setSymbol(symbol);
            value.setAmount(value.getInAmount().subtract(value.getOutAmount()));
            value.setValue(value.getAmount().multiply(rate));
            value.setInValue(value.getInAmount().multiply(rate));
            value.setOutValue(value.getOutAmount().multiply(rate));
            value.setSnapshotTime(time);
            value.setDateType(date_type);
            value.setVersion(version);
            snapshotInOutService.save(value);
        }


    }
}
