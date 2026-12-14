Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271932;
	b=neCJ+QTVSxq1oEH9SxtaJX7LXapZT0c9maxWYw/OyKcupOVgRTy1vZGYkZBt6fCt8h2E
	 wxh0K2awLMtPHn1wz3R3+bKgZkIg5wWsudzik8nDoqHYThyfAQpHHW1Dp4dSgMZtba8uH
	 geaUHOLCvU8fAyxALFFPK6zGu2VDa1hgbnWXdQs4JezxRqrHVuNC3+Xf1ylbwC1fZ4zKZ
	 Swqox15N+NC0cS0ZwdYORQAZeaP4MSjhQjsUQZtlq6JpWARIEj6bClGZ/TGR7Hs6f0vM1
	 2udP9Ti+BlMebZtupqaFksYstiQDczZo3vkdISMFvFanyBnLi6dFFGoVd4ePXAhh3SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=1P7aaYrR6PfPOyQOAu4WgDuBDsx5D0aQqZRKQ7OzZnI=;
	b=LRZvIZAmSbxHTANXuGG5LDZj+BIbPYCO/La9rD76CZyVbV5D83YlbUTLdgQRzbB4McBq
	 REdLJoSrvFhrzfiVJVZ/Cd/GTzX3qzpahrlJvZxMwTUwEdLs+XcsIS+6jwpod5g+7qW2i
	 6E6b3tqmXIFvRb3HnZoCcleof5IdwhVkkqsTjpox9CImWLo/CDB8KjVedviLR6tv1mlTp
	 hpt3Ryk5I7GJEdpgfBsRpj3RKcrJOhwwQxharWT1hAe9udKhnfA8rfinSxb3n+YENBWvo
	 lpT9IKcMUlTE/IF9HumG3cH5/Vti8VNkw8tgFTBOX4olZFoKQRUHiTZ6HHUYbIPynOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MDd0sROP;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE38606A31F
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 18:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE38606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MDd0sROP
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4cc89e86e9eso5831069b6e.3
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 10:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797271931; x=1797876731; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1P7aaYrR6PfPOyQOAu4WgDuBDsx5D0aQqZRKQ7OzZnI=;
        b=MDd0sROPU/JyXi6bFzVj2jX1Bg9KCMjVbz/myJQ1bi4NSSTr2HCWIBnd5rKnfXPedA
         qkS19VA3Lj9/1rKGkdarFCJrBz/oGAeztRAEsIJnXbCgE6P2YYnTq4alDLbDmoHsCQp/
         FT6Xp0+YXQuTF+78MDJk6YIbFGxPLtXOUbcRZbY0vUEE0Js4iod3kmXzOFGYxzvIfax7
         ylJqQIlEMAc23T/tAb9AzzOsx2Foich/xLNUwTjMrIG6WzdsQ0/j8p6WUvQF5Y7VBFei
         a56qbTv1dKJyT1qMIcYb6gWx/98auoMbE93YDdjI4vPL/TOLblAKsx6c+LeAH7tufqse
         joCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271931; x=1797876731;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1P7aaYrR6PfPOyQOAu4WgDuBDsx5D0aQqZRKQ7OzZnI=;
        b=f574CIOsQ9BpZpm+GrwiDKIcZoounuSkjBcd88vea74UPGhdzaX8Y4YURs2uQHSwbO
         WawzuJKQqj4+EIaGFL+VKPfBLVs/BqL/1Rbjx0j60lQcpsob05U3Xh++yqjQ7jcPwGYO
         LYNsgyQGWrfD6ihCOP/5nagnpXL3dfnfiA10+JTvuvepwKYwXc7dZC4fNgmNne1lqU5H
         HEelMuIiu5Yrz6gYh+f6NoecxCu4GvOZDLHxkPFX5vFhkNijt4QleJ06B1/Fvt8n7l5T
         jzszhqnkB5cSUW+n/xK4rm3yEHuGsf/UrcameiIG7s2uIQqrebeLI+dxu9+RD6gGDkmM
         XHPw==
X-Forwarded-Encrypted: i=1; AL+hErGtiQn6hVgM6ZaDSWXNPn9vVyH3oE91KT4FSoWH8ikQ6j9S9w302Kv9EowooQPhA7qqOOO2@lists.linux.dev
X-Gm-Message-State: APuU4Z8l1X69Pk53lTB8SShiYCkaRxX/NHLFZ60KoYDxDa7WNdJxei9Q
	yAktrAKxlg4iQCk1oDeZh2UaFCP/2bqtpT0h7H4XK5ABLUG8BRYc8Z4ZuFDhYIJ05ygTmg7rf6w
	e5Ye9aPKtpA==
X-Received: from oijn3.prod.google.com ([2002:a05:6808:a03:b0:56e:1052:7268])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6809:2747:10b0:580:3907:6d20
 with SMTP id 5614622812f47-580390794efmr239431b6e.65.1797271930575; Mon, 14
 Dec 2026 10:12:10 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:01 -0800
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
Message-ID: <20261214181201.524090-1-irogers@google.com>
Subject: [PATCH] pinctrl: mlxbf3: Return pin number from static pin table in mlxbf3_get_group_pins()
From: Ian Rogers <irogers@google.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Asmaa Mnebhi <asmaa@nvidia.com>, llvm@lists.linux.dev, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

mlxbf3_get_group_pins() assigns `*pins = &selector;`, returning the
address of the pass-by-value parameter `selector` on the stack. Once
mlxbf3_get_group_pins() returns, pinctrl core callers (such as
pinctrl_get_group_pins(), pinmux_enable_setting(),
pinmux_disable_setting(), and debugfs) dereference a dangling stack
pointer.

Point `*pins` to `&mlxbf3_pins[selector].number` in the static
`mlxbf3_pins[]` table instead, which has static storage duration and
matches the `0..MLXBF3_MAX_GPIO_PINS - 1` group selectors reported by
mlxbf3_get_groups_count().

Fixes: d11f932808dc ("pinctrl: mlxbf3: Add pinctrl driver support")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by GCC 15.2 (-Wdangling-pointer=2) and Clang
(-Wlifetime-safety-dangling) on an x86_64 allyesconfig build; Gemini
helped audit the warning and draft the patch.

Reproduced in QEMU (x86_64) on an unmodified kernel with an ACPI SSDT
declaring MLNXBF34:00: before the patch, reading
/sys/kernel/debug/pinctrl/MLNXBF34:00-pinctrl-mlxbf3/pingroups read a
clobbered stack value as the pin number (1730178665), triggered
WARN_ON(!pname) in pinctrl_groups_show() (drivers/pinctrl/core.c:1843),
and failed with -EINVAL; after the patch, all 56 pin groups dump cleanly
with zero warnings (also verified under KASAN via a temporary KUnit test).

 drivers/pinctrl/pinctrl-mlxbf3.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/pinctrl-mlxbf3.c b/drivers/pinctrl/pinctrl-mlxbf3.c
index a58827488664..f112645049c4 100644
--- a/drivers/pinctrl/pinctrl-mlxbf3.c
+++ b/drivers/pinctrl/pinctrl-mlxbf3.c
@@ -138,7 +138,7 @@ static int mlxbf3_get_group_pins(struct pinctrl_dev *pctldev,
 				 unsigned int *num_pins)
 {
 	/* return the dummy group for a single pin */
-	*pins = &selector;
+	*pins = &mlxbf3_pins[selector].number;
 	*num_pins = 1;
 
 	return 0;
-- 
2.56.1.987.g2ec0ab4260-goog

