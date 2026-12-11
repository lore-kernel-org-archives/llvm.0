Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967477;
	b=46+MdGsCY6wyduxjwJ5Ps46ge5WyXlJxRx+3src/Azm6h1lARzAdAQ9DL8JbpSmznWH3
	 qc9EiJaJWw0WQTaIG8U/A0K6yfXo7QJx0BVnVVhHKcN8fZU+QXP9fDd2yA7lWj7ixGvKP
	 jY3gl7r7sZ69VVJcOQPCoAC9sp+q6+4CoTv2q7Fp5drZhyF8ginpGSwTkWRwghK4ITmLX
	 RMJpDkZsShN5FwMfJAg9HWpWgUoSfYQOdUS80fyK5YLB9qnMFArIEFPzC1MgH9RgQBpdO
	 rdvcd8/jtJnNFvPU3FUGzKprZMBf7pv4yEwTtSpr3VEsSpPp9A2Nvv9toBetIPOD4Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xkiHOlXz+BbEJZLTCyDuB9vilQX4TTiCKDsoqAsW1r0=;
	b=p1StwkP0Gm0bCUsFlVGV9xRRW9mq6oXdpQRv/pbN5EnvYKNyw70yOt/qG3oDyyuPy6pW
	 7OcsBRgeUO2lXerFX29taziAN6zaixEWiNjdNFO7bEPIqwLNld2r/xHr9gF1OUjzcscgZ
	 K4jbkaDArnqrQ/MbmNYgOfBpZXd6zLFW/muJGD66GtrXgAkKp62rFkoP630gwJWRm73hM
	 xqJKz38qGCBjd32l236Hfkb2zHvHMXG6mZJEAE+RAoKgRr9/8j04AljKafGw7mXltubP6
	 CdrDrlkkWMXlN4TWhgI+IQULdNPk0R3wxpvKoR2+0+Mo3RhSai3JkAoSeeM1WLcNrig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hLA7jA6x;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85278606A32D
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 05:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85278606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hLA7jA6x
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-862b952fb06so611564a34.0
        for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 21:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796967476; x=1797572276; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkiHOlXz+BbEJZLTCyDuB9vilQX4TTiCKDsoqAsW1r0=;
        b=hLA7jA6x5a3LysMszTwBEipuGacLG64zlyChfb0mNAMlGVbPWtxX4n0Ny5gQM+lBAW
         jpsUjkI8Jk9mGmK5gm4NaoX6U0NQWsghNvPD6c7N6dr+PWTN/33fxkgw0EP5qCU8XgQc
         pVxkQR7qzIzbvs1xpQMQ5igYzx29trzWpCgEmRAghvtlGqyxTqYCmYfwr38nw0Ya7YMp
         Gu9IXem8X6suTtGYhNCpRq3h2sCjHl2uQ77rFQjnyRigILvUIK/ex7YWsq9zi6KhNCqV
         XPivIpDTlXb01kSjSdJbsWgx2cZaIIQbfWWxXWIUK42V/CQmgMSKOYKJOebxgsKYT5Uw
         tmdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967476; x=1797572276;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xkiHOlXz+BbEJZLTCyDuB9vilQX4TTiCKDsoqAsW1r0=;
        b=jO5Xlyn0RCb0/tK6Ontg+hGqmmfI/wk1dPNvssx87gfsojhpBdx+T6xUDWVclYcZfY
         Rsui/RfNOuVzuCAuexGdEZMESAJrN/ScLvneskGCO9pXvsW9bmMC09jTNZwycPpG+qYF
         pww8XirrzE9uuIoz15ymz9mwYTBvr+84aMOQN6ToTLuYlzFssdY8y/cenEvV5k3rVfEc
         M5IJ/z6C53f5IM8Xzbgh84f2blg4pwjxsXkaF5cC0VPFNKKWzLqYCb4kGQA7L/h1jLLi
         Aemmv0MKuZeK/ytYlE7ytRO4B0SjDs5Qg9mURBeNdUrs0108yFxzEcyLMxPkZa6WY2sy
         OCLg==
