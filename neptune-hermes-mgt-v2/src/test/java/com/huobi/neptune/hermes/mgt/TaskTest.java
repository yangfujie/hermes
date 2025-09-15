package com.huobi.neptune.hermes.mgt;

import com.huobi.neptune.hermes.mgt.service.TaskService;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/**
 * com.huobi.neptune.hermes.mgt
 *
 * @author zenghaifei
 * @version 1.0, 2021/12/6
 */
@SpringBootTest
@Slf4j
public class TaskTest {

    @Resource
    private TaskService taskService;

    @Test
    public void testTask() throws InterruptedException {
        ThreadPoolExecutor executor = new ThreadPoolExecutor(20, 50, 5000
                , TimeUnit.SECONDS, new ArrayBlockingQueue<>(50));

        for (int i = 0; i < 100; i++) {
            if(i%2 == 0){
                executor.execute(new Runnable() {
                    @Override
                    public void run() {
                        Boolean extremeRemoveLp = taskService.preemption("extremeRemoveLp");
                        if (!extremeRemoveLp) {
                            System.out.println(Thread.currentThread().getName() + "extremeRemoveLp 申请失败");
                            return;
                        }
                        Boolean extremeRemoveLp1 = taskService.beginTask(String.valueOf(System.currentTimeMillis()), "extremeRemoveLp");
                        if (!extremeRemoveLp1) {
                            log.info(Thread.currentThread().getName() + "extremeRemoveLp 申请成功，但未获取到锁");
                            return;
                        }
                        log.info(Thread.currentThread().getName() + "extremeRemoveLp 加锁成功");
                    }
                });
            }else{
                executor.execute(new Runnable() {
                    @Override
                    public void run() {
                        Boolean extremeRemoveLp = taskService.applyTask();
                        if (!extremeRemoveLp) {
                            System.out.println(Thread.currentThread().getName() + " apply 申请失败");
                            return;
                        }
                        Boolean extremeRemoveLp1 = taskService.beginTask(String.valueOf(System.currentTimeMillis()), "deposit");
                        if (!extremeRemoveLp1) {
                            log.info(Thread.currentThread().getName() + " apply 申请成功，但未获取到锁");
                            return;
                        }
                        log.info(Thread.currentThread().getName() + " 加锁成功");
                    }
                });
            }
        }
        Thread.sleep(1000 * 20);
    }

}