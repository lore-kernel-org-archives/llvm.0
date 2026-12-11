Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955855;
	b=b9i82EZkVqWzt7Zz3O2fLHUe/JE1ceWqClxzl4ci3Z7l7qLpkiU5d+3lW2OEvjHcyZ8o
	 YXGwlRPHkZE/DKI5YEUQtpD+Fa/HDk7Xg8JVYMiBRDzJFfmVb9Gu1QZF15qQ1IIYK6k82
	 ZykVR3WwYok9cMWjx5dsD3KWwH9wz+jbdLKHbqc6hQSDKTs3Bdt98uVv1OPgbH5T/7l7h
	 K+TxVB/CTpmJGbKf7hUJz01S2BdzmUMblm0Y2eqJrJZQ8z+37lPKw2PRtW5UBXkCqUn1f
	 qJJ6nsES6X4EqvkmEhEQqfnmONzCEAv54jr7zm/pKM1CGo9DvM0pkKyqpnbmqOrU35w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ALfu+9nsM/PJIadcSu6OrNl4CytNU/ZEUqDOvjCjGzc=;
	b=Cy6aXIMGXt7VtHHvP8Sxx2gFBSpJ8eiyB21BAUjaB0Or/K2KXERKv4wHES+tZNAL8HF8
	 FOV2D8SqhK42HCuaAXYzR5VLJ60uehzLZoyNd/bh/lUz6FLzouzAI/la4QoA1BCXN4Orp
	 UH7qkP4ocUBi++dIdAleUpmwQ1g22tzm1ruDWgee1nfCtUZke3E3dbkjcdZiZKePY3Aau
	 DeHl4j4hHRV3MXZcsR6a84py2eKBfgF3S4pzXdhTAsuqlmnc4aZcOUU0FtxoyZFQFU/fm
	 RuEn0go6nknrjw36w9vv0FTegh+RgN1wXsVqHLWbOeZXb0xPYucHsWVyX+T08x0lh8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roThPC3E;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61B5606A33A
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 02:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E61B5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roThPC3E
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1059758c88.1
        for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 18:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796955854; x=1797560654; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ALfu+9nsM/PJIadcSu6OrNl4CytNU/ZEUqDOvjCjGzc=;
        b=roThPC3EM+sxXP747Zx4IQxzVwuagPhjVfLgW/acZ2zwYAI5Tpp1xukCdmUE5homvX
         u2TNoCuXn6zFsGIcluV6WdpfYQs1AvKBKoQ7jtzfp1q137qWqyYZEguRZ4CY6MjgCPXG
         fgTEkYhZSq5tggqFs4hEkT4jXbYgbcOUFVqSFWDeG8qU6+yZfIdWqWz/4iQACL/P48lq
         Ow04P5W7xE4VAdG5YHub6z13Q2TWNrqDg1tFUZJY3AzlCAhDTJ6ZpN41et3UTMAEO+tD
         g5E81b3bItipGvVR5UsLyugwtqLCRKsb1eGPjb+30rDEdOR9Rc3N4XLoubur9xhptdPc
         26KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955854; x=1797560654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ALfu+9nsM/PJIadcSu6OrNl4CytNU/ZEUqDOvjCjGzc=;
        b=FNwYprPSIx4an/dcj+UKBn6/PP55pcpqnvEkrTRPr60g97q/NkJ2tu22HE6nWg5gur
         GSCiul/1Ea31rOJTdAFkPOjnY9C7FF0XIl4tXFkafTJcg5Ie7bdW3/0ak1nUbM1TnbXL
         /tv9LP1sYbGQzmA7NuiHo1cYRqtEAR9MA45MGbfSDbGH9m8iCMtMVquYGOXNCNSFI+vD
         G5A3Mh4U32rROzRiK6YKm4xZBif+Qm0HW8YxUoJMgj7ScBR7YzxE8CKBpk98ebZNmg0Q
         nT4PPGMs8D38NOFcjcytPzlz/beXddTKaxskWVveIOL5e/XQb0WmKzsr/ftY7RqSrTxi
         mUpQ==
X-Forwarded-Encrypted: i=1; AL+hErGGUmasGqFxtOjWJqHM69AUewmQoqk++8MSdcaxMb0fpr0bfzoWDBHQ6WxxFyYlUDtn4C5W@lists.linux.dev
X-Gm-Message-State: APuU4Z/D6CP6IklcbVVkD6LnIlg5ocPjyKF55NxGzKw/SxOCQwAhNm8B
	D87eScQnDOXf1Q8TVRlq8hTIJ7mnmkX6QKHKr1GwMuAo8w/7vfxnpH3h
