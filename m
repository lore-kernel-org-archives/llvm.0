Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967476;
	b=vHnZuLrav019tXlweEft9P+c+j8oeFYezLQALxcu8YiLMnQfnM25cixknBHUXSB81Sdl
	 XYCAQzOYn6MqjGLibB/Z2b1TzyJvPVHZusJPRZBd+q6OBE7Axjj0+06btHq9Uy4YIUiWT
	 vY9CVUGyqul6eKWOiALVk0V0WtUDk1zmgJCWkcelL1kcF44dqgvqfDHpkDQ5Sr4iT37gm
	 uhkaBUgjFSkFlRFtG6lDQ3m6SAoSFGCur8gleox/zafAyszOIm5HTEUXJ+BAsA+VMq1gy
	 ax3cYnW2XLHkthEJRJ6Y7ARBJ3HeGAtgkNCMYZt5LRdai7UDXGiYOg0o4dVwrCZDN0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=82PRIdwDOiBH6dw+6ZHcH6HKACoioBpsvhDa3M5FO50=;
	b=dIk9y/vYGsfLauWou7Fwn+B4JvEXhZcml4Y2orRa97BGMICJGP9Fwo4xft8H0SGsNPz/
	 GGTeLxDbU0zNI3xCjVJdMB7oMzuGbep7UpRLsstpJ98XMkLgeLik0DLBjf7bVHEUUdxhx
	 Rl293Ymla+1UyM94Ll7ebWtYGBnWa5nQwrd8bOrzw96SbM/MbpxmrVhzzesjFOR68fY0+
	 RcfUmiZcelvrUq/6qt2tNBfarxOABbQraPmZLtaZhT+NC7VIVLBgzRMwaq0KNny9jWLa4
	 wlL12jgDWcdaYQ9lLUDY73osZtHW+aTjAvBO68eMTEhGlHFM2+TxUYRZ+q7acLgEShw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QfTz+PBU;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFD8606A327
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 05:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAFD8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QfTz+PBU
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8255327a28fso407665a34.0
        for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 21:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796967474; x=1797572274; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=82PRIdwDOiBH6dw+6ZHcH6HKACoioBpsvhDa3M5FO50=;
        b=QfTz+PBUCZwgvzLVUNtjHf7xwH9gjCG0PuiBGfhnblsD8vi7ZvI23MwmzefyIR9yHV
         EbA2MTp7ZvADdeZdZvmMKOucuYk6FTFRgvXahpQ2U1OAXBrwMot5vgQcflm3UelnzgMi
         q1ckvVpL0EThjdyplLQcIJf+VYjJt3qf76RXwtCi0ghHujbroww2Y72440vDNqqsFuw8
         meePOx09edOs+xsZoYcHTOaBdHxSbAf5J87Vs96T1qYvREoq6rCfL2q7FIjHpLur50bZ
         zHhtYn4Ai7nIIqRC4GDBZ1pjcSrFyVKMVdeRnCMPcRbRbGc//ipITZ5hgx/afADbFpsE
         R04g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967474; x=1797572274;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=82PRIdwDOiBH6dw+6ZHcH6HKACoioBpsvhDa3M5FO50=;
        b=BM2LQC15sbYNwsSLbFvf8dpWXr9Yx0g+kXeiODjEHK315SiXwsz9pC7Dam1xpwpOEm
         to+8ESfM07joiGMa8/4JvWIriMYoDixYhyhjvvCvR4mM+ZjOa/EpEIRuWWnT6kWagoNE
         aQaGGY8dp2HEQD51Cz8MyNNrewG7j3CgAZPQ3wC052sZjaTETwfaP9kP2FmLQW+28dar
         P00bY6gwIsJ/xSQ1zp2muszZ56sEDfqsN5/ts7EvLk9Atifq4mHM3uI6in3zLDcK/JDO
         oyrKJXHJFTFcHROzqhFlL+KZooVIvDc2qiCRWf2jPqi4918SMqcqnLGCWrKDtUbzZhIt
         dm2g==
