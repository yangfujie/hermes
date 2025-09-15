package com.huobi.neptune.hermes.mgt.domains.solotop_monitor;

import com.huobi.neptune.hermes.mgt.common.CommonResult;
import com.huobi.neptune.hermes.mgt.controller.OpenApiController;
import com.huobi.neptune.hermes.mgt.enums.ChainTypeEnum;
import com.huobi.neptune.hermes.mgt.model.bo.ContractCallResult;
import com.huobi.neptune.hermes.mgt.model.po.SolotopMonitorLog;
import com.huobi.neptune.hermes.mgt.model.vo.res.ReBalanceData;
import com.huobi.neptune.hermes.mgt.service.NotifyService;
import com.huobi.neptune.hermes.mgt.service.SolotopMonitorLogService;
import com.huobi.neptune.hermes.mgt.service.contracts.GlobalControllerContractService;
import com.huobi.neptune.hermes.mgt.service.contracts.SoloContracService;
import com.huobi.neptune.hermes.mgt.service.contracts.VaultContractService;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang3.tuple.Pair;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/**
 * com.huobi.neptune.hermes.mgt.domains.solotop_monitor
 *
 * @author yangfujie
 * @version 1.0, 2021/12/18
 */
@Service
@Slf4j
public class SolotopMonitorService {


    @Resource
    private SoloContracService soloContracService;

    @Resource
    private GlobalControllerContractService globalControllerContractService;

    @Resource
    private VaultContractService vaultContractService;

    @Resource
    private SolotopMonitorLogService solotopMonitorLogService;

    @Resource
    private OpenApiController openApiController;

    @Resource
    private NotifyService notifyService;



    private String soloHecoAddress = "0x1cF73836aE625005897a1aF831479237B6d1e4D2";

    private String soloBscAddress = "0x7033A512639119C759A51b250BfA461AE100894b";

    private String soloPolygonAddress = "0xE95876787B055f1b9E4cfd5d3e32BDe302BF789d";

    private BigInteger accuracy =  BigInteger.valueOf(1000000000000000000l);

    private BigInteger min = BigInteger.valueOf(1000000000l);

    private String strategies = null;


    /**
     * 异步方法
     */
    @Async
    public void monitorSolotopForHeco(Long taskMark) {
        this.monitorHecoSolotop(taskMark);
    }


