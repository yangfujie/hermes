### CheckList:
1.执行Sql 新增Apollo配置
2.新增转账用户

##### 1. XXL-JOB

```
### xxl-job admin address list, such as "http://address" or "http://address01,http://address02"
xxl:
  job:
    admin:
      ### todo 上线换成生产的
      addresses: http://neptune-xxl-job.test-1.huobiapps.com/xxl-job-admin
  ### xxl-job executor appname
    executor:
      appname: ${APP_NAME}-${ENV_NAME}
      ### xxl-job executor registry-address: default use address to registry , otherwise use ip:port if address is null
      address:
      ### xxl-job executor server-info
      ip:
      port: 9999
      ### xxl-job executor log-path /data/applogs/xxl-job/jobhandler
      logpath: ./xxl-job-logs
      ### xxl-job executor log-retention-days
      logretentiondays: 30
    ### xxl-job, access token
    accessToken:
    
#自动划转配置 新增application-biz.yaml
auto-transfer:
  api:
    - appId: rebalance-test
      secretKey: k0uKyWwYZdaaEIaO
      bizType: Rebalance
      remark: Rebalance  
```


todo: 保证金账户配在transferAccount表


-- BSC 保证金OWNER 返回一个id

{
"chainId": 56,
"account": "0x74938228ae77e5fcc3504ad46fac4a965d210761",
"apiKey": null,
"type": "DEX",
"bizType": "MARGIN-OWNER",
"thirdType": 2,
"remark": "BSC保证金OWNER-1220",
"isMaster": 1,
"parentAccountId": null,
"ownerAccountId": null
}

-- Polgyon 保证金OWNER

{
"chainId": 137,
"account": "0x90aac1617b135b37c80fca4ae0020b039c6a2e0d",
"apiKey": null,
"type": "DEX",
"bizType": "MARGIN-OWNER",
"thirdType": 2,
"remark": "Polgyon 保证金OWNER-1220",
"isMaster": 1,
"parentAccountId": null,
"ownerAccountId": null
}

-- BSC保证金 account: surplus 对应的链 ownerId 保证金管理员id

{
"chainId": 56,
"account": "0x45F0CEC2E80386606063C6A248C053045e5ff7a5",
"apiKey": null,
"type": "DEX",
"bizType": "MARGIN",
"thirdType": 3,
"remark": "BSC保证金-1220",
"isMaster": 1,
"parentAccountId": null,
"ownerAccountId": 41
}

-- Polgyon 保证金

{
"chainId": 137,
"account": "0x14303e58eF286265327038BA5014E22b242084E4",
"apiKey": null,
"type": "DEX",
"bizType": "MARGIN",
"thirdType": 3,
"remark": "BSC保证金-1220",
"isMaster": 1,
"parentAccountId": null,
"ownerAccountId": 43
}

--BSC 对冲
{
"chainId": 20002,
"account": "28366691",
"apiKey": "XNv1iUiQGnc01DXvgTU6jGPY1wPoTXIGXhdOcLDFSTaoZiK1xwDsninz52dPw4y7",
"type": "CEX",
"bizType": "HEDGE",
"thirdType": 2,
"remark": "BSC对冲账户-->28366691",
"isMaster": 1,
"parentAccountId": null,
"ownerAccountId": null
}

--BSC 中转

{
"chainId": 20002,
"account": "28366691",
"apiKey": "XNv1iUiQGnc01DXvgTU6jGPY1wPoTXIGXhdOcLDFSTaoZiK1xwDsninz52dPw4y7",
"type": "CEX",
"bizType": "MIDDLE",
"thirdType": 1,
"remark": "BSC中转账户-->28366691",
"isMaster": 1,
"parentAccountId": null,
"ownerAccountId": null
}

--HECO 中转
{
"chainId": 20001,
"account": "33431641",
"apiKey": "c1959e74-91a5a4c4-rfhfg2mkl3-53917",
"type": "CEX",
"bizType": "MIDDLE",
"thirdType": 1,
"remark": "HECO中转账户-->33431641",
"isMaster": 1,
"parentAccountId": null,
"ownerAccountId": null
}

-- FTX 中转
{
"chainId": 20003,
"account": "1",
"apiKey": "sv9kVy73LIO_ipiFzIEPDrUYOW3PUW7vgzdI-oGy",
"type": "CEX",
"bizType": "MIDDLE",
"thirdType": 1,
"remark": "FTX-->1",
"isMaster": 1,
"parentAccountId": null,
"ownerAccountId": null
}

-- BSC End

{
"chainId": 56,
"account": "0x74938228ae77e5fcc3504ad46fac4a965d210761",
"apiKey": null,
"type": "DEX",
"bizType": "END",
"thirdType": 2,
"remark": "BSC跨链资金端点",
"isMaster": 1,
"parentAccountId": null,
"ownerAccountId": null,
"signType": 2
}

--HECO End v2
{
"chainId": 128,
"account": "0x9f0583a209fedbc404c4968e2157c2e7d4359803",
"apiKey": null,
"type": "DEX",
"bizType": "END",
"thirdType": 2,
"remark": "HECO跨链资金端点",
"isMaster": 1,
"parentAccountId": null,
"ownerAccountId": null,
"signType": 2
}

-- Polgyon End
{
"chainId": 137,
"account": "0x90aac1617b135b37c80fca4ae0020b039c6a2e0d",
"apiKey": null,
"type": "DEX",
"bizType": "END",
"thirdType": 2,
"remark": "Polygon跨链资金端点",
"isMaster": 1,
"parentAccountId": null,
"ownerAccountId": null,
"signType": 2
}

//http://neptune-hermes-mgt-v2.test-6.huobiapps.com/v1/transfer-account/add
//http://neptune-hermes-mgt-v2.test-17.huobiapps.com/v1/transfer-account/third-list
