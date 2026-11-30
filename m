Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079249;
	b=DCZCzxRB3ocarkPLfyV3P+TqleimXJdH4H4z4fm4UBFkcZVPqr11Gwi5bJ/T5EnVpDVl
	 Tmdt8hihSJWjSG9f2KUQEqQHO9JWuP4AgnMYJtRMLSgSjbMmmxy2M7kRGwJ31n0fAx3pd
	 fJ1TmbUssjFN307wdwBBx5i+KuBScSTZCXXRN/uzScZuhfZG6EHtq1IOEXYbP3Sb9k96m
	 +qPf+xnrkpXXYp3H6iaqpm+RMdcdIQSHUroGi1sYRdQi5Db1d6L5foOdzDrmOxzs+cvKQ
	 ItMpJ4NxNTklMKyUaGnbUVxwJsoO4qm/P7CE8/j9al/HV9Ddnx6tldOl+G1r3ooA90g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=CD3qhSLrtgvbKgSeTOWRF1HLmWps73uytG0S/j325x4=;
	b=rLsX/+MS0hLth6OXzmjInheWcMqQ73I8nFCLB6YG8u2J4f5gKArUIDDDsvGJdBtR5qAM
	 KQC1q6V3VG62QnzfIbcQAHboaMc3PcWN2adjIjD89npkil8sXLyngej4Hq8uEzMouK0Bx
	 2zcUkLcmsoLHu8uEuR/taEVKv44LSksC5XTsJ2GdR73BQsx1aqisuXq1TqQcYMfDFAh72
	 Ehe4/oN4oLqforYsEeHuXSjLo3gRpeGC7yGMhse6CLAnFTB/WcAwTx5W1tTaZBAbshXEZ
	 3x7gAakIbFfKCaLni9zc09KrA2I0Fjgkge5HrNiUy9vWgj8o+p2sw0b4NJqwKR4aA5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SAiIpLSE;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C58C606A331
	for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 22:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C58C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SAiIpLSE
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386df943355so3308247eec.1
        for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 14:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079249; x=1796684049; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CD3qhSLrtgvbKgSeTOWRF1HLmWps73uytG0S/j325x4=;
        b=SAiIpLSEoa/yeSCq9lV6ngfVklfxLdChBFUOLmpejC0lVwzRRHaMk/e5A4/K85ZOH1
         tQ1QoeJt17qQMCA6nIt+wKEyZlDpINlnhnlGCW0INbqDsjD40wia8MIBqqnajSCrkyqX
         SxEXXBaUxQwQtxbDbF23sj/QCBH7rHpDb7BvzFaCxJLjTOfdwvkJyRQGI1wXXmh0utZQ
         FlRNrRt/5PzDLmCX6FdiKndQG+Wvnkwsyx6NEfG3TwKviemC/uRjKeVfeSXsci6+yNwh
         WQXpggxsuGkEL1vjBF7TWS8kPl1MWVgXk2+yn2Gxpo1wtF5Saf0B44/pIWWvw/NLpNa4
         1VMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079249; x=1796684049;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CD3qhSLrtgvbKgSeTOWRF1HLmWps73uytG0S/j325x4=;
        b=zZNgBVJDSbFrTBVOeA+OQhaGmua5jsmkXf0guE8XBe8Eb+9OnyNVRLrJ5ElhRf8qM/
         4Kk8gC/9myJWNAG5QGmggIq1Rau2UJiTuUZwRZOxXz8C09RDDCxFesnlqZzh3GDUnutb
         GOWdtWbs6wp0W99bPEI6sdnDaJrOuYfZRHKiiIktE1jEpdaHUbRJw33Z+x50Hr9VIoc9
         yd3b7RAdRC1kokBSnO565TfgYyYTW2SMMm7dts54Tu+t9vz1AbLuYRgt3nLscdCWUuDq
         bedePRY1f9vkzdA5en6G1e9kVHJhWAoWlgD99dsvlqbtbb31lZw4V0vSCTKF1TPle3wY
         79Iw==
X-Forwarded-Encrypted: i=1; AL+hErFU5ioXdtbIsQpJGS4rw4fpRxlbhdwDTlw9jVRU40jaNQZocmMU+zXDGtZndfmpockEoytS@lists.linux.dev
X-Gm-Message-State: APuU4Z81TJqiTfY9yEsdNqfa4+/UnZqqRqY9dItYzUCixMZ9RXV52qsd
	qOosy/xvtK9DZl7GW74Nx8zrapuzyRpI/mhOLkHmskJv5JTXQyeFHk3u4tATygUs8uLJEER3rut
	Yr24j6Ij45Q==
X-Received: from dlam9-n1.prod.google.com ([2002:a05:701b:2089:10b0:1b5:9c3c:fdc7])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc86:10b0:1b5:a8b5:37e
 with SMTP id a92af1059eb24-1b5a8b50562mr6995178c88.11.1796079248392; Mon, 30
 Nov 2026 14:54:08 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:04 -0800
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225404.97988-1-irogers@google.com>
Subject: [PATCH] pps: clients: ldisc: Fix uninitialized info.echo in pps_tty_open()
From: Ian Rogers <irogers@google.com>
To: Rodolfo Giometti <giometti@enneenne.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
	linux-serial@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

pps_tty_open() declares struct pps_source_info info on the stack without
an initializer and never initializes info.echo before calling
pps_register_source(&info, ...). pps_register_source() copies the entire
struct via pps->info = *info, leaving pps->info.echo with uninitialized
stack contents that are read by echo_show() when /sys/class/pps/ppsX/echo
is read.

Initialize info using a designated initializer so info.echo and any
remaining fields are zero-initialized, found with Clang's
require_explicit_initialization attribute.

Fixes: a0880df0ccde ("pps: serial clients support")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Note: Found using Clang's require_explicit_initialization attribute;
an AI coding assistant helped audit call sites, verify Fixes commits,
and draft the changelog.

 drivers/pps/clients/pps-ldisc.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/pps/clients/pps-ldisc.c b/drivers/pps/clients/pps-ldisc.c
index fa5660f3c4b7..dc24b2a32236 100644
--- a/drivers/pps/clients/pps-ldisc.c
+++ b/drivers/pps/clients/pps-ldisc.c
@@ -40,19 +40,19 @@ static int (*alias_n_tty_open)(struct tty_struct *tty);
 
 static int pps_tty_open(struct tty_struct *tty)
 {
-	struct pps_source_info info;
+	struct pps_source_info info = {
+		.owner = THIS_MODULE,
+		.mode = PPS_CAPTUREBOTH |
+			PPS_OFFSETASSERT | PPS_OFFSETCLEAR |
+			PPS_CANWAIT | PPS_TSFMT_TSPEC,
+	};
 	struct tty_driver *drv = tty->driver;
 	int index = tty->index + drv->name_base;
 	struct pps_device *pps;
 	int ret;
 
-	info.owner = THIS_MODULE;
-	info.dev = NULL;
 	snprintf(info.name, PPS_MAX_NAME_LEN, "%s%d", drv->driver_name, index);
 	snprintf(info.path, PPS_MAX_NAME_LEN, "/dev/%s%d", drv->name, index);
-	info.mode = PPS_CAPTUREBOTH | \
-			PPS_OFFSETASSERT | PPS_OFFSETCLEAR | \
-			PPS_CANWAIT | PPS_TSFMT_TSPEC;
 
 	pps = pps_register_source(&info, PPS_CAPTUREBOTH | \
 				PPS_OFFSETASSERT | PPS_OFFSETCLEAR);

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

