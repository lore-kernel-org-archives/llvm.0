Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773568;
	b=5BJXGUbudusOU9DLi4jl2iuxbv0q4aE6OlkMnBuR5z8QtJHUvSE64Zx1vwCf+MwiaQdB
	 QT9siEIbSgAgNe/XUyRIU0L10akVsLjZa6B7VDStuWuNV9NebdXWIrd5/LO2dCMhdxo0J
	 qSzKCJkGNKb/3cJLB8luoQn7iG3qJBjLYegqWcts4x31VRoaKaHJQp7+PUUtDY90PgY/s
	 hyJziuS8NkM7lyK8Apaxwdjt4TvK94q4dq5AWCimV9xZ5c6Oew0OkkZB8u3wr4fBiyd6K
	 8uGKwwAhUlllIG2ltoRwqAuCDUmgRe+NhNcBicNLS47GMIzdR+19BhqyIjUFup7MXMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=8HKtzK/3/42H9viku4AehPgDKSqIpShAw9Th74dcE1I=;
	b=OSdSh1MprotnQCUFXXaGB0ugtillJTXscg9P2rAn3GbvEQSo/GPIvDnpQnd/vNBXfRj+
	 n0dZkFrInSgr4q6zaaEUSvUjPIqvsNFF5MlgHc9lOB32ax81o2WHO1eJ5I0uq4HB+sS1S
	 8NCdQw7RsuteA0JP4PNAWpbgNeKznWhtHWxDQZjVkheGhPjle8N1FxhUGgUjnPylLi3vd
	 0zm3s84141GnOtHNFl9THRJi2R4x0lZqBfWO6FBHAmlpzRqbAprbE4hKte26rfYiA6Cu2
	 s7MpHdx88pPoz7bPKALh9pkTm+aSiNiGUozALRkVzFB2GBhracGNjjtR09cGN7vQrSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ycl+a47Y;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686D4606A32D
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 23:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 686D4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ycl+a47Y
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87a66so630659c88.1
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 15:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773567; x=1797378367; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8HKtzK/3/42H9viku4AehPgDKSqIpShAw9Th74dcE1I=;
        b=Ycl+a47YNzJ5VFKGoHh8ULk6rjqRjmP8cOL3VOxUGbtxJF2Us/UYgodDyr9QvuquRW
         B8JknZeR5wVlyq3DduoA5UJghJpRp4ShghQ+4ju8pC+vJshffK7Wpi3DbjxlzuGnjHWF
         ybsb0GCtBKRpvAYDxMlP5C7FshiuvSXO83e3BCWEMgUdgmLsswx8fE+G5fFGwy0+CLtv
         YIAH2zWV+8svu7K3I2ChMbQM+Aj0OCqX7JMLoLD7pcatuKtVQP7gjsJIpvXRULWKojE4
         52Xb9yHhqZYC9SnQdpGAJ3vKhGq2AjzxS5T5fjXg+4z/K5rpinNEmpsBHlaA/ZMr4pGV
         5BQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773567; x=1797378367;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HKtzK/3/42H9viku4AehPgDKSqIpShAw9Th74dcE1I=;
        b=pJr3re9ayYLtxfb3izM7n1GKRS2U0fvhnm0niRtkjjcw+CjDRUtbhsTaGJ2CC5tZ9l
         b0EJVZPi2vrGQ3iijd0STru2i9XGrK5h3EblbJWyfZaTdocs9Q+n07CmZkTeXoNor8lo
         cnUnMxEBGYlTJAFa08yC2z+d3Bj6Ecdkq8ZnoLH/5hGIW1v5DxF6YqrC9n9w/qp+TSIu
         6a0ZL4w0AygWqAyYbcgNgIRWfe6XKm119Zrp1tELK5IXcUixY9g4Ki49OA9aKCQIblZ6
         PCmOeNbF3tyb+xGT7aQRjPPkz0xtvMtTV4hoxwLT4KmlaRcMchvIIz0TxBmVETQWaqlD
         Y/uw==
