Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967479;
	b=jq1snnnfkdeW0FdgtXjXbpWfWnzkg+oz41CSXzhvElxN2YZSSLnZQGgVkfn6r2WkYCEb
	 4V1+gytYY3PN03h+QhErTMGbpjwKuqnjwSn6UogmV3ur/CnmkHNIhFuRW95INvunMIA6D
	 LW/0kR0f6V6hjxPfLJkuuqVDNPoyrZhI/jT7E+Nx5nsdKLvK14XAk+OjxRX/pODd1077m
	 jkOl0wOPzIpMHcPGxz6p/LzhUiFSAh4ACIf9r+M923VfsI01mqR9yj/s6A1sSUx2lu89r
	 dbnUGB9/p1sYhm571qY5wzbS7ml8x42B3SudQWYHOmvrs4chJtlM7EEIm0K6g5/Zmnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Uyj2ict1O/MLFl7QzEJUIEm9nm2ZH6Ov2V0rxAnLVME=;
	b=ZR5C2KZij6ky6qlP8j28mJX6VON1r/xKZVFcrJ8XYFvl9dDRwYunqpkc2oHs1zeOXfyi
	 0LCcOy5+0eLQzid5HFvagUGuT5/RI0El+b2Ys26UDZ79uW9eaeMBX3ngFhSccJdcvWUgq
	 k26QnHHdATrtsXlY6r/o0tf6zr6bD/7Rcp5JvqR4uzD/xGwdQ+HQd5ZuT+fLHZfIr48t/
	 oqz2f3vCDZpDbXcDIgf8rl7pZ2pGrtUNR1B2VLEr6LKyynHHT01M5tOC0/1hdC8g4hvWQ
	 lDdCGR72NOyOHGWOG/SVV2V/FJp4Dkbi+q//yCEt51xGZAOjXrgkV16CjKMUHCRfNlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mxbDc5cv;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54934606A32E
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 05:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54934606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mxbDc5cv
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f48795so2088994c88.0
        for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 21:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796967478; x=1797572278; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uyj2ict1O/MLFl7QzEJUIEm9nm2ZH6Ov2V0rxAnLVME=;
        b=mxbDc5cveqX9+vU8cMXuBwIrvhKz2zzlmZIq1QvrealHoI/upF4CkACx980uyRo3eX
         LQy/amXdlPPQ3SYUIKsquzjJitU+DSpmgWDD54WvD3FYs6o2iMxIk5bWo8Feej0MJHNN
         Iuxms1zq3H1a2eOeFaEjNdDL+xCQGnWu3A1EcsDe3JsE5bCtHhH/ftV5cwJjBOr6+59l
         m7qQ3cowco9yGVTJR5S1vI47afLxmW0mSznHE0PdWk/qOGPnYUCCPNBihECaF3tYRvJC
         pYugnQs8b793co5Wdo9cqxJYwlQyRwvw5KD1QSyynuUQvhzuRPWabbld3kTAbs4ZN9Cl
         UkXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967478; x=1797572278;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uyj2ict1O/MLFl7QzEJUIEm9nm2ZH6Ov2V0rxAnLVME=;
        b=Xnn+AbkzBK2fUoSdI+e1gBOxov29tpaYDc872lk6ad61Ds9lya/hNqGQ1HN4NEDbs5
         E3EgQ5yXgOwJ0SuREO98NL5QSoR+zSAdhmjkYHfxC/CENT3Zzo9nTXXssRN7z8HVAe+B
         BVQcWY8ndPi+5oIN+xqCAWQ4OYPO6Noy/6HKf6QLdHJBht4A4HRkT7drrcgqmw7HfGMz
         ny9hk4myH0Wyd7bOL00lK4gmKtEwUR2UqyPIyRJy+bc6+sa2XYAXahsWbcYBbgH38HjQ
         2cb0sDVniUg5Jha/wNQw8TRJbiXDgdpLR8GjGtHaeJVroqK0wxXQfGNeYM5DZ3XLn4BC
         ntzQ==
