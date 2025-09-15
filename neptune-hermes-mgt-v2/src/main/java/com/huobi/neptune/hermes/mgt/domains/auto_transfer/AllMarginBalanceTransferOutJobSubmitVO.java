package com.huobi.neptune.hermes.mgt.domains.auto_transfer;

import com.huobi.neptune.hermes.mgt.enums.AutoTransferChainEnum;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import javax.validation.Valid;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;
import java.io.Serializable;
import java.util.List;

/**
 * com.huobi.neptune.hermes.mgt.domains.auto_transfer
 *
 * @author zenghaifei
 * @version 1.0, 2021/12/3
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AllMarginBalanceTransferOutJobSubmitVO implements Serializable {
    @NotBlank(message = "bizNo must not be blank")
    private String bizNo;
    @Size(min = 1, message = "lpList size must be greater than 1")
    @NotNull(message = "lpList can't be null")
    @Valid
    private List<Item> lpList;

    @Data
    @NoArgsConstructor
    @AllArgsConstructor
    @Builder
    public static class Item {
        @NotNull(message = "chain must not null")
        private AutoTransferChainEnum chain;
        @NotBlank(message = "lpTokenAddress can't be blank")
        private String lpTokenAddress;
    }
}
