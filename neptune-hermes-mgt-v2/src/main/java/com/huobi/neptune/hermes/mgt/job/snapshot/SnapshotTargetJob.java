package com.huobi.neptune.hermes.mgt.job.snapshot;

import cn.hutool.core.net.url.UrlBuilder;
import cn.hutool.http.HttpUtil;
import cn.hutool.json.JSONObject;
import cn.hutool.json.JSONUtil;
import com.huobi.neptune.hermes.mgt.model.dto.TargetPoolWrap;
import com.huobi.neptune.hermes.mgt.model.po.SnapshotTargetMonitor;
import com.huobi.neptune.hermes.mgt.model.po.SnapshotTargetProfit;
import com.huobi.neptune.hermes.mgt.service.SnapshotTargetMonitorService;
import com.huobi.neptune.hermes.mgt.service.SnapshotTargetProfitService;
import com.huobi.neptune.hermes.mgt.util.BeanCopyUtils;
import com.xxl.job.core.handler.annotation.XxlJob;
import lombok.Builder;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.collections4.CollectionUtils;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import javax.annotation.Resource;
import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

/**
 * @author LinLin
 * @since 2022/1/9
 */
@Slf4j
@Component
public class SnapshotTargetJob {
    @Value("${target-pool.url:http://defi-chain-monitor.test-1.huobiapps.com/monitor/data}")
    private String url;
    private static final SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
    private static List<TargetPoolInfo> list = new ArrayList<>();

    @Resource
    private SnapshotTargetMonitorService snapshotTargetMonitorService;
    @Resource
    private SnapshotTargetProfitService snapshotTargetProfitService;

    static {
        list.add(TargetPoolInfo.builder().chainType("BSC").poolName("WETH-USDT").lpName("WETH-USDT")
                .projectName("Biswap").projectId("476").contractAddress("0x63b30de1A998e9E64FD58A21F68D323B9BcD8F85").build());
        list.add(TargetPoolInfo.builder().chainType("BSC").poolName("BTCB-USDT").lpName("BTCB-USDT")
                .projectName("Biswap").projectId("476").contractAddress("0xa987f0b7098585c735cD943ee07544a84e923d1D").build());
        list.add(TargetPoolInfo.builder().chainType("BSC").poolName("BNB-USDT").lpName("BNB-USDT")
                .projectName("Biswap").projectId("476").contractAddress("0x8840C6252e2e86e545deFb6da98B2a0E26d8C1BA").build());
        list.add(TargetPoolInfo.builder().chainType("BSC").poolName("BNB-BUSD").lpName("BNB-BUSD")
                .projectName("Biswap").projectId("476").contractAddress("0xaCAac9311b0096E04Dfe96b6D87dec867d3883Dc").build());


        list.add(TargetPoolInfo.builder().chainType("BSC").poolName("CAKE-BUSD").lpName("CAKE-BUSD")
                .projectName("panckswap").projectId("63").contractAddress("0x804678fa97d91b974ec2af3c843270886528a9e6").build());

        list.add(TargetPoolInfo.builder().chainType("BSC").poolName("WETH").lpName("WETH")
                .projectName("Solotop").projectId("76").contractAddress("0x2170ed0880ac9a755fd29b2688956bd959f933f8").build());
        list.add(TargetPoolInfo.builder().chainType("BSC").poolName("BTCB").lpName("BTCB")
                .projectName("Solotop").projectId("76").contractAddress("0x7130d2a12b9bcbfae4f2634d864a1ee1ce3ead9c").build());
        list.add(TargetPoolInfo.builder().chainType("BSC").poolName("USDT").lpName("USDT")
                .projectName("Solotop").projectId("76").contractAddress("0x55d398326f99059ff775485246999027b3197955").build());
        list.add(TargetPoolInfo.builder().chainType("BSC").poolName("BUSD").lpName("BUSD")
                .projectName("Solotop").projectId("76").contractAddress("0xe9e7cea3dedca5984780bafc599bd69add087d56").build());
        list.add(TargetPoolInfo.builder().chainType("BSC").poolName("WBNB").lpName("WBNB")
                .projectName("Solotop").projectId("76").contractAddress("0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c").build());

    }