    /**
     * 监控heco solo额度， 调用abi 进行solotop存入
     */
    public void monitorHecoSolotop(Long taskMark) {
        //heco 合约
        int hecoIndex = 0;
        String hecoVault;
        int hecoPid = -1;
        String symbol;
        BigInteger soloHecoLimit;
        do {
            try {
                hecoVault = globalControllerContractService.vaults(ChainTypeEnum.HECO.name(), hecoIndex);
                if(null == hecoVault ){
                    break;
                }
            }catch (Exception e){
                hecoVault = null;
                notifyService.getVaultFail(ChainTypeEnum.HECO.name(),e);
                break;
            }
            hecoIndex++;
            //1. 获取业务合约剩余本金 capital ;剩余本金大于 do2
            try{
            symbol = vaultContractService.getSymbol(ChainTypeEnum.HECO.name(), hecoVault);
            } catch(Exception e){
                notifyService.getSymbolFail(ChainTypeEnum.HECO.name(),e);
                break;
            }
            if ("HBTC".equals(symbol)) hecoPid = 0;
            else if ("ETH".equals(symbol)) hecoPid = 1;
            else if ("DOT".equals(symbol)) hecoPid = 2;
            else if ("USDT".equals(symbol)) hecoPid = 3;
            else if ("HUSD".equals(symbol)) hecoPid = 4;
            else if ("MDX".equals(symbol)) hecoPid = 5;
            else hecoPid = -1;
            //toto 可投资额度改成从账本取 vaultAmount
            BigInteger capableAmount = BigInteger.valueOf(0);
            List<ReBalanceData.VaultInfo> vaultInfoList = openApiController.reBalanceInfo().data.getVaultInfoList();
            for( ReBalanceData.VaultInfo vaultInfo:vaultInfoList){
                HashMap<String, String> hecoMap = vaultInfo.getActiveAmount().get("Heco");
                if(null!=hecoMap ) {
                    String  vaultAddress = hecoMap.get("vaultAddress");
                    if (hecoVault.equals(vaultAddress)) {
                        BigDecimal vaultAmount = new BigDecimal(hecoMap.get("vaultAmount"));
                        notifyService.getCapableAmountSuccess(ChainTypeEnum.HECO.name(),symbol,vaultAmount.stripTrailingZeros());
                        int decimal = Integer.valueOf(hecoMap.get("decimal"));
                        double pow = Math.pow(10, decimal);
                        accuracy =  BigInteger.valueOf(new Double(pow).longValue());
                        capableAmount = (vaultAmount.multiply(new BigDecimal(accuracy))).toBigInteger();
                        int midDecimal = decimal/2 ;
                        double midPow = Math.pow(10, midDecimal);
                        min = BigInteger.valueOf(new Double(midPow).longValue());
                        ArrayList<ReBalanceData.PoolStrategyVO> soloArray = vaultInfo.getStrategies().get("Heco").get("Solo.top");
                        if(soloArray.size() >0){
                            strategies = soloArray.get(0).getStrategyAddress();
                        }
                        break;
                    }
                }
            }

            //vault 监控日志记录
            SolotopMonitorLog vaultEntity = new SolotopMonitorLog();
            vaultEntity.setVaultType("HECO");
            vaultEntity.setType("vault");
            vaultEntity.setVaultAddress(hecoVault);
            vaultEntity.setPid(hecoPid);
            vaultEntity.setSymbol(symbol);
            vaultEntity.setAmount(new BigDecimal(capableAmount).divide(new BigDecimal(accuracy)));
            solotopMonitorLogService.save(vaultEntity);
            log.info("hecoVault monitorLog:{} ",vaultEntity);
            if (capableAmount.compareTo(min) > 0) {
                //2. 获取 solo 剩余额度 soloLimit；剩余额度大于0 do3
              try {
                  soloHecoLimit = soloContracService.soloHecoLimit(hecoPid, soloHecoAddress);
                  notifyService.sendsolotopMonitorSuccess(ChainTypeEnum.HECO.name(),symbol,new BigDecimal(soloHecoLimit).divide(new BigDecimal(accuracy)));
              }catch (Exception e){
                  notifyService.sendsolotopMonitorFail(ChainTypeEnum.HECO.name(),symbol,e);
                    break;
                }
                //solo 监控日志
                SolotopMonitorLog soloEntity = new SolotopMonitorLog();
                soloEntity.setVaultType("HECO");
                soloEntity.setType("solo");
                soloEntity.setVaultAddress(soloHecoAddress);
                soloEntity.setPid(hecoPid);
                soloEntity.setSymbol(symbol);
                soloEntity.setAmount(new BigDecimal(soloHecoLimit).divide(new BigDecimal(accuracy)));
                solotopMonitorLogService.save(soloEntity);
                log.info("soloHecoLimit monitorLog:{} ",soloEntity);
                if (soloHecoLimit.compareTo(min) > 0) {
                    if (null != strategies) {
                        //deposit 监控日志
                        SolotopMonitorLog depositEntity = new SolotopMonitorLog();
                        depositEntity.setVaultType("HECO");
                        depositEntity.setType("deposit");
                        depositEntity.setVaultAddress(hecoVault);
                        depositEntity.setPid(hecoPid);
                        depositEntity.setSymbol(symbol);

                        //3. soloTop存入： soloLimit >capital,存入capital；否则存入soloLimit，记录日志
                        if (soloHecoLimit.compareTo(capableAmount) > -1) {
                            Pair<String, Boolean> soloHecoDeposit = soloContracService.soloHecoDeposit(strategies, hecoVault, capableAmount, taskMark);
                            if(soloHecoDeposit.getValue()){
                                notifyService.soloDepositSuccess(ChainTypeEnum.HECO.name(),symbol,new BigDecimal(capableAmount).divide(new BigDecimal(accuracy)));
                                Boolean synchronization = false;
                                while(!synchronization) {
                                    CommonResult<Boolean> getHash = openApiController.getHash(soloHecoDeposit.getKey(),
                                            ChainTypeEnum.HECO.chainId, null);
                                    synchronization = getHash.data;
                                    if(!synchronization){
                                        try {
                                            Thread.sleep(20000);
                                        }catch (Exception e){
                                            log.warn("账本同步失败");
                                        }
                                    }else{
                                        break;
                                    }
                                }
                            }else{
                                notifyService.soloDepositFail(ChainTypeEnum.HECO.name(),symbol,new BigDecimal(capableAmount).divide(new BigDecimal(accuracy)));
                            }
                            depositEntity.setAmount(new BigDecimal(capableAmount).divide(new BigDecimal(accuracy)));
                            depositEntity.setDeposit("hash:" + soloHecoDeposit.getKey() + ",success=" + soloHecoDeposit.getValue());
                        } else {
                            Pair<String, Boolean> soloHecoDeposit = soloContracService.soloHecoDeposit(strategies, hecoVault, soloHecoLimit, taskMark);
                            if(soloHecoDeposit.getValue()){
                                notifyService.soloDepositSuccess(ChainTypeEnum.HECO.name(),symbol,new BigDecimal(soloHecoLimit).divide(new BigDecimal(accuracy)));
                                Boolean synchronization = false;
                                while(!synchronization) {
                                    CommonResult<Boolean> getHash = openApiController.getHash(soloHecoDeposit.getKey(),
                                            ChainTypeEnum.HECO.chainId, null);
                                    synchronization = getHash.data;
                                    if(!synchronization){
                                        try {
                                            Thread.sleep(20000);
                                        }catch (Exception e){
                                            log.warn("账本同步失败");
                                        }
                                    }else{
                                        break;
                                    }
                                }
                            }else {
                                notifyService.soloDepositFail(ChainTypeEnum.HECO.name(),symbol,new BigDecimal(soloHecoLimit).divide(new BigDecimal(accuracy)));
                            }
                            depositEntity.setAmount(new BigDecimal(soloHecoLimit).divide(new BigDecimal(accuracy)));
                            depositEntity.setDeposit("hash:" + soloHecoDeposit.getKey() + ",success=" + soloHecoDeposit.getValue());
                        }
                        solotopMonitorLogService.save(depositEntity);
                        log.info("hescSoloDeposit monitorLog:{} ", depositEntity);
                        strategies = null;
                    }

                }
                hecoPid = -1;

            }

        } while (null != hecoVault && !hecoVault.isEmpty());

    }