X-Forwarded-Encrypted: i=1; AL+hErEml3RqiYIq9dcTE88kXFz8pR0ld0BMPMtYkMKNOGlPQtK/Pap1H2h6cjL/sdJyjo+w5n8g@lists.linux.dev
X-Gm-Message-State: APuU4Z8jFP7THT425o55Qdj4Ho96Hi8I36BuZRGkHJJKRvGdZnoYbzUu
	Xlju92Xb/9XBi1Qy9lZuDpJbX0Cbj7iq8Suq6HD/TuZwC0JHfdOPU/y8cC/dYv6i28gQssfnxSY
	VLdfoMuzvkQ==
X-Received: from dldnz14.prod.google.com ([2002:a05:701a:ca0e:b0:184:6cc9:b13c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc55:10b0:1b6:15cc:b7ef
 with SMTP id a92af1059eb24-1b615ccbe27mr990355c88.25.1796967478075; Thu, 10
 Dec 2026 21:37:58 -0800 (PST)
Date: Thu, 10 Dec 2026 21:37:31 -0800
In-Reply-To: <20261211053731.819146-1-irogers@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261211053731.819146-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211053731.819146-3-irogers@google.com>
Subject: [PATCH v2 2/2] scsi: qla2xxx: Fix stack buffer overflow in qla2xxx_print_sfp_info()
From: Ian Rogers <irogers@google.com>
To: Nilesh Javali <njavali@marvell.com>, GR-QLogic-Storage-Upstream@marvell.com, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

In qla2xxx_print_sfp_info(), PRINT_FIELD() appends "|"-separated flag
names into a 64-byte stack buffer (u8 str[64]) using strcat() and
snprintf() while decrementing a signed leftover counter by snprintf()'s
return value and advancing ptr by the same amount.

Because snprintf() returns the length that would have been written rather
than the truncated length, two blocks exceed the 64-byte buffer when all
flags are set in SFP EEPROM data:

- The media block (a0->fc_med_cc9, 7 flags) totals 83 characters plus the
  NUL terminator (84 bytes). The sixth PRINT_FIELD() drives leftover
  negative (-8) and advances ptr past str[64], so the seventh
  PRINT_FIELD()'s strcat(ptr, "|") writes out-of-bounds on the stack (or
  panics under CONFIG_FORTIFY_SOURCE=y) and snprintf() passes a negative
  size to vsnprintf().
- The FC Link Tech block (a0->fc_ll_cc7 and a0->fc_tec_cc8, 5 flags)
  totals 76 characters plus the NUL terminator (77 bytes), truncating
  "Long Wave (LL)" to "L" and leaving leftover negative (-12) and ptr
  past str[64].

Enlarge str to char str[128] and rewrite PRINT_FIELD() to append with
scnprintf(str + pos, sizeof(str) - pos, "%s%s", pos ? "|" : "", _str),
which always returns the number of bytes actually written (strictly less
than sizeof(str) - pos), keeps str NUL-terminated, and cannot overflow
even if additional flags are added later. Undefine PRINT_FIELD after
qla2xxx_print_sfp_info().

The media block overflow was flagged by Sashiko AI review on v1; Gemini
assisted with auditing the adjacent blocks, drafting the fix and
changelog, and writing the QEMU KUnit test harness. Verified before and
after via a local KUnit harness calling qla2xxx_print_sfp_info() in QEMU
with CONFIG_KASAN=y, CONFIG_KASAN_STACK=y, CONFIG_FORTIFY_SOURCE=y, and
CONFIG_STACKPROTECTOR_STRONG=y:
- Before: setting all FC_MED_* bits hit "strcat: detected buffer
  overflow: 2 byte write of buffer size 0" and __fortify_panic() (kernel
  BUG at lib/string_helpers.c:1044) inside qla2xxx_print_sfp_info();
  setting all FC Link Tech bits truncated output to "...|Short Wave
  (SL)|L".
- After: all four KUnit cases (format strings, all media flags, all link
  length and FC link tech flags, and empty flags) pass with zero KASAN,
  FORTIFY, or WARN reports and emit the full 83-character SFP Media and
  76-character SFP FC Link Tech strings.
Build-tested with LLVM=1 W=1 and -Wformat-security; not tested on QLogic
Fibre Channel hardware.

Fixes: e4e3a2ce9556 ("scsi: qla2xxx: Add ability to autodetect SFP type")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/scsi/qla2xxx/qla_init.c | 43 ++++++++++++---------------------
 1 file changed, 15 insertions(+), 28 deletions(-)