X-Gm-Gg: AZFdTZd4W+qoOTrcaC5oXVew0tGUwDZLih6OrUkxZGvdmMeJnD1U5tJHktbuMYYE0wF
	CbRFO1tDAJdk759hCUaOCmFKPsL4dedrgdgDrWm8PDw1GVkpxpIII76nqwi7hd+FPlB4nNEUKMP
	SZjKKR//e88Ni1eppw/O5fs3hMhp6iPKBGAiqf1OnH6a35vrVS8TbLnEhEEge/CdvjP5c0JpTRA
	TaJV3hjJ2OYxDmJ2E5rlRT0S+yila6K7t5F0QFmo8/+sPP4tJrQPxYsjxLHueqyUZMWmIwP6OzW
	/JJEQeHwGL2UEYn/G79atM8LiAAe2cYKIBunm/gScLfQ5Aj7sO7ZVTiKTFZFbWbLqtbaToe6U+0
	XO4ObJeoiH8LgNkPJn+piBpayb+jX68hLYhrRw8ZeA+2fZIrIwIhsRzjc6V03eyN/c9RZ4cUrRQ
	l+vEO3bNezRTqObCMB8EZCkfjwZKza7EKnjO3KdVl98EtBAirvkFD+8CqzE4Eohp4pqZz14dcqx
	yc4iebalSpRFCDCR/dx1+KYkP1SF0n1ePWVJmn7cT8etsNyZ6aYNRiB1Pqeuj1GClHyFdVT4IST
	TGX73qZv8nMfiB+mSbiycxvgBkFJ5D8rowqYK1K7cXBTP4U=
X-Received: by 2002:a05:701b:418a:10b0:1b5:c353:7f00 with SMTP id a92af1059eb24-1b614dc9af9mr1196735c88.20.1796955853976;
        Thu, 10 Dec 2026 18:24:13 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef356sm655142c88.4.2026.12.10.18.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:24:13 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: andrew@codeconstruct.com.au,
	neal_liu@aspeedtech.com,
	srini@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: joel@jms.id.au,
	ryan_chen@aspeedtech.com,
	billy_tsai@aspeedtech.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com
Subject: [PATCH v5 2/2] nvmem: aspeed: Add read-only AST2600 OTP support
Date: Fri, 11 Dec 2026 07:52:27 +0530
Message-ID: <20261211022228.124778-3-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
References: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

AST2600's secure boot controller provides an 8-KiB OTP data region through
paired-word commands rather than memory-mapped storage. Expose permitted
words through NVMEM for privileged userspace bring-up diagnostics, which
compare raw OTP offsets with reference reads; no named cells are required
by this consumer.

Earlier firmware may leave the OTP macro in programming mode, so Linux
must establish read mode before using it. Programming protection does not
prevent reads, but the configured secure prefix and SEC54 restrict the
readable region. Snapshot the larger of the CONF0 and SEC54 prefixes at
probe and register it as a zero-filled NVMEM keepout. This includes read
restrictions already established by firmware without checking SEC54 on
every read. The driver never changes SEC54 and assumes its value remains
unchanged while the provider is registered.

SEC00 relocking does not cancel a running command. Since there is no
documented safe retry after a timeout, stop issuing commands rather than
risk overlapping an outstanding operation. Normal reads take less than
1 us; the 100-ms bound is deliberately generous, not a specified maximum.

The read sequence is adapted from ASPEED's downstream driver.

Link: https://github.com/AspeedTech-BMC/linux/blob/769f62b7baa84d6998723b0ea60280e380183553/drivers/soc/aspeed/ast2600-otp.c
Link: https://lore.kernel.org/linux-aspeed/KL1PR0601MB3986A356BD06F98D0FF9AD5E80792@KL1PR0601MB3986.apcprd06.prod.outlook.com/

Co-developed-by: Neal Liu <neal_liu@aspeedtech.com>
Signed-off-by: Neal Liu <neal_liu@aspeedtech.com>
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
Changes since v4:
- Use readl_poll_timeout(), delaying the first sample only after commands.
- Reject odd hardware pair addresses and validate spans in read_data().
- Serialize initialization with the mutex, release it before registration,
  annotate the helper locking contracts and enable context analysis.
- Inline the initialization helper and guard against latched failures.
- Use devm_kzalloc_obj() and remove the runtime SEC00 relock readback.
- Snapshot max(CONF0, SEC54) at probe for the NVMEM keepout, replacing
  the per-read SEC54 check. External changes after probe are not tracked.