    //1小时的时间
    private static final long timeLengthHour = 60 * 60 * 1000;
    private static final long timeLengthDay =24 *  60 * 60 * 1000;
    private static final long timeLengthMinute = 60 * 1000;

    @XxlJob("getSnapshotTargetJob")
    public void getSnapshotTargetJob() {
        doSnapshotTargetApy();
        doSnapshotTargetTvl();
    }

    public void doSnapshotTargetApy() {
        //获取当前时间小时的long值
        long now = System.currentTimeMillis() / timeLengthHour * timeLengthHour;
        //获取前一个小时的时间long值
        long last = now - timeLengthHour - 100 * timeLengthHour;
        List<SnapshotTargetProfit> listProfit = snapshotTargetProfitService.lambdaQuery().eq(SnapshotTargetProfit::getSnapshotTime, now).list();
        //如果当前时间已经被记录，那么不再记录
        if (CollectionUtils.isNotEmpty(listProfit)){
            return;
        }
        //短时任务记录
        for (TargetPoolInfo targetPoolInfo : list) {
            String build = UrlBuilder.ofHttpWithoutEncode(url)
                    .addQuery("contract", targetPoolInfo.getContractAddress())
                    .addQuery("type", "apy")
                    .addQuery("count", "hour")
                    .addQuery("projectId", targetPoolInfo.getProjectId())
                    .addQuery("startTime", simpleDateFormat.format(new Date(last)))
                    .addQuery("endTime", simpleDateFormat.format(new Date(now)))
                    .build();
            String body = HttpUtil.createPost(build)
                    .execute().body();
            if (body.contains("error")) {
                log.error("获取标地内容错误");
                return;
            }
            JSONObject jsonObject = JSONUtil.parseObj(body);
            List<TargetPoolWrap.TargetResp> data = jsonObject.get("data", TargetPoolWrap.class).getData();
            if (CollectionUtils.isEmpty(data)){
                log.error("获取标地内容错误");
                return;
            }
            SnapshotTargetProfit snapshotTargetProfit = BeanCopyUtils.copyProperties(targetPoolInfo, SnapshotTargetProfit::new);
            snapshotTargetProfit.setSnapshotTime(data.get(data.size() -1).getTime());
            //短时间快照
            snapshotTargetProfit.setDateType(1);
            snapshotTargetProfit.setValue(new BigDecimal(data.get(data.size() -1).getValue()));
            snapshotTargetProfitService.save(snapshotTargetProfit);
        }
        //如果进行到长时间打点的时刻时，进行长时间打点
        long nowDay = System.currentTimeMillis() / timeLengthDay * timeLengthDay;
        if (now == nowDay){
            last = now - 2 * timeLengthDay;
            for (TargetPoolInfo targetPoolInfo : list) {
                String build = UrlBuilder.ofHttpWithoutEncode(url)
                        .addQuery("contract", targetPoolInfo.getContractAddress())
                        .addQuery("type", "apy")
                        .addQuery("count", "day")
                        .addQuery("projectId", targetPoolInfo.getProjectId())
                        .addQuery("startTime", simpleDateFormat.format(new Date(last)))
                        .addQuery("endTime", simpleDateFormat.format(new Date(now)))
                        .build();
                String body = HttpUtil.createPost(build)
                        .execute().body();
                if (body.contains("error")) {
                    log.error("获取标地内容错误");
                }
                JSONObject jsonObject = JSONUtil.parseObj(body);
                TargetPoolWrap data = jsonObject.get("data", TargetPoolWrap.class);
                SnapshotTargetProfit snapshotTargetProfit = BeanCopyUtils.copyProperties(targetPoolInfo, SnapshotTargetProfit::new);
                List<TargetPoolWrap.TargetResp> data1 = data.getData();
                snapshotTargetProfit.setSnapshotTime(data1.get(data1.size() -1).getTime());
                //短时间快照
                snapshotTargetProfit.setDateType(2);
                snapshotTargetProfit.setValue(new BigDecimal(data1.get(data1.size() -1).getValue()));
                snapshotTargetProfitService.save(snapshotTargetProfit);
            }
        }

    }

