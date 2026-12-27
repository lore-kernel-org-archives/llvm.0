Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798403028;
	b=mDqlYs8YNFyoInsB2xDyl/cRubuSyR4Z09FEC+cg1ond1H1xIqxuwAREdhYULzkjnOd6
	 DiTa+AATV6Ib9d8aQTBo8coAYWJ8LsND9pKBdUQLmo7Yv26OpNVa0CHJVYF+MIKOyzK0L
	 f8R+e/vli0SguzNMivqOvYQgIe1rNnlesB/a7mN4QEjhqj7Jv1QIvfR53NTzuF+JsyFMl
	 U1IO54uhPRB1eniQNsghjOBJTd5KFYkTVowNDCqSGX93DyfX3jiX6sX78il+aC//DFvBH
	 mezuwKr1eNAv93f9zARiA/rv4ay7tb1EZDOrpKncFM9kGkuFumJfkkoxj6RlEZxfGRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798403028;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LuWr5UmdSuTDcMi02RpYGD48XB8McQwknfa9wqU/6JY=;
	b=Pv2TdwP8IeqcsOK0CHp7QKbLCj+8kdmfy1htwtz8SKzRWNGZT2vYqjnOMqtGDYCKyZP7
	 2iSi4Ae6EemWGQx0wDRki40L5sOp9r95RJFMUMlfsjkXNNXlTgieBFr4A4LOS1s5h6jQS
	 bRQf59AwE1uW1U4syp6LCMYl3qf6doRG/cvm+8pLSN1MaJTKhvO7IqFTbnsY/BP9Y/EQC
	 aloV6u/QmnZCc2/LkEhW839tqDEIx+BiwKO8YtEmSHy6QkgxBdnP7R5lTYYXSQcXQqdXw
	 k28qJq6lHOQvAv6O1mK6yW/TVGD9hg6x3/YjojvQfXF1Xoj0kRxGYWKHCqzG8JXUMTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LPwfnMxL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C6E606A322;
	Sun, 27 Dec 2026 20:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LPwfnMxL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798403027;
	b=j9sbsDO7icC20hghakw5UeltnSMEoEjU8y7ml1MEsQKcezsXdT4X+aT2BX3qcquYVTU5
	 SSeUc715xeFhwyDcYfOnyFOnFfHmbsOCp+uFtlakTH71cN6BhGi8NIDL97HCBkUusOr+/
	 boQAeK/disG8OXR9/YST71OmKK1ikcPQzFdBhArF+I1mYA+PEey5E+olMJj2IpgY8pT4Z
	 FVSC5PvzDZpNqO995meWJOyVMzRiZzd3yYMHXd4yRn73uP7dendT5hc75cz9KJ1jOpXXT
	 /XXAdwus6ijNBMbfjU/AqIG+pIcDspkHVjqThsSMAdpwYyG0Sr8z2HxNHcP3BcLCFRw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798403027;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LuWr5UmdSuTDcMi02RpYGD48XB8McQwknfa9wqU/6JY=;
	b=o2EkjHu8kCEQCHN92X6jSteBzUXbRco6xy5sdVRZZkCvDhFMTZo9zKBSU0LbfKBH9w48
	 3qQJJzVZstfkzWPnekbX6nNVZd76FgTYFj1Tpr/m/i9NTkvQWmAGhv59eL2UJwoasVigq
	 L049lIj97JTgGMUEucDnx5Goac0IGFeGrtC0gZF6MAqQiJyOd/NIgFr2qDxmwSpQ3QAMy
	 95uoshe843uTpu9ZL13BFtONyTVOiF7RhqO/kbYiGoPx6vimqeVr0c1N4NDFlr1ze1La6
	 iCFPFu1IMBTRnzEErAzBrnp8ckfULgWJPw9/J0RxUPfC4xVeIoDjblAEgoaM2UfQOeg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3897D1F000DA;
	Sun, 27 Dec 2026 20:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798403027;
	bh=LuWr5UmdSuTDcMi02RpYGD48XB8McQwknfa9wqU/6JY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LPwfnMxLL4mAKmmYCAOJCjobrEycEmw9iOLNssokaeN4xwAWbmWGm85Xa8x2BWg7K
	 c7LIZV8UE+BNuihF+Y4PQAIeAs/CMFcH/CxmzaIaDoXXss1EyxK88QYJXRJ3tLTga8
	 /d4yiNp0eioprAsVc5oS+CeEfnuTI5Mxa4ZVRynZMEzMZFuF6Eucuwrw4tb2leiX0q
	 gRG2AEPkpSnp1xxw/sa/eoH0gxa5T4kEafwLNssWFdUZdvEz0EA0UdbZFLHO3uqvLG
	 NJO7ediJTyHxdNjhdfLluYchezeGtMaWOqhh7vnCX14TBvTiFOp7r2wcvrUgBEmsjC
	 /Sy5oGt5jKYRg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B8D8A581A3;
	Sun, 27 Dec 2026 20:23:46 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 13:23:44 -0700