X-Forwarded-Encrypted: i=1; AL+hErFmX0874bQKsq/EJkYdf52LwJhAyPC2dt1QXayoVlJGMM/K/aW2y7myqrLHtMRVwZheNqIX@lists.linux.dev
X-Gm-Message-State: APuU4Z/z4nrUPeP7jOCKMn2noR3pUMmCvUK2Avo0HVEKw2NIzN8I4o+b
	Gf/vGYmLQwG+vossgsBf85UwfY/Jg5OYQknxHj30QVkNND81UgO6i39bv5nXZ7+o3RA0eCkGlWv
	qzxtdd5YfzA==
X-Received: from oaeh6.prod.google.com ([2002:a05:6870:1706:b0:4a6:98a5:8dea])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:1896:b0:71b:40c:9d86
 with SMTP id 006d021491bc7-71c4cf25902mr985279eaf.44.1796967476180; Thu, 10
 Dec 2026 21:37:56 -0800 (PST)
Date: Thu, 10 Dec 2026 21:37:30 -0800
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
Message-ID: <20261211053731.819146-2-irogers@google.com>
Subject: [PATCH v2 1/2] scsi: qla2xxx: Format SFP EEPROM vendor strings with %.*s
From: Ian Rogers <irogers@google.com>
To: Nilesh Javali <njavali@marvell.com>, GR-QLogic-Storage-Upstream@marvell.com, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

In qla2xxx_print_sfp_info(), the verbose logging path passes the 16-byte
SFF-8472 transceiver EEPROM fields a0->vendor_name and a0->vendor_pn
directly as the format string argument to snprintf(). Per SFF-8472, these
ASCII fields are space-padded rather than NUL-terminated, and their bytes
originate from pluggable SFP optics over I2C; any '%' byte in EEPROM data
or a corrupted I2C read is interpreted as a printf format specifier with
no variadic arguments supplied.

Format a0->vendor_name and a0->vendor_pn directly in ql_dbg() using "%.*s"
bounded by sizeof(), matching the non-verbose ql_dbg() call immediately
above in the same function.

Discovered via Clang's -Wformat-security on an x86_64 LLVM=1 allyesconfig
build; Gemini assisted with triaging the warning, drafting the fix and
changelog, and writing the QEMU KUnit test harness. Verified with a local
KUnit harness calling qla2xxx_print_sfp_info() in QEMU (CONFIG_KASAN=y,
CONFIG_KASAN_STACK=y, CONFIG_FORTIFY_SOURCE=y,
CONFIG_STACKPROTECTOR_STRONG=y): before this patch, 16-byte non-NUL-
terminated "ACME%08x%08xTEST" and "PART%08x%08xNUMB" vendor fields
expanded "%08x%08x" into unpassed register values ("ACME000000000340" /
"PART000000000340"); after this patch, both print verbatim. Build-tested
with LLVM=1 W=1 and -Wformat-security; not tested on QLogic Fibre Channel
hardware.

Fixes: e4e3a2ce9556 ("scsi: qla2xxx: Add ability to autodetect SFP type")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/scsi/qla2xxx/qla_init.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/scsi/qla2xxx/qla_init.c b/drivers/scsi/qla2xxx/qla_init.c
index bd98de1d50a8..c231b6bac95c 100644
--- a/drivers/scsi/qla2xxx/qla_init.c
+++ b/drivers/scsi/qla2xxx/qla_init.c
@@ -4130,15 +4130,13 @@ static void qla2xxx_print_sfp_info(struct scsi_qla_host *vha)
 	if (!(ql2xextended_error_logging & ql_dbg_verbose))
 		return;
 
-	memset(str, 0, STR_LEN);
-	snprintf(str, SFF_VEN_NAME_LEN+1, a0->vendor_name);
 	ql_dbg(ql_dbg_init, vha, 0x015a,
-	    "SFP MFG Name: %s\n", str);
+	    "SFP MFG Name: %.*s\n",
+	    (int)sizeof(a0->vendor_name), a0->vendor_name);
 
-	memset(str, 0, STR_LEN);
-	snprintf(str, SFF_PART_NAME_LEN+1, a0->vendor_pn);
 	ql_dbg(ql_dbg_init, vha, 0x015c,
-	    "SFP Part Name: %s\n", str);
+	    "SFP Part Name: %.*s\n",
+	    (int)sizeof(a0->vendor_pn), a0->vendor_pn);
 
 	/* media */
 	memset(str, 0, STR_LEN);
-- 
2.56.1.987.g2ec0ab4260-goog