    /**
     * 监控besc solo额度， 调用abi 进行solotop存入
     */
    public void monitorBscSolotop() {
        //bsc 合约
        int bscIndex = 0;
        String bscVault;
        int bscPid = -1;
        String symbol;
        BigInteger soloBscLimit;
        do {
            try {
                bscVault = globalControllerContractService.vaults(ChainTypeEnum.BSC.name(), bscIndex);
                if(null == bscVault ){
                    break;
                }
            }catch (Exception e){
                bscVault = null;
                notifyService.getVaultFail(ChainTypeEnum.BSC.name(),e);
                break;
            }
            bscIndex++;
            //1. 获取业务合约剩余本金 capital ;剩余本金大于 do2
            try {
                symbol = vaultContractService.getSymbol(ChainTypeEnum.BSC.name(), bscVault);
            }catch(Exception e ){
                notifyService.getSymbolFail(ChainTypeEnum.BSC.name(),e);
                break;
            }
            if ("MDX".equals(symbol)) bscPid = 0;
            else if("HMDX".equals(symbol)) bscPid = 1;
            else if("WBNB".equals(symbol)) bscPid = 2;
            else if("BTCB".equals(symbol)) bscPid = 3;
            else if ("ETH".equals(symbol)) bscPid = 4;
            else if ("USDT".equals(symbol)) bscPid = 7;
            else if ("BUSD".equals(symbol)) bscPid = 6;
            else if ("Cake".equals(symbol)) bscPid = 8;
            else bscPid = -1;
            //toto 可投资额度改成从账本取 activeAmount
            BigInteger capableAmount = BigInteger.valueOf(0);
            List<ReBalanceData.VaultInfo> vaultInfoList = openApiController.reBalanceInfo().data.getVaultInfoList();
            for( ReBalanceData.VaultInfo vaultInfo:vaultInfoList){
                HashMap<String, String> bscMap = vaultInfo.getActiveAmount().get("BSC");
                if(null!=bscMap ) {
                    String  vaultAddress = bscMap.get("vaultAddress");
                    if (bscVault.equals(vaultAddress)) {
                        BigDecimal activeAmount = new BigDecimal(bscMap.get("activeAmount"));
                        notifyService.getCapableAmountSuccess(ChainTypeEnum.BSC.name(),symbol,activeAmount.stripTrailingZeros());
                        int decimal = Integer.valueOf(bscMap.get("decimal"));
                        double pow = Math.pow(10, decimal);
                        accuracy =  BigInteger.valueOf(new Double(pow).longValue());
                        int midDecimal = decimal/2 ;
                        double midPow = Math.pow(10, midDecimal);
                        min = BigInteger.valueOf(new Double(midPow).longValue());
                        capableAmount = (activeAmount.multiply(new BigDecimal(accuracy))).toBigInteger();
                        ArrayList<ReBalanceData.PoolStrategyVO> soloArray = vaultInfo.getStrategies().get("BSC").get("Solo.top");
                        if(soloArray.size() >0){
                            strategies = soloArray.get(0).getStrategyAddress();
                        }
                        break;
                    }
                }
            }
            //vault 监控日志记录
            SolotopMonitorLog vaultEntity = new SolotopMonitorLog();
            vaultEntity.setVaultType("BSC");
            vaultEntity.setType("vault");
            vaultEntity.setVaultAddress(bscVault);
            vaultEntity.setPid(bscPid);
            vaultEntity.setSymbol(symbol);
            vaultEntity.setAmount(new BigDecimal(capableAmount).divide(new BigDecimal(accuracy)));
            solotopMonitorLogService.save(vaultEntity);
            log.info("bscVault monitorLog:{} ",vaultEntity);
            if (capableAmount.compareTo(min) > 0) {
                //2. 获取 solo 剩余额度 soloLimit；剩余额度大于0 do3
                //BigInteger soloBscLimit = (new BigDecimal("0.02").multiply(new BigDecimal(accuracy))).toBigInteger();
                try {
                    soloBscLimit = soloContracService.soloBscLimit(bscPid, soloBscAddress);
                    notifyService.sendsolotopMonitorSuccess(ChainTypeEnum.BSC.name(),symbol,new BigDecimal(soloBscLimit).divide(new BigDecimal(accuracy)));
                }catch (Exception e){
                    notifyService.sendsolotopMonitorFail(ChainTypeEnum.BSC.name(),symbol,e);
                    break;
                }
                //solo 监控日志
                SolotopMonitorLog soloEntity = new SolotopMonitorLog();
                soloEntity.setVaultType("BSC");
                soloEntity.setType("solo");
                soloEntity.setVaultAddress(soloBscAddress);
                soloEntity.setPid(bscPid);
                soloEntity.setSymbol(symbol);
                soloEntity.setAmount(new BigDecimal(soloBscLimit).divide(new BigDecimal(accuracy)));
                solotopMonitorLogService.save(soloEntity);
                log.info("soloBscLimit monitorLog:{} ",soloEntity);
                if (soloBscLimit.compareTo(min) > 0) {
                    if (null != strategies) {
                        SolotopMonitorLog depositEntity = new SolotopMonitorLog();
                        depositEntity.setVaultType("BSC");
                        depositEntity.setType("deposit");
                        depositEntity.setVaultAddress(bscVault);
                        depositEntity.setPid(bscPid);
                        depositEntity.setSymbol(symbol);
                        //3. soloTop存入： soloLimit >=capital,存入capital；否则存入soloLimit，记录日志
                        if (soloBscLimit.compareTo(capableAmount) > -1) {
                            ContractCallResult soloBscDeposit = soloContracService.soloBscDeposit(strategies, bscVault, capableAmount);
                            if(soloBscDeposit.isSuccess()) {
                                notifyService.soloDepositSuccess(ChainTypeEnum.BSC.name(),symbol,new BigDecimal(capableAmount).divide(new BigDecimal(accuracy)));
                                Boolean synchronization = false;
                                while (!synchronization) {
                                    CommonResult<Boolean> getHash = openApiController.getHash(soloBscDeposit.getHash(),
                                            ChainTypeEnum.BSC.chainId, null);
                                    synchronization = getHash.data;
                                    if (!synchronization) {
                                        try {
                                            Thread.sleep(20000);
                                        } catch (Exception e) {
                                            log.warn("账本同步失败");
                                        }
                                    } else {
                                        break;
                                    }
                                }
                            }else{
                                notifyService.soloDepositFail(ChainTypeEnum.BSC.name(),symbol,new BigDecimal(capableAmount).divide(new BigDecimal(accuracy)));
                            }
                            depositEntity.setAmount(new BigDecimal(capableAmount).divide(new BigDecimal(accuracy)));
                            depositEntity.setDeposit("hash:"+soloBscDeposit.getHash()+",success="+soloBscDeposit.isSuccess());
                        } else {
                            ContractCallResult soloBscDeposit = soloContracService.soloBscDeposit(strategies, bscVault, soloBscLimit);
                            if(soloBscDeposit.isSuccess()) {
                                notifyService.soloDepositSuccess(ChainTypeEnum.BSC.name(),symbol,new BigDecimal(soloBscLimit).divide(new BigDecimal(accuracy)));
                                Boolean synchronization = false;
                                while (!synchronization) {
                                    CommonResult<Boolean> getHash = openApiController.getHash(soloBscDeposit.getHash(),
                                            ChainTypeEnum.BSC.chainId, null);
                                    synchronization = getHash.data;
                                    if (!synchronization) {
                                        try {
                                            Thread.sleep(20000);
                                        } catch (Exception e) {
                                            log.warn("账本同步失败");
                                        }
                                    } else {
                                        break;
                                    }
                                }
                            }else{
                                notifyService.soloDepositFail(ChainTypeEnum.BSC.name(),symbol,new BigDecimal(soloBscLimit).divide(new BigDecimal(accuracy)));
                            }
                            depositEntity.setAmount(new BigDecimal(soloBscLimit).divide(new BigDecimal(accuracy)));
                            depositEntity.setDeposit("hash:"+soloBscDeposit.getHash()+",success="+soloBscDeposit.isSuccess());
                        }
                        solotopMonitorLogService.save(depositEntity);
                        log.info("bscSoloDeposit monitorLog:{} ", depositEntity);
                        strategies = null;
                    }
                }
                bscPid = -1;
            }

        } while (null != bscVault && !bscVault.isEmpty());
    }