Host tests execute the driver helpers and the NVMEM keepout splitter with
simulated MMIO: 8192 probe-range cases, filler and boundary splitting,
permitted reads, invalid spans, and timeout latching/cleanup passed under
UBSan. These do not establish the hardware response to protected reads.
The v5 ARM W=1 zImage build and FIT packaging completed. On B650D4U,
the submitter reported exit status 0 for repeated reads, cross-pair and
final-pair comparisons, 40 concurrent reads and a saved vendor-reference
fingerprint comparison of bytes 8172..8183. The running kernel suffix was
-otp-v5-a30f2ecf4825, matching the driver source hash.
Nonzero SEC54 and protected-read hardware cases, induced stalls and
Clang context analysis remain untested.

diff --git a/drivers/nvmem/Kconfig b/drivers/nvmem/Kconfig
index d2f5bb2..65f6a88 100644
--- a/drivers/nvmem/Kconfig
+++ b/drivers/nvmem/Kconfig
@@ -164,6 +164,19 @@ config NVMEM_APPLE_SPMI
 	  This driver can also be built as a module. If so, the module
 	  will be called apple-nvmem-spmi.
 
+config NVMEM_ASPEED_OTP
+	tristate "ASPEED OTP support"
+	depends on ARCH_ASPEED || COMPILE_TEST
+	depends on HAS_IOMEM
+	help
+	  Say Y here to enable read-only access to the OTP data region
+	  on ASPEED AST2600 BMCs through the NVMEM interface.
+
+	  This driver can also be built as a module. If so, the module
+	  will be called nvmem-aspeed-otp.
+
+	  If unsure, say N.
+
 config NVMEM_BCM_OCOTP
 	tristate "Broadcom On-Chip OTP Controller support"
 	depends on ARCH_BCM_IPROC || COMPILE_TEST
diff --git a/drivers/nvmem/Makefile b/drivers/nvmem/Makefile
index 5e70bad..ca62940 100644
--- a/drivers/nvmem/Makefile
+++ b/drivers/nvmem/Makefile
@@ -23,6 +23,8 @@ obj-$(CONFIG_NVMEM_APPLE_EFUSES)	+= nvmem-apple-efuses.o
 nvmem-apple-efuses-y 			:= apple-efuses.o
 obj-$(CONFIG_NVMEM_APPLE_SPMI)		+= apple_nvmem_spmi.o
 apple_nvmem_spmi-y			:= apple-spmi-nvmem.o
+obj-$(CONFIG_NVMEM_ASPEED_OTP)	+= nvmem-aspeed-otp.o
+CONTEXT_ANALYSIS_nvmem-aspeed-otp.o := y
 obj-$(CONFIG_NVMEM_BCM_OCOTP)		+= nvmem-bcm-ocotp.o
 nvmem-bcm-ocotp-y			:= bcm-ocotp.o
 obj-$(CONFIG_NVMEM_BRCM_NVRAM)		+= nvmem_brcm_nvram.o