X-Forwarded-Encrypted: i=1; AL+hErFQ38t5pNLDWkx0HEvVH7QqkiM4KM5YFn3Heoc9f96Q9mau8D/+TP7QdTogj9Z56DolBJd3@lists.linux.dev
X-Gm-Message-State: APuU4Z8MV6XaIQw/sENHfFjCo93GbhwE/AQyQbuNz/BGF44cuKVagXwW
	eOrHGjKq+5HJr89l/5ZmK8anlgNJIEL1XFAFfs3nwoQLvETUnik+INpRK1oFGbfEoFwstaJppuu
	YpA==
X-Received: from dlgo1-n1.prod.google.com ([2002:a05:7022:b1c1:10b0:1b5:9ce:e6d5])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b056:20b0:1b5:709f:d510
 with SMTP id a92af1059eb24-1b5fe85be6bmr682108c88.22.1796773567336; Tue, 08
 Dec 2026 15:46:07 -0800 (PST)
Date: Tue,  8 Dec 2026 23:46:04 +0000
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234604.1914264-1-elkin@google.com>
Subject: [PATCH] soc: qcom: llcc-qcom: reset global drv_data on IRQ lookup failure
From: Elkin Cruz <elkin@google.com>
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, linux-kernel@vger.kernel.org, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In qcom_llcc_probe(), if platform_get_irq_optional() fails with an error
other than -ENXIO (for example -EPROBE_DEFER), probe returns directly
instead of jumping to the err label. Because devres frees the allocated
llcc_drv_data on probe failure, the global drv_data pointer is left
dangling at freed memory: subsequent llcc_slice_getd() calls hit a
use-after-free, and deferred probe retries fail immediately with -EBUSY
at the if (!IS_ERR(drv_data)) guard.

Additionally, resetting drv_data unconditionally to ERR_PTR(-ENODEV) at
the err label turns a deferred probe into a permanent -ENODEV error for
concurrent consumers calling llcc_slice_getd() before probe retries.

Jump to err on platform_get_irq_optional() failure and restore drv_data
to ERR_PTR(-EPROBE_DEFER) when ret == -EPROBE_DEFER.

Fixes: c708b7141c6a ("soc: qcom: llcc-qcom: Handle errors from optional IRQ lookup")
Fixes: 72d1cd033154 ("qcom: soc: llcc-slice: Clear the global drv_data pointer on error")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/soc/qcom/llcc-qcom.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/soc/qcom/llcc-qcom.c b/drivers/soc/qcom/llcc-qcom.c
index d0d83a317adf..74ff016e9cd0 100644
--- a/drivers/soc/qcom/llcc-qcom.c
+++ b/drivers/soc/qcom/llcc-qcom.c
@@ -5877,9 +5877,11 @@ static int qcom_llcc_probe(struct platform_device *pdev)
 	}
 
 	drv_data->ecc_irq = platform_get_irq_optional(pdev, 0);
-	if (drv_data->ecc_irq < 0 && drv_data->ecc_irq != -ENXIO)
-		return dev_err_probe(&pdev->dev, drv_data->ecc_irq,
-				     "failed to get IRQ resource\n");
+	if (drv_data->ecc_irq < 0 && drv_data->ecc_irq != -ENXIO) {
+		ret = dev_err_probe(&pdev->dev, drv_data->ecc_irq,
+				    "failed to get IRQ resource\n");
+		goto err;
+	}
 
 	drv_data->edac_reg_offset = cfg->edac_reg_offset;
 	drv_data->ecc_irq_configured = cfg->irq_configured;
@@ -5909,7 +5911,7 @@ static int qcom_llcc_probe(struct platform_device *pdev)
 
 	return 0;
 err:
-	drv_data = ERR_PTR(-ENODEV);
+	drv_data = ERR_PTR(ret == -EPROBE_DEFER ? -EPROBE_DEFER : -ENODEV);
 	return ret;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