    /**
     * 监控polygon solo额度， 调用abi 进行solotop存入
     */
    public void monitorPolygonSolotop(){

        //polygon 合约
        int polygonIndex = 0;
        String polygonVault;
        int polygonPid = -1;
        String symbol;
        BigInteger soloPolygonLimit;
        do {
            try {
                polygonVault = globalControllerContractService.vaults(ChainTypeEnum.POLYGON.name(), polygonIndex);
                if(null == polygonVault ){
                    break;
                }
            }catch(Exception e){
                polygonVault = null;
                notifyService.getVaultFail(ChainTypeEnum.POLYGON.name(),e);
                break;
            }
            polygonIndex++;
            //1. 获取业务合约剩余本金 capital ;剩余本金大于 do2
            try {
                symbol = vaultContractService.getSymbol(ChainTypeEnum.POLYGON.name(), polygonVault);
            }catch(Exception e){
                notifyService.getSymbolFail(ChainTypeEnum.POLYGON.name(),e);
                break;
            }
            if( "WBTC".equals(symbol)) polygonPid = 0;
            else if ("WETH".equals(symbol)) polygonPid = 1;
            else if ("WMATIC".equals(symbol)) polygonPid =2;
            else if ("QUICK".equals(symbol)) polygonPid =3;
            else if ("USDT".equals(symbol)) polygonPid = 4;
            else if ("USDC".equals(symbol)) polygonPid = 5;
            else if ("DAI".equals(symbol))  polygonPid = 6;
            else polygonPid = -1;
            //toto 可投资额度改成从账本取 activeAmount
            BigInteger capableAmount = BigInteger.valueOf(0);
            List<ReBalanceData.VaultInfo> vaultInfoList = openApiController.reBalanceInfo().data.getVaultInfoList();
            for( ReBalanceData.VaultInfo vaultInfo:vaultInfoList) {
                HashMap<String, String> polygonMap = vaultInfo.getActiveAmount().get("Polygon");
                if (null != polygonMap ) {
                    String vaultAddress = polygonMap.get("vaultAddress");
                    if (polygonVault.equals(vaultAddress)) {
                        BigDecimal activeAmount = new BigDecimal(polygonMap.get("activeAmount"));
                        notifyService.getCapableAmountSuccess(ChainTypeEnum.POLYGON.name(),symbol,activeAmount.stripTrailingZeros());
                        int decimal = Integer.valueOf(polygonMap.get("decimal"));
                        double pow = Math.pow(10, decimal);
                        accuracy =  BigInteger.valueOf(new Double(pow).longValue());
                        int midDecimal = decimal/2 ;
                        double midPow = Math.pow(10, midDecimal);
                        min = BigInteger.valueOf(new Double(midPow).longValue());
                        capableAmount = (activeAmount.multiply(new BigDecimal(accuracy))).toBigInteger();
                        ArrayList<ReBalanceData.PoolStrategyVO> soloArray = vaultInfo.getStrategies().get("Polygon").get("Solo.top");
                        if(soloArray.size() >0){
                            strategies = soloArray.get(0).getStrategyAddress();
                        }
                        break;
                    }
                }
            }
            //vault 监控日志记录
            SolotopMonitorLog vaultEntity = new SolotopMonitorLog();
            vaultEntity.setVaultType("POLYGON");
            vaultEntity.setType("vault");
            vaultEntity.setVaultAddress(polygonVault);
            vaultEntity.setPid(polygonPid);
            vaultEntity.setSymbol(symbol);
            vaultEntity.setAmount(new BigDecimal(capableAmount).divide(new BigDecimal(accuracy)));
            solotopMonitorLogService.save(vaultEntity);
            log.info("polygonVault monitorLog:{} ",vaultEntity);
            if (capableAmount.compareTo(min) > 0) {
                //2. 获取 solo 剩余额度 soloLimit；剩余额度大于0 do3
                try {
                    soloPolygonLimit = soloContracService.soloPolygonLimit(polygonPid, soloPolygonAddress);
                    notifyService.sendsolotopMonitorSuccess(ChainTypeEnum.POLYGON.name(),symbol,new BigDecimal(soloPolygonLimit).divide(new BigDecimal(accuracy)));
                }catch (Exception e){
                    notifyService.sendsolotopMonitorFail(ChainTypeEnum.POLYGON.name(),symbol,e);
                    break;
                }
                //solo 监控日志
                SolotopMonitorLog soloEntity = new SolotopMonitorLog();
                soloEntity.setVaultType("POLYGON");
                soloEntity.setType("solo");
                soloEntity.setVaultAddress(soloPolygonAddress);
                soloEntity.setPid(polygonPid);
                soloEntity.setSymbol(symbol);
                soloEntity.setAmount(new BigDecimal(soloPolygonLimit).divide(new BigDecimal(accuracy)));
                solotopMonitorLogService.save(soloEntity);
                log.info("soloPolygonLimit monitorLog:{} ",soloEntity);
                if (soloPolygonLimit.compareTo(min) > 0) {
                    if (null != strategies) {
                        SolotopMonitorLog depositEntity = new SolotopMonitorLog();
                        depositEntity.setVaultType("POLYGON");
                        depositEntity.setType("deposit");
                        depositEntity.setVaultAddress(polygonVault);
                        depositEntity.setPid(polygonPid);
                        depositEntity.setSymbol(symbol);
                        //3. soloTop存入： soloLimit >capital,存入capital；否则存入soloLimit，记录日志
                        if (soloPolygonLimit.compareTo(capableAmount) > -1) {
                            ContractCallResult soloPolygonDeposit = soloContracService.soloPolygonDeposit(strategies, soloPolygonAddress, capableAmount);
                            if(soloPolygonDeposit.isSuccess()) {
                                notifyService.soloDepositSuccess(ChainTypeEnum.POLYGON.name(),symbol,new BigDecimal(capableAmount).divide(new BigDecimal(accuracy)));
                                Boolean synchronization = false;
                                while (!synchronization) {
                                    CommonResult<Boolean> getHash = openApiController.getHash(soloPolygonDeposit.getHash(),
                                            ChainTypeEnum.POLYGON.chainId, null);
                                    synchronization = getHash.data;
                                    if (!synchronization) {
                                        try {
                                            Thread.sleep(20000);
                                        } catch (Exception e) {
                                            log.warn("账本同步失败");
                                        }
                                    } else {
                                        break;
                                    }
                                }
                            }else {
                                notifyService.soloDepositFail(ChainTypeEnum.POLYGON.name(),symbol,new BigDecimal(capableAmount).divide(new BigDecimal(accuracy)));
                            }
                            depositEntity.setAmount(new BigDecimal(capableAmount).divide(new BigDecimal(accuracy)));
                            depositEntity.setDeposit("hash:"+soloPolygonDeposit.getHash()+",success="+soloPolygonDeposit.isSuccess());

                        } else {
                            ContractCallResult soloPolygonDeposit = soloContracService.soloPolygonDeposit(strategies, soloPolygonAddress, soloPolygonLimit);
                            if(soloPolygonDeposit.isSuccess()) {
                                notifyService.soloDepositSuccess(ChainTypeEnum.POLYGON.name(),symbol,new BigDecimal(soloPolygonLimit).divide(new BigDecimal(accuracy)));
                                Boolean synchronization = false;
                                while (!synchronization) {
                                    CommonResult<Boolean> getHash = openApiController.getHash(soloPolygonDeposit.getHash(),
                                            ChainTypeEnum.POLYGON.chainId, null);
                                    synchronization = getHash.data;
                                    if (!synchronization) {
                                        try {
                                            Thread.sleep(20000);
                                        } catch (Exception e) {
                                            log.warn("账本同步失败");
                                        }
                                    } else {
                                        break;
                                    }
                                }
                            }else{
                                notifyService.soloDepositFail(ChainTypeEnum.POLYGON.name(),symbol,new BigDecimal(soloPolygonLimit).divide(new BigDecimal(accuracy)));
                            }
                            depositEntity.setAmount(new BigDecimal(soloPolygonLimit).divide(new BigDecimal(accuracy)));
                            depositEntity.setDeposit("hash:"+soloPolygonDeposit.getHash()+",success="+soloPolygonDeposit.isSuccess());

                        }
                        solotopMonitorLogService.save(depositEntity);
                        log.info("polygonSoloDeposit monitorLog:{} ", depositEntity);
                    }
                }
                polygonPid = -1;
            }

        } while (null != polygonVault && !polygonVault.isEmpty());
    }

}
