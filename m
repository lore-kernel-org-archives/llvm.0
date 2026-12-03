Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318299;
	b=rzLbfisZ9UX9YWNpkhG3+56syQm2OgGnGSC5ez2aLa1TOREneqHOyuZd0jXcOluQzZgE
	 Rhdbw00g/7Fj5SF7m6mqakwjKzFkq3s0tKH19B2AZb82UnHVa/MjKUwWfkKlqGpFp7pJO
	 wFxNJv7JrVMRcrYpHeQvwTH7wM2w2wDGrGa9WalMUGBw7vKWgln9oZGnvZ2X9go7AbVPV
	 Vt7trI+DHwmFysIm0z0jOqtE4kW/QQvpKm0KyooXyuMdse6VpBBQypBeHPj8xfuJdZvN7
	 ZN2RUfU1GmHlvKLNHu8NQTZQd7JHA0XeBaAxSsj8/p7fw67Q29nggyi+I8WU8EjMTgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=5jiY+7w60m+nGldehBo4g96lLI9D0jR7Z2fa4eOnF7k=;
	b=EfWfG1QpQnVuy0jMG5Utok6jU4ktZlN/fsC4D6MeNfnY5cB4Q/iF86WQyAP3+/OtP03u
	 9khiqxa04v9NQCgfLWgyxnMcfBWhNTSxbK8/hibkr7CKkyR98545udZWEslnKNKcSi+TS
	 VArfPvEixvFVUBBKo4esC36Eka/Tl4Nja7ep/7HjH4PTipHi37AnDH/SDSFajtTFvFFEj
	 Biq5sVPmt7NMIhvrEkzRZTXGpEwXY3zX+gkmy9hX9reQH2BqxIDWPI8h3bKcgNKVMnmjP
	 Fq97u2rJjoidxTAmbEyLQw75AvQzBZ4kDpw8mZF4biSTxRp0ZxEywt6Y6rh/xy79wAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CKGFZhpA;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5576606A337
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 17:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5576606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CKGFZhpA
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f27b91so3725c88.1
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 09:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318297; x=1796923097; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5jiY+7w60m+nGldehBo4g96lLI9D0jR7Z2fa4eOnF7k=;
        b=CKGFZhpAYSd8VUOkRoYmVAVUKfjiVnlp4eNDGS9wNLyZ5nUb4vnrAqqVc5TmbNyloU
         XNjrF/qXT+vhVzdZmmb+yVZHbi210kJm/ITaTs808oCUl8DAiRlEXCZO06PVBtJyziZU
         sCdfKxhFJQuG7J0+vc05AgU8rvMRe1HaEZ5qjXn5jW6R50se4S1g2pMfmpuy6jqnJxA9
         pvclVX6SnQA3eVAcSO7cOr6o85G4RkrmUUPsqm0rJy9u83JRaY0mFbYjx0lThTFg24Zl
         Ap4udGxnTgd4u2AYV2W4QLUu62SMdJvZWc2j0TEswu6vn+P39AqW/We6V7eDztIKXSqx
         zSHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318297; x=1796923097;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5jiY+7w60m+nGldehBo4g96lLI9D0jR7Z2fa4eOnF7k=;
        b=X6HmUfvfv3XKLq8JLZsAm3c3bEFRphkeiUJIgMcVio2AEVXa1qsu9EtZ3h9FJP1o8U
         8AEmSnfvqK/RmQcbkJO39KHWYuoyTia7ulEuoCibvxVMB46aZ9DU9ctr3xwT6Xzjpees
         hrzpCi/68DYguwWenLVP/g/rGsXT00L4rQtr43bSCbYvGQAhtg/0mMT8rndtemQrNeRI
         VCUx78veBtYpP86nheZQvY7BOGMTtFVBvzgIMUdSmAQQuvHFDQZJld2GVso5GwboTPQk
         p5CWoZs1HhtAZSnR8EUS/kRtlnx3J8vEZQnmW5L3JAfgLOhxTBFsge11st2TJ+ETwofm
         +kzw==
X-Forwarded-Encrypted: i=1; AL+hErFrM0d+E6uneGts6GpxRSdf0L6+db1y1wdYV4QE2uC0HmdWqcwZWaO6cpYw1FNhEBQUQMAl@lists.linux.dev
X-Gm-Message-State: APuU4Z9uh3UGmS55UeFHS9tIFQSTKMLgh68kbts8gswv7Km5dRAVROo8
	emH8Dgp44vua1hxtwfMueDK99iRXw+e+R6EWGbdhT+xeoZUyrQr0vxLrf0Y2oaFmCWCcbWIGx5P
	mDF1oU+7B9Q==
X-Received: from dldz8-n2.prod.google.com ([2002:a05:701b:4188:20b0:19b:2ad6:6374])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:e80a:b0:1b5:4b48:b9fb
 with SMTP id a92af1059eb24-1b5567c0ea6mr44789602c88.5.1796318295800; Thu, 03
 Dec 2026 09:18:15 -0800 (PST)
Date: Thu,  3 Dec 2026 09:17:29 -0800
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171729.442393-1-irogers@google.com>
Subject: [PATCH] tty: sysrq: Fix missing SYSRQ_ENABLE_DUMP mask on 'q' and 'd' keys
From: Ian Rogers <irogers@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-serial@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Both sysrq_show_timers_op ('q', show-all-timers) and sysrq_showlocks_op
('d', show-all-locks) are diagnostic dump operations, just like 'l',
'p', 't', 'w', 'm', and 'z', which all set SYSRQ_ENABLE_DUMP (0x8).

Because .enable_mask was omitted in sysrq_show_timers_op and
sysrq_showlocks_op, it defaulted to 0. When /proc/sys/kernel/sysrq is
configured with a bitmask (> 1) such as 0x8 (SYSRQ_ENABLE_DUMP),
sysrq_on_mask(0) evaluates (sysrq_enabled & 0) == 0, preventing 'q' and
'd' from working via SysRq key combinations unless all SysRq functions
are unconditionally enabled (sysrq == 1).

Found with Clang's require_explicit_initialization attribute on
struct sysrq_key_op.

Fixes: 88ad0bf68905 ("[PATCH] Add SysRq-Q to print timer_list debug info")
Fixes: de5097c2e73f ("[PATCH] mutex subsystem, more debugging code")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Note: Found using Clang's require_explicit_initialization attribute;
an AI coding assistant helped audit call sites, verify Fixes commits,
and draft the changelog.

 drivers/tty/sysrq.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/tty/sysrq.c b/drivers/tty/sysrq.c
index f4571d05b496..068fea418af5 100644
--- a/drivers/tty/sysrq.c
+++ b/drivers/tty/sysrq.c
@@ -195,6 +195,7 @@ static const struct sysrq_key_op sysrq_show_timers_op = {
 	.handler	= sysrq_handle_show_timers,
 	.help_msg	= "show-all-timers(q)",
 	.action_msg	= "Show clockevent devices & pending hrtimers (no others)",
+	.enable_mask	= SYSRQ_ENABLE_DUMP,
 };
 
 static void sysrq_handle_mountro(u8 key)
@@ -218,6 +219,7 @@ static const struct sysrq_key_op sysrq_showlocks_op = {
 	.handler	= sysrq_handle_showlocks,
 	.help_msg	= "show-all-locks(d)",
 	.action_msg	= "Show Locks Held",
+	.enable_mask	= SYSRQ_ENABLE_DUMP,
 };
 #else
 #define sysrq_showlocks_op (*(const struct sysrq_key_op *)NULL)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