Subject: [PATCH v2 1/3] dyndbg: avoid passing RO string literal to
 ddebug_exec_queries()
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
Message-Id: <20261227-dd-rc0-v2-1-6bb93d685fe7@gmail.com>
References: <20261227-dd-rc0-v2-0-6bb93d685fe7@gmail.com>
In-Reply-To: <20261227-dd-rc0-v2-0-6bb93d685fe7@gmail.com>
To: Jason Baron <jbaron@akamai.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: Petr Mladek <pmladek@suse.com>, John Ogness <john.ogness@linutronix.de>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Sergey Senozhatsky <senozhatsky@chromium.org>, 
 Jason Wessel <jason.wessel@windriver.com>, 
 Daniel Thompson <danielt@kernel.org>, 
 Douglas Anderson <dianders@chromium.org>, printk@lists.linux.dev, 
 kgdb-bugreport@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
 llvm@lists.linux.dev, Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798403026; l=1417;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=mCSLAJMsd7N9xHUkktEwsi1lKP21eMfcCfndtuL9Tq0=;
 b=KLVL7Zu7ehWswt7hUxJAmkWykRt6dxNnC8L0DHnj8CLccsXjgXpIc6Cg/9ZTxK7pXuFROXHAo
 khl5za1CvGeD6oLF8F2ghdkyp2/eQ4esgVpT3F7a73D+Xme6oij1kW8
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

ddebug_dyndbg_param_cb() passes the RO string literal "+p" to
ddebug_exec_queries(), which takes a mutable char * and NUL-terminates
query delimiters and tokens in place.  While "+p" happens not to be
written today because it contains no ';', '\n', or key=val tokens,
passing a string literal to a mutating parser API is fragile.

Pass a local mutable char dflt_flags[] = "+p" instead.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 lib/dynamic_debug.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/dynamic_debug.c b/lib/dynamic_debug.c
index c13ad55b80a9..70600b460434 100644
--- a/lib/dynamic_debug.c
+++ b/lib/dynamic_debug.c
@@ -1328,8 +1328,9 @@ static int ddebug_add_module(struct _ddebug_info *di, const char *modname)
 
 /* helper for ddebug_dyndbg_(boot|module)_param_cb */
 static int ddebug_dyndbg_param_cb(char *param, char *val,
-				const char *modname, int on_err)
+				  const char *modname, int on_err)
 {
+	char dflt_flags[] = "+p";
 	char *sep;
 
 	sep = strchr(param, '.');
@@ -1342,7 +1343,7 @@ static int ddebug_dyndbg_param_cb(char *param, char *val,
 	if (strcmp(param, "dyndbg"))
 		return on_err; /* determined by caller */
 
-	ddebug_exec_queries((val ? val : "+p"), modname);
+	ddebug_exec_queries((val ? val : dflt_flags), modname);
 
 	return 0; /* query failure shouldn't stop module load */
 }

-- 
2.56.1


