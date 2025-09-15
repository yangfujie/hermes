本项目为机枪池项目mgt管理平台后端项目
启动项目需添加启动命令
apollo.cluster=test-15;apollo.meta=http://apollo-config.system-service.huobiapps.com;app.id=neptune-hermes-mgt-v2;APP_NAME=neptune-hermes-mgt-v2;ENV=FAT;ENV_NAME=test-15;LOG_LEVEL=info

### 开发规范

#### Controller
1. 用于请求参数校验及响应体封装
2. 请求/响应data使用Bean接收，不宜直接对外暴露数据层entity
3. 返回体使用CommonResult封装，或直接抛出BizException
4. 返回码BizCode定义，参考BizCode，同时记录api文档，供前端使用

#### Service
1. 执行业务逻辑

#### Dao
1. 数据库交互
2. 编写table创建sql及初始化语句，在build/sql中记录
3. 使用mybatis-generator生成entity+mapper 
   1. 在本地/开发库创建表
   2. mybatis-generator-config.xml添加该表配置项
   3. 执行mvn mybatis-generator:generate
   4. 将生成到指定目录entity+mapper覆盖到项目
4. 添加dal用于拼接sql，仅限单表简单查询，复杂sql需自行实现mapper+provider

#### 启动项目
1. 本地启动mysql 端口3306 执行build下create.sql+init.sql创建表+用户
2. 本地启动redis 端口6379 
3. 启动项目 端口8001
4. curl 'http://localhost:8001/test/list'

#### 账本重放
如出现账本服务bug导致的账本数据错误，可在修复服务后通过账本重放实现数据修复。
账本重放原理：账本依赖合约事件，重放时重新从subgraph读取事件，单链顺序执行。
重放步骤：
1. 确认无deposit/withdraw/大小re/soloInvest等任务执行中
2. 停止大小re/soloInvest等服务，或在task中加锁，防止重放账本时将资金错误投出
3. 执行api：http://neptune-hermes-mgt-v2.test-15.huobiapps.com/v1/open/ledger/clear?token=7a5308ee-2a47-4b13-a5e5-fb2e6a422151&replay=true
   replay=true 账本重放 replay=false 账本清除


#### mybatis-plus代码生成方式
```text
1.下载项目 https://github.com/miaozh/mybatis-plus-generator
2.修改包和数据库配置等信息
3.运行CodeGenerator类中的main方法生成代码
4.有需要可以自己修改resources下的模板信息
```

####
redis使用方式
```java
@Slf4j
@SpringBootTest
public class RedisTest {

    @Resource
    private RedisClient redisClient;

    @Test
    void get() {
        // 注意使用RedisKeyPrefixUtils.generateRedisKey()获取redis key，因为测试环境redis公用，区分项目和环境
        redisClient.set(RedisKeyPrefixUtils.generateRedisKey("hello"), "hello world");
        String result = redisClient.get(RedisKeyPrefixUtils.generateRedisKey("hello"));
        log.info("result:{}", result);
    }
}
```
elasticJob使用方式
```java
@Slf4j
@Component
@Elasticjob(jobName = "${huobi.elasticjob.testJob.name:test}", // 任务名称
        initialDelayString = "${huobi.elasticjob.testJob.initialDelayString:5000}", // 初始化后多长时间后首次执行
        fixedDelayString = "${huobi.elasticjob.testJob.fixedDelayString:10000}", // 每隔多长时间执行一次
        shardingTotalCount = "${huobi.elasticjob.testJob.shardingTotalCount:1}", // 任务分片数
        overwrite = true
)
public class TestJob implements BaseSimpleJob {

    @Override
    public void execute(ShardingContext shardingContext) {
        log.info("--------------------------测试定时任务--------------------------");
    }

}
```