    public void doSnapshotTargetTvl() {
        //获取当前时间小时的long值
        long now = System.currentTimeMillis() / timeLengthHour * timeLengthHour ;
        //获取前一个小时的数据
        long last = now - timeLengthHour - 2 * timeLengthHour;
        List<SnapshotTargetMonitor> listMonitor = snapshotTargetMonitorService.lambdaQuery().eq(SnapshotTargetMonitor::getSnapshotTime, now).list();
        //如果当前时间已经被记录，那么不再记录
        if (CollectionUtils.isNotEmpty(listMonitor)){
            return;
        }
        for (TargetPoolInfo targetPoolInfo : list) {
            String build = UrlBuilder.ofHttpWithoutEncode(url)
                    .addQuery("contract", targetPoolInfo.getContractAddress())
                    .addQuery("type", "tvl")
                    .addQuery("count", "hour")
                    .addQuery("projectId", targetPoolInfo.getProjectId())
                    .addQuery("startTime", simpleDateFormat.format(new Date(last)))
                    .addQuery("endTime", simpleDateFormat.format(new Date(now)))
                    .build();
            String body = HttpUtil.createPost(build)
                    .execute().body();
            if (body.contains("error")) {
                log.error("获取标地内容错误");
            }
            JSONObject jsonObject = JSONUtil.parseObj(body);
            List<TargetPoolWrap.TargetResp> data = jsonObject.get("data", TargetPoolWrap.class).getData();
            SnapshotTargetMonitor snapshotTargetMonitor = BeanCopyUtils.copyProperties(targetPoolInfo, SnapshotTargetMonitor::new);
            snapshotTargetMonitor.setDateType(1);
            TargetPoolWrap.TargetResp targetRespNow = data.get(data.size() - 1);
            TargetPoolWrap.TargetResp targetRespLast = data.get(data.size() - 2);
            BigDecimal value = new BigDecimal(targetRespNow.getValue()).subtract(new BigDecimal(targetRespLast.getValue()));
            snapshotTargetMonitor.setLpValue(value);
            snapshotTargetMonitor.setSnapshotTime(targetRespNow.getTime());
           snapshotTargetMonitorService.save(snapshotTargetMonitor);
        }
        long nowDay = System.currentTimeMillis() / timeLengthDay * timeLengthDay;
        if (now == nowDay) {
            last = now - 2 * timeLengthDay;
            for (TargetPoolInfo targetPoolInfo : list) {
                String build = UrlBuilder.ofHttpWithoutEncode(url)
                        .addQuery("contract", targetPoolInfo.getContractAddress())
                        .addQuery("type", "tvl")
                        .addQuery("count", "day")
                        .addQuery("projectId", targetPoolInfo.getProjectId())
                        .addQuery("startTime", simpleDateFormat.format(new Date(last)))
                        .addQuery("endTime", simpleDateFormat.format(new Date(now)))
                        .build();
                String body = HttpUtil.createPost(build)
                        .execute().body();
                if (body.contains("error")) {
                    log.error("获取标地内容错误");
                }
                JSONObject jsonObject = JSONUtil.parseObj(body);
                List<TargetPoolWrap.TargetResp> data = jsonObject.get("data", TargetPoolWrap.class).getData();
                SnapshotTargetMonitor snapshotTargetMonitor = BeanCopyUtils.copyProperties(targetPoolInfo, SnapshotTargetMonitor::new);
                snapshotTargetMonitor.setDateType(1);
                TargetPoolWrap.TargetResp targetRespNow = data.get(data.size() - 1);
                TargetPoolWrap.TargetResp targetRespLast = data.get(data.size() - 2);
                BigDecimal value = new BigDecimal(targetRespNow.getValue()).subtract(new BigDecimal(targetRespLast.getValue()));
                snapshotTargetMonitor.setLpValue(value);
                snapshotTargetMonitor.setSnapshotTime(targetRespNow.getTime());
                snapshotTargetMonitorService.save(snapshotTargetMonitor);
            }
        }
    }


    @Data
    @Builder
    static class TargetPoolInfo {
        private String chainType;
        private String projectName;
        private String poolName;
        private String lpName;
        private String projectId;
        private String contractAddress;
    }
}