diff --git a/drivers/nvmem/nvmem-aspeed-otp.c b/drivers/nvmem/nvmem-aspeed-otp.c
new file mode 100644
index 0000000..64acb8af6fc1
--- /dev/null
+++ b/drivers/nvmem/nvmem-aspeed-otp.c
@@ -0,0 +1,310 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) ASPEED Technology Inc.
+ *
+ * ASPEED AST2600 OTP Controller driver
+ */
+
+#include <linux/bitfield.h>
+#include <linux/cleanup.h>
+#include <linux/delay.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/nvmem-provider.h>
+#include <linux/platform_device.h>
+#include <linux/unaligned.h>
+
+#define AST2600_OTP_PROTECT_KEY		0x00
+#define  AST2600_OTP_UNLOCK_KEY		0x349fe38a
+#define AST2600_OTP_CMD			0x04
+#define  AST2600_OTP_CMD_READ		0x23b1e361
+#define  AST2600_OTP_CMD_WRITE_MODE	0x23b1e362
+#define AST2600_OTP_ADDR			0x10
+#define AST2600_OTP_STATUS		0x14
+#define  AST2600_OTP_STATUS_DONE		GENMASK(2, 1)
+#define AST2600_OTP_COMPARE_1		0x20
+#define AST2600_OTP_COMPARE_2		0x24
+#define AST2600_OTP_EXTRA_READ_PROTECT	0x54
+#define  AST2600_OTP_EXTRA_READ_RANGE	GENMASK(5, 0)
+
+/* OTP macro addresses selected through AST2600_OTP_ADDR, not MMIO offsets. */
+#define AST2600_OTP_CONF0_ADDR		0x800
+#define  AST2600_OTP_CONF0_SEC_SIZE	GENMASK(21, 16)
+#define AST2600_OTP_MR			0x1000
+#define AST2600_OTP_MRA			0x3000
+#define AST2600_OTP_MRB			0x5000
+
+/* Normal reads take less than 1 us; allow a generous bounded wait. */
+#define AST2600_OTP_TIMEOUT_US		100000
+#define AST2600_OTP_DATA_WORDS		0x800
+#define AST2600_OTP_SIZE			(AST2600_OTP_DATA_WORDS * sizeof(u32))
+#define AST2600_OTP_SEC_SIZE_UNIT		(32 * sizeof(u32))
+
+struct aspeed_otp {
+	struct device *dev;
+	void __iomem *base;
+	/* Serialize the complete unlock, read and relock sequence. */
+	struct mutex lock;
+	struct nvmem_keepout secure_keepout;
+	bool failed __guarded_by(&lock);
+};
+
+static int aspeed_otp_unlock(struct aspeed_otp *priv)
+	__must_hold(&priv->lock)
+{
+	writel(AST2600_OTP_UNLOCK_KEY, priv->base + AST2600_OTP_PROTECT_KEY);
+	if (readl(priv->base + AST2600_OTP_PROTECT_KEY) != 1)
+		return -EIO;
+
+	return 0;
+}
+
+static void aspeed_otp_lock(struct aspeed_otp *priv)
+	__must_hold(&priv->lock)
+{
+	writel(0, priv->base + AST2600_OTP_PROTECT_KEY);
+}
+
+static int aspeed_otp_wait_complete(struct aspeed_otp *priv,
+				    bool command_issued)
+	__must_hold(&priv->lock)
+{
+	u32 status;
+	int ret;
+
+	/* ASPEED requires at least 1 us after issuing a command. */
+	if (command_issued)
+		udelay(1);
+
+	ret = readl_poll_timeout(priv->base + AST2600_OTP_STATUS, status,
+				 (status & AST2600_OTP_STATUS_DONE) ==
+				 AST2600_OTP_STATUS_DONE,
+				 1, AST2600_OTP_TIMEOUT_US);
+	if (ret) {
+		/* Relocking SEC00 does not abort an outstanding command. */
+		priv->failed = true;
+		dev_err(priv->dev,
+			"OTP completion timed out (status=%#x); further reads blocked\n",
+			status);
+	}
+
+	return ret;
+}
+
+static int aspeed_otp_init_read_mode(struct aspeed_otp *priv)
+	__must_hold(&priv->lock)
+{
+	static const u32 mode_addresses[] = {
+		AST2600_OTP_MRA, AST2600_OTP_MRB, AST2600_OTP_MR,
+	};
+	int i, ret;
+
+	if (priv->failed)
+		return -EIO;
+
+	ret = aspeed_otp_wait_complete(priv, false);
+	if (ret)
+		return ret;
+
+	/* Earlier firmware may leave the macro in program mode; restore read mode. */
+	for (i = 0; i < ARRAY_SIZE(mode_addresses); i++) {
+		writel(mode_addresses[i], priv->base + AST2600_OTP_ADDR);
+		writel(0, priv->base + AST2600_OTP_COMPARE_1);
+		writel(AST2600_OTP_CMD_WRITE_MODE, priv->base + AST2600_OTP_CMD);
+		ret = aspeed_otp_wait_complete(priv, true);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int aspeed_otp_read_pair(struct aspeed_otp *priv,
+				unsigned int aligned_word, u32 data[2])
+	__must_hold(&priv->lock)
+{
+	int ret;
+
+	/* The hardware reads two words starting at an even word index. */
+	if (aligned_word & 1)
+		return -EINVAL;
+	if (priv->failed)
+		return -EIO;
+
+	writel(aligned_word, priv->base + AST2600_OTP_ADDR);
+	writel(AST2600_OTP_CMD_READ, priv->base + AST2600_OTP_CMD);
+
+	ret = aspeed_otp_wait_complete(priv, true);
+	if (ret)
+		return ret;
+
+	data[0] = readl(priv->base + AST2600_OTP_COMPARE_1);
+	data[1] = readl(priv->base + AST2600_OTP_COMPARE_2);
+
+	return 0;
+}
+
+static int aspeed_otp_init(struct aspeed_otp *priv)
+{
+	u32 secure_units, extra_read;
+	u32 data[2];
+	int ret;
+
+	guard(mutex)(&priv->lock);
+
+	if (priv->failed)
+		return -EIO;
+
+	ret = aspeed_otp_unlock(priv);
+	if (ret)
+		goto out_lock;
+
+	ret = aspeed_otp_init_read_mode(priv);
+	if (ret)
+		goto out_lock;
+
+	ret = aspeed_otp_read_pair(priv, AST2600_OTP_CONF0_ADDR, data);
+	if (ret)
+		goto out_lock;
+
+	/* Snapshot firmware's read restrictions before registering NVMEM. */
+	extra_read = readl(priv->base + AST2600_OTP_EXTRA_READ_PROTECT);
+	secure_units = max_t(u32, FIELD_GET(AST2600_OTP_CONF0_SEC_SIZE, data[0]),
+			     FIELD_GET(AST2600_OTP_EXTRA_READ_RANGE, extra_read));
+	priv->secure_keepout.end = secure_units * AST2600_OTP_SEC_SIZE_UNIT;
+
+out_lock:
+	aspeed_otp_lock(priv);
+
+	return ret;
+}
+
+static int aspeed_otp_read_data(struct aspeed_otp *priv, unsigned int offset,
+				void *val, size_t bytes)
+	__must_hold(&priv->lock)
+{
+	unsigned int word_index;
+	u8 *buf = val;
+	u32 data[2];
+	int i, ret;
+
+	if (priv->failed)
+		return -EIO;
+
+	if (offset % sizeof(u32) || bytes % sizeof(u32))
+		return -EINVAL;
+
+	if (offset >= AST2600_OTP_SIZE || bytes > AST2600_OTP_SIZE - offset)
+		return -EINVAL;
+
+	word_index = offset / sizeof(u32);
+
+	ret = aspeed_otp_wait_complete(priv, false);
+	if (ret)
+		return ret;
+
+	while (bytes) {
+		ret = aspeed_otp_read_pair(priv, word_index & ~1U, data);
+		if (ret)
+			return ret;
+
+		for (i = word_index & 1; i < ARRAY_SIZE(data) && bytes; i++) {
+			put_unaligned_le32(data[i], buf);
+			buf += sizeof(u32);
+			bytes -= sizeof(u32);
+			word_index++;
+		}
+	}
+
+	return 0;
+}
+
+static int aspeed_otp_read(void *context, unsigned int offset,
+			   void *val, size_t bytes)
+{
+	struct aspeed_otp *priv = context;
+	int ret;
+
+	if (!bytes)
+		return 0;
+
+	guard(mutex)(&priv->lock);
+
+	if (priv->failed)
+		return -EIO;
+
+	ret = aspeed_otp_unlock(priv);
+	if (!ret)
+		ret = aspeed_otp_read_data(priv, offset, val, bytes);
+	aspeed_otp_lock(priv);
+
+	return ret;
+}
+
+static int aspeed_otp_probe(struct platform_device *pdev)
+{
+	struct nvmem_config config = {
+		.name = "aspeed-otp",
+		.id = NVMEM_DEVID_AUTO,
+		.owner = THIS_MODULE,
+		.type = NVMEM_TYPE_OTP,
+		.read_only = true,
+		.root_only = true,
+		.word_size = sizeof(u32),
+		.stride = sizeof(u32),
+		.size = AST2600_OTP_SIZE,
+		.reg_read = aspeed_otp_read,
+	};
+	struct aspeed_otp *priv;
+	struct device *dev = &pdev->dev;
+	int ret;
+
+	priv = devm_kzalloc_obj(dev, *priv);
+	if (!priv)
+		return -ENOMEM;
+
+	priv->dev = dev;
+	priv->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(priv->base))
+		return PTR_ERR(priv->base);
+
+	ret = devm_mutex_init(dev, &priv->lock);
+	if (ret)
+		return ret;
+
+	ret = aspeed_otp_init(priv);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to initialize OTP read mode and secure prefix\n");
+
+	config.dev = dev;
+	config.priv = priv;
+	if (priv->secure_keepout.end) {
+		config.keepout = &priv->secure_keepout;
+		config.nkeepout = 1;
+	}
+
+	return PTR_ERR_OR_ZERO(devm_nvmem_register(dev, &config));
+}
+
+static const struct of_device_id aspeed_otp_of_match[] = {
+	{ .compatible = "aspeed,ast2600-sbc" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, aspeed_otp_of_match);
+
+static struct platform_driver aspeed_otp_driver = {
+	.probe = aspeed_otp_probe,
+	.driver = {
+		.name = "aspeed-otp",
+		.of_match_table = aspeed_otp_of_match,
+	},
+};
+module_platform_driver(aspeed_otp_driver);
+
+MODULE_AUTHOR("Neal Liu <neal_liu@aspeedtech.com>");
+MODULE_AUTHOR("Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>");
+MODULE_DESCRIPTION("ASPEED AST2600 read-only OTP NVMEM driver");
+MODULE_LICENSE("GPL");
--
2.47.3