diff --git a/drivers/scsi/qla2xxx/qla_init.c b/drivers/scsi/qla2xxx/qla_init.c
index c231b6bac95c..c516e66ae99f 100644
--- a/drivers/scsi/qla2xxx/qla_init.c
+++ b/drivers/scsi/qla2xxx/qla_init.c
@@ -4093,26 +4093,17 @@ qla2x00_alloc_outstanding_cmds(struct qla_hw_data *ha, struct req_que *req)
 	return QLA_SUCCESS;
 }
 
-#define PRINT_FIELD(_field, _flag, _str) {		\
-	if (a0->_field & _flag) {\
-		if (p) {\
-			strcat(ptr, "|");\
-			ptr++;\
-			leftover--;\
-		} \
-		len = snprintf(ptr, leftover, "%s", _str);	\
-		p = 1;\
-		leftover -= len;\
-		ptr += len; \
-	} \
-}
+#define PRINT_FIELD(_field, _flag, _str) do {			\
+	if (a0->_field & (_flag))				\
+		pos += scnprintf(str + pos, sizeof(str) - pos,	\
+				 "%s%s", pos ? "|" : "", _str);	\
+} while (0)
 
 static void qla2xxx_print_sfp_info(struct scsi_qla_host *vha)
 {
-#define STR_LEN 64
 	struct sff_8247_a0 *a0 = (struct sff_8247_a0 *)vha->hw->sfp_data;
-	u8 str[STR_LEN], *ptr, p;
-	int leftover, len;
+	char str[128];
+	size_t pos;
 
 	ql_dbg(ql_dbg_init, vha, 0x015a,
 	    "SFP: %.*s -> %.*s ->%s%s%s%s%s%s%s\n",
@@ -4139,10 +4130,8 @@ static void qla2xxx_print_sfp_info(struct scsi_qla_host *vha)
 	    (int)sizeof(a0->vendor_pn), a0->vendor_pn);
 
 	/* media */
-	memset(str, 0, STR_LEN);
-	ptr = str;
-	leftover = STR_LEN;
-	p = len = 0;
+	str[0] = '\0';
+	pos = 0;
 	PRINT_FIELD(fc_med_cc9, FC_MED_TW, "Twin AX");
 	PRINT_FIELD(fc_med_cc9, FC_MED_TP, "Twisted Pair");
 	PRINT_FIELD(fc_med_cc9, FC_MED_MI, "Min Coax");
@@ -4154,10 +4143,8 @@ static void qla2xxx_print_sfp_info(struct scsi_qla_host *vha)
 	    "SFP Media: %s\n", str);
 
 	/* link length */
-	memset(str, 0, STR_LEN);
-	ptr = str;
-	leftover = STR_LEN;
-	p = len = 0;
+	str[0] = '\0';
+	pos = 0;
 	PRINT_FIELD(fc_ll_cc7, FC_LL_VL, "Very Long");
 	PRINT_FIELD(fc_ll_cc7, FC_LL_S, "Short");
 	PRINT_FIELD(fc_ll_cc7, FC_LL_I, "Intermediate");
@@ -4166,10 +4153,8 @@ static void qla2xxx_print_sfp_info(struct scsi_qla_host *vha)
 	ql_dbg(ql_dbg_init, vha, 0x0196,
 	    "SFP Link Length: %s\n", str);
 
-	memset(str, 0, STR_LEN);
-	ptr = str;
-	leftover = STR_LEN;
-	p = len = 0;
+	str[0] = '\0';
+	pos = 0;
 	PRINT_FIELD(fc_ll_cc7, FC_LL_SA, "Short Wave (SA)");
 	PRINT_FIELD(fc_ll_cc7, FC_LL_LC, "Long Wave(LC)");
 	PRINT_FIELD(fc_tec_cc8, FC_TEC_SN, "Short Wave (SN)");
@@ -4198,6 +4183,8 @@ static void qla2xxx_print_sfp_info(struct scsi_qla_host *vha)
 		    "SFP Distant (OM3): %d m\n", a0->length_om3_10m * 10);
 }
 
+#undef PRINT_FIELD
+
 
 /**
  * qla24xx_detect_sfp()
-- 
2.56.1.987.g2ec0ab4260-goog

