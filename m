Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618582;
	b=rIUbpRZw9XF7NxLrTjrL6+TRMw6rGo1BEZYrqlgm7e8OXQGsdaTpSc2bp1aLVDgijlFN
	 9IZsrV+mHzidZ1dYw4xQJvnVKuTqZTWA/5Yj++TQytBD9L/o4VclnckTyi1VOfxUB/vHh
	 IBzN7WO4V7w4icNGJ3fOX8bYxf9jAWYn58b6orP4epTMIdcaUdgetSGgXnwEQ9MZxuSsV
	 9kGg68tmwh/XNRIJFEdderVraQzsBf+YPVZwcW7qzj6dm4Uu8JTui+HAK9z1aSYBOmb/g
	 i/HSkvPENa3vVLUjQFCr5cugL7YWebMKtu7pW4v3REDObXAuHZ3ODaiaj4iEsniP91Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618582;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=dRhXxxdJADV5F3ldwlDbVdIhGeBllfJJOjxTAFOTlY8=;
	b=OIV3FQB24uj7Qvot0n2oSO/YsM7owZ9kg7xC/FvnitIhmdvYrw1Zda7c1pouIawbiH/7
	 nc5rsMOwxGzoS3bpwQRygiTLEJ0gLvwDrUTRgiiUAC8VyEPkJ7jLoi0Ne5SdXenLB1OQT
	 iGjV8kGVYRWDek9j+/rOveV/Xn7EYmwRNztbHpzf+suCclqn5avDIO7yq6bRBMNFVqFp5
	 OwM8TnyYdP5ecS0OF0uzRA746EZmhweBJfFxWJj9TV8po0tD+0HJ4nPzH40VVPO7i5qnT
	 /Uh0doWWTtRlzpFzpal0Mw1eoVp9KV56X8jS8gOFoe5ziyzYv2Ul4OAwsbaKO+n+7fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nI7PFH6W;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4026F606A332
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 18:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4026F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nI7PFH6W
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 01D611A1B38;
	Fri, 18 Dec 2026 18:29:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C1D016044E;
	Fri, 18 Dec 2026 18:29:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 325B1103C1ACF;
	Fri, 18 Dec 2026 19:29:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797618574; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=dRhXxxdJADV5F3ldwlDbVdIhGeBllfJJOjxTAFOTlY8=;
	b=nI7PFH6WVaWgB+mASCFFZdOA6wusi+ViGrcR8o7LJPU3sI+6fuSJtSQedjVeCNr1EXCz/Y
	yQ5zLLq0/txoWUjXNLglekPpW5XuvE6g3bri6/g+S4nr0anGXy0KR783nYHpr5MxizcdTj
	Umc+GzzLmRpzBMMmuoqRZuiyq7fuD3zZiVyktCqL/rBPh63Y/bJus+KSNLTN8eVfH8gvud
	c85V/ZQ5s41BE3UAXYUqch1I9JgXZJcdKdwGY5yBGllLoaC1oXXJn9ehcxBdNaqYCHfeJ8
	uFPiTvXMiSja5yvA9MCHKuYo4WnMdJEYkZnzF60XAQv+OIGpaHmplH23TzzkdQ==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:27:59 +0100
Subject: [PATCH v8 10/42] list: Pass const pointer to list_count_node
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-10-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
In-Reply-To: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
To: Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Lucas De Marchi <demarchi@kernel.org>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Kory Maincent <kory.maincent@bootlin.com>, sebastian.wick@redhat.com, 
 victoria@system76.com, thomas.petazzoni@bootlin.com, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, markyacoub@google.com, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=736;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=p0X5HOV0pVegTPSMZ87ck1Idzxjpxrc8Mt5hz6dAJK4=;
 b=kA0DAAgBIK0uxlsQLOIByyZiAGslezah7ZhcReTm0E2ieDyfz6x8+IE0rQgU2c4oBJEa3SuMk
 4kCTwQAAQgAORYhBE+PuD++eDwxDFBZBCCtLsZbECziBQJrJXs2GxSAAAAAAAQADm1hbnUyLDIu
 NSsxLjEyLDIsMgAKCRAgrS7GWxAs4v3wEADJih+i79O4cQ4c4SZFyFTnalFihpixgTMU4v7u/zI
 KSENqKG23oLE8Hi9U+mcYmRRJfToJLAfLExRcuYDO38R2q+jdf+jky+J6d4RF6l/KbXv42anqAC
 y04D5OX15FaRyqu6l8QjZmMu2xBf94DGKQlBYSy61uk74eIMKlpGSCbGkiIaGm0B8T+m5pRrwRg
 qkMOxeivGut2jzLNaBgsFsZ9jCCorWLaaCklypXDr3igCpvL1r+50A7FN9TD6sZ5JVfP8jqMpp2
 EQbN8+o6rUHRsYer6fPzCNgbih7RIYhM5jSp5rC9AvpLUWnl8eJbOvommF14jslkWVsLQONl2lh
 nXwyzOoG9N/SbM/2tS9U/ocUjFr/5g+O+hbljNTKWm9AszN1e7/rkzblDgZnixlqxfzs2cnBQG9
 qUJWIRErwcbQUya5Rihg5Jk4eTLi3Ojc9ItafhJ09bZDZOqTAOFVNg6aLRSaFQwZrw7xUBDn6iS
 JEeJb6H+LXje9qm83ei2YrtcyrZrJNo+dZ7Zc1r9vpvIYlH5NXJ9LcGTbFAn410944Hxboaj2UF
 GH5tL+7xiHkYzKv+ASmqjzE+US27n2wFGAsVJxcqnpUQJRHL4gRYrcNjhXoyLKoLNpdo4jFvEZf
 doy+9ZCA2kYGoRuJCkoo+pkTTBxKKaXJvb8o0l/l6nA==
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3

There is no need for a non-const pointer in this function.

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 include/linux/list.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/list.h b/include/linux/list.h
index e3753695e76c..8448d34b6242 100644
--- a/include/linux/list.h
+++ b/include/linux/list.h
@@ -805,7 +805,7 @@ static inline void list_splice_tail_init(struct list_head *list,
  * list_count_nodes - count nodes in the list
  * @head:	the head for your list.
  */
-static inline size_t list_count_nodes(struct list_head *head)
+static inline size_t list_count_nodes(const struct list_head *head)
 {
 	struct list_head *pos;
 	size_t count = 0;

-- 
2.56.0