X-Forwarded-Encrypted: i=1; AL+hErEa5JnVdJ2l16Sj4dXDWiXUceInC64p/O+IL6IXsUd+E5uLcP2hy4pVkqTQmMTWc9PRcO7j@lists.linux.dev
X-Gm-Message-State: APuU4Z8PDm6e4fpjE4FNcI6tuUDi3Wcsv33mTdqrYMqwaUU9KpbcySl4
	PnRw6i1ATxVEUMBvQ7etFVbQQ32gS+a2VnFVs/Szv0AH2byKNdo6g1cWArv3Q0bkqW+WawrC/Cu
	SondL9w6wrw==
X-Received: from otmm8-n2.prod.google.com ([2002:a05:6830:60c8:20b0:863:ee9a:4882])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:4424:b0:834:b015:ae9e
 with SMTP id 46e09a7af769-8645bf4b81cmr1813227a34.12.1796967474237; Thu, 10
 Dec 2026 21:37:54 -0800 (PST)
Date: Thu, 10 Dec 2026 21:37:29 -0800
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
Message-ID: <20261211053731.819146-1-irogers@google.com>
Subject: [PATCH v2 0/2] scsi: qla2xxx: Fix format-string and stack overflow
 bugs in qla2xxx_print_sfp_info()
From: Ian Rogers <irogers@google.com>
To: Nilesh Javali <njavali@marvell.com>, GR-QLogic-Storage-Upstream@marvell.com, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

v1 fixed the -Wformat-security bug where qla2xxx_print_sfp_info() passed
SFF-8472 transceiver EEPROM strings directly as snprintf() format strings.
Sashiko AI review on v1 [1] flagged a pre-existing stack buffer overflow
immediately below in the same function's PRINT_FIELD() media block
(leading to changes-requested in linux-scsi patchwork).

v2 expands this into a 2-patch series addressing both issues in
qla2xxx_print_sfp_info():

1. Format a0->vendor_name and a0->vendor_pn directly with "%.*s" in
   ql_dbg() (unchanged code from v1).
2. Fix the PRINT_FIELD() stack buffer overflow and truncation by
   enlarging str to char str[128] and switching PRINT_FIELD() from
   strcat() + snprintf() + manual leftover/ptr tracking to bounded
   scnprintf().

Both patches were verified before and after in QEMU (CONFIG_KASAN=y,
CONFIG_KASAN_STACK=y, CONFIG_FORTIFY_SOURCE=y,
CONFIG_STACKPROTECTOR_STRONG=y) using a local KUnit harness invoking
qla2xxx_print_sfp_info() on synthetic SFF-8472 EEPROM buffers (reproducing
both the "%08x%08x" format-string expansion and the FORTIFY_SOURCE
__fortify_panic() in strcat() before the fixes, and confirming clean
output with zero sanitizer/WARN splats after). Neither patch was tested on
QLogic Fibre Channel hardware.

Changes since v1:
  - Add patch 2/2 fixing the PRINT_FIELD() stack buffer overflow in the
    SFP Media block (84 bytes > 64) and truncation in the SFP FC Link Tech
    block (77 bytes > 64) flagged by Sashiko AI review [1].
  - Add before/after QEMU KUnit harness verification details for both
    patches.

v1: https://lore.kernel.org/r/20261119170511.1515433-1-irogers@google.com
[1] https://lore.kernel.org/r/sashiko-outbox-223648@kernel.org

Ian Rogers (2):
  scsi: qla2xxx: Format SFP EEPROM vendor strings with %.*s
  scsi: qla2xxx: Fix stack buffer overflow in qla2xxx_print_sfp_info()

 drivers/scsi/qla2xxx/qla_init.c | 53 ++++++++++++---------------------
 1 file changed, 19 insertions(+), 34 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

