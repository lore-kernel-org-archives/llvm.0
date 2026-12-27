Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798403028;
	b=WBxjBjXWqWQ9rpeZFG9X7PsBAJmF6TYgD22B5MverkTqkHlIte9DQ3t0CVJZ8/DDuB2h
	 M0O+Lhc4uPG6rbXJlLrzNamS5rdT3Wynsmd0jbtHqgKrR5ESzOZLCzsPopN2TxkeaGg1Y
	 tkQpc7iD/pcZHs51ZTcMzZMTGO4Qxnj36lLlseRtCfpFjBqkMl417iu/Uuw/g5R8epKX4
	 DFN/76AQgpec5dULxlNDj/LuUsevEToyhmv6pHnSxar903cRvnjTkfCqhjbKWp+Vo1QT6
	 GQQ8Jz41wf0mOcKsCjXmE7uiw0iOfmKoQNGU8fjoP1QBo1fS74kkQK3KHxHJMMympsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798403028;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WFzHsGzZIaaDFxtqgHv4YkM3NuC5VbDNzgIGtzUVP10=;
	b=gFebr0nygqnpS4Bp/09WnW++xRLGamyb/cYLZEF4Ladv+Eu8nD1wkqQZKtVVFAAuwgQl
	 ZSeoe7zsK31EQXw5uSbiZXKp83iMrb278n47R/LGS8ox/bQz8j+2EmfGujs/jk+UT/rF5
	 vrIrNA1EQvw8SqFAxgJmR/jx+i247XPj7SFQMNh28VzSgThUnBBCc6ris5cm9XGmLdm0G
	 jEQRC6fjRf8x4PM3njVDrgL6lG6b8rK5MBopaaxjQzz/ChNfCtOxTqi3Q/uvR9FR8page
	 DfNm3yg30bxG8T9oHtLVpCjjOLlYVO8hTTe4HEF812yyZQOcNfxuE7k1y7ES7AcYHAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H0/1xxCs";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9877E606A331;
	Sun, 27 Dec 2026 20:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0/1xxCs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798403028;
	b=Gpi1GkVPseYN8HT2DWCLFbdx3CGYwAFm/y5cr8kmpCkRZRG6hbmQFImVSv3nvQT3PqqU
	 worqL2gvG9gChnoL4qC/OAZmuxkpK6wdorLbw08wUeUevay6WyiA1LfFH4jp8lkqIGHoV
	 SEigDBR3LCUA09sDSKcWhJN3+gQMz2KO+ZEIEId6zvSB4y8MryvxUlcTXTRk6BYBU98s+
	 9aIGH3pHWp7uvtWduaXdzcAXkYKk93qsx3zYPtdS4jIKxJnaAh+kAQiNQc42n1TLMpRNg
	 Hvwq6B1vXAbsQYbqMEYd3AJ4rPOQuBII/TlMk4CooMpXY4Xh4WFFIYRd6aKzNDheITg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798403028;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WFzHsGzZIaaDFxtqgHv4YkM3NuC5VbDNzgIGtzUVP10=;
	b=Fsh4lOWIKXdLwlLR2kBA5mVvwHxQdOpSU3II5tAHwoj/khxUFUZDRmCwmOVBK8DUOM+C
	 ih0UPS4H9FnmhqLKjzcu9x1KjIQjAtwk+ctGXFSG2OfykCNZ3sGOwmpqbaH0G5jWvvHYP
	 oOfhtPvg9Gm0YBysQNCmfCdOTf4Xa55xvdIPEBTg3y+kDhQWsATKJONPnZJVMWeD/TUri
	 hPCM4RUGZ8Yjw5OFMC5lQBaDDvmTYSoEv78xwLH76Fgmsdw46JASBdG9h4VDqUBiX+roL
	 u5dUci2iOeHacFzKwXhia6b0SwwvlJQcLOCxgtjwEYJ8no+Jjip00JPuPo1MvhFvX3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 781111F000DB;
	Sun, 27 Dec 2026 20:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798403028;
	bh=WFzHsGzZIaaDFxtqgHv4YkM3NuC5VbDNzgIGtzUVP10=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H0/1xxCsKDTrAHfJvB6artVTmafmjHd37PihjFhXzxi46fpOvcc0970yyr7hpE9gO
	 SkGlYLIs9kIElKRwtIfTJvYfqBtj/V65qaXQjPpQQ3tctr7PKY9LEpARRGrXiM3W+I
	 Jfjz+jlsmtqVtr3+2XU9mSMnqK0UC5RibiZvi1fJrGrHnTycbdDyvFypJNXxk17hLG
	 Bk4TuEDVSjyRlnYFGLqUupWI0eaNgI3Bb+MCHpPLxmH1DtRTm2hBcIFBFOdrqAFGtB
	 +LR8WwEEJq36t2ulrTN31TFYE7r+V1R0+CIv1XqlQjHWz6s1VrbLJIhGOHpXSEzePz
	 Cn9Xu943hIrBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0457A581C0;
	Sun, 27 Dec 2026 20:23:47 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 13:23:45 -0700
Subject: [PATCH v2 2/3] dyndbg: move prefix buffer into noinline slow path
 for __dynamic_*_dbg()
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
Message-Id: <20261227-dd-rc0-v2-2-6bb93d685fe7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798403026; l=7494;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=hXCGj/5wVbZCn9DzBmY/R9HE2P89GTgX3orGORQUak8=;
 b=5F8MMqHw/RH4StI92xwQjfBWkffnB8YL5A4BF+zl2lvE+7FV6s9bte96LbXdeBo5+YXL3TSfD
 lgt13QAW+snATSp+6eJeUGPd2eBFHwD2h4CsvRoZpDBEnCEdL1ca9u6
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

On x86_64 with CONFIG_INIT_STACK_ALL_ZERO=y, moving char buf[PREFIX_SIZE]
out of the fast path into noinline slow-path helpers cuts stack frame
sizes on every enabled callsite:

  __dynamic_dev_dbg():     264 B -> 112 B (-152 B)
  __dynamic_netdev_dbg():  280 B -> 136 B (-144 B)

(__dynamic_ibdev_dbg() is unmeasured here; CONFIG_INFINIBAND=n in this
build config.  __dynamic_pr_debug() is further reduced in the following
commit.)

Merely dropping the explicit `= ""` initializer while keeping
char buf[PREFIX_SIZE] declared before the _DPRINTK_FLAGS_INCL_ANY check
still triggers -ftrivial-auto-var-init=zero (default under
CONFIG_INIT_STACK_ALL_ZERO=y on GCC 12+ and Clang), emitting the
128-byte stack zero-fill in all four __dynamic_*_dbg() functions.

Add static noinline __dynamic_*_dbg_prefix() helpers for pr_debug,
dev_dbg, netdev_dbg, and ibdev_dbg, keeping the 128-byte prefix buffer
strictly inside those slow paths.  NUL-terminate buf[0] at the start of
__dynamic_emit_prefix(), drop the now-unused dynamic_emit_prefix()
wrapper, and omit the leading empty prefix argument on the fast paths.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
v2:
- Move char buf[PREFIX_SIZE] into static noinline slow-path helpers for
  all four __dynamic_*_dbg() functions so CONFIG_INIT_STACK_ALL_ZERO=y
  no longer zero-initializes 128 bytes on every fast-path call (Sashiko
  v1 review).
- Drop the now-unused dynamic_emit_prefix() wrapper.
- Add x86_64 stack frame measurements.
---
 lib/dynamic_debug.c | 117 ++++++++++++++++++++++++++++++++++++----------------
 1 file changed, 81 insertions(+), 36 deletions(-)

diff --git a/lib/dynamic_debug.c b/lib/dynamic_debug.c
index 70600b460434..fab25b9ce7be 100644
--- a/lib/dynamic_debug.c
+++ b/lib/dynamic_debug.c
@@ -875,6 +875,8 @@ static char *__dynamic_emit_prefix(const struct _ddebug *desc, char *buf)
 	int pos_after_tid;
 	int pos = 0;
 
+	buf[0] = '\0';
+
 	if (desc->flags & _DPRINTK_FLAGS_INCL_TID) {
 		if (in_interrupt())
 			pos += snprintf(buf + pos, remaining(pos), "<intr> ");
@@ -903,33 +905,52 @@ static char *__dynamic_emit_prefix(const struct _ddebug *desc, char *buf)
 	return buf;
 }
 
-static inline char *dynamic_emit_prefix(struct _ddebug *desc, char *buf)
+static noinline void __dynamic_pr_debug_prefix(struct _ddebug *descriptor,
+					       const char *fmt, va_list *args)
 {
-	if (unlikely(desc->flags & _DPRINTK_FLAGS_INCL_ANY))
-		return __dynamic_emit_prefix(desc, buf);
-	return buf;
+	struct va_format vaf = {
+		.fmt = fmt,
+		.va = args,
+	};
+	char buf[PREFIX_SIZE];
+
+	printk(KERN_DEBUG "%s%pV",
+	       __dynamic_emit_prefix(descriptor, buf), &vaf);
 }
 
 void __dynamic_pr_debug(struct _ddebug *descriptor, const char *fmt, ...)
 {
 	va_list args;
 	struct va_format vaf;
-	char buf[PREFIX_SIZE] = "";
 
 	BUG_ON(!descriptor);
 	BUG_ON(!fmt);
 
 	va_start(args, fmt);
 
-	vaf.fmt = fmt;
-	vaf.va = &args;
-
-	printk(KERN_DEBUG "%s%pV", dynamic_emit_prefix(descriptor, buf), &vaf);
+	if (likely(!(descriptor->flags & _DPRINTK_FLAGS_INCL_ANY))) {
+		vaf.fmt = fmt;
+		vaf.va = &args;
+		printk(KERN_DEBUG "%pV", &vaf);
+	} else {
+		__dynamic_pr_debug_prefix(descriptor, fmt, &args);
+	}
 
 	va_end(args);
 }
 EXPORT_SYMBOL(__dynamic_pr_debug);
 
+static noinline void __dynamic_dev_dbg_prefix(struct _ddebug *descriptor,
+					      const struct device *dev,
+					      struct va_format *vaf)
+{
+	char buf[PREFIX_SIZE];
+
+	dev_printk_emit(LOGLEVEL_DEBUG, dev, "%s%s %s: %pV",
+			__dynamic_emit_prefix(descriptor, buf),
+			dev_driver_string(dev), dev_name(dev), vaf);
+}
+
 void __dynamic_dev_dbg(struct _ddebug *descriptor,
 		      const struct device *dev, const char *fmt, ...)
 {
@@ -944,16 +965,13 @@ void __dynamic_dev_dbg(struct _ddebug *descriptor,
 	vaf.fmt = fmt;
 	vaf.va = &args;
 
-	if (!dev) {
+	if (!dev)
 		printk(KERN_DEBUG "(NULL device *): %pV", &vaf);
-	} else {
-		char buf[PREFIX_SIZE] = "";
-
-		dev_printk_emit(LOGLEVEL_DEBUG, dev, "%s%s %s: %pV",
-				dynamic_emit_prefix(descriptor, buf),
-				dev_driver_string(dev), dev_name(dev),
-				&vaf);
-	}
+	else if (unlikely(descriptor->flags & _DPRINTK_FLAGS_INCL_ANY))
+		__dynamic_dev_dbg_prefix(descriptor, dev, &vaf);
+	else
+		dev_printk_emit(LOGLEVEL_DEBUG, dev, "%s %s: %pV",
+				dev_driver_string(dev), dev_name(dev), &vaf);
 
 	va_end(args);
 }
@@ -961,6 +979,20 @@ EXPORT_SYMBOL(__dynamic_dev_dbg);
 
 #ifdef CONFIG_NET
 
+static noinline void __dynamic_netdev_dbg_prefix(struct _ddebug *descriptor,
+						 const struct net_device *dev,
+						 struct va_format *vaf)
+{
+	char buf[PREFIX_SIZE];
+
+	dev_printk_emit(LOGLEVEL_DEBUG, dev->dev.parent,
+			"%s%s %s %s%s: %pV",
+			__dynamic_emit_prefix(descriptor, buf),
+			dev_driver_string(dev->dev.parent),
+			dev_name(dev->dev.parent),
+			netdev_name(dev), netdev_reg_state(dev), vaf);
+}
+
 void __dynamic_netdev_dbg(struct _ddebug *descriptor,
 			  const struct net_device *dev, const char *fmt, ...)
 {
@@ -976,15 +1008,15 @@ void __dynamic_netdev_dbg(struct _ddebug *descriptor,
 	vaf.va = &args;
 
 	if (dev && dev->dev.parent) {
-		char buf[PREFIX_SIZE] = "";
-
-		dev_printk_emit(LOGLEVEL_DEBUG, dev->dev.parent,
-				"%s%s %s %s%s: %pV",
-				dynamic_emit_prefix(descriptor, buf),
-				dev_driver_string(dev->dev.parent),
-				dev_name(dev->dev.parent),
-				netdev_name(dev), netdev_reg_state(dev),
-				&vaf);
+		if (unlikely(descriptor->flags & _DPRINTK_FLAGS_INCL_ANY))
+			__dynamic_netdev_dbg_prefix(descriptor, dev, &vaf);
+		else
+			dev_printk_emit(LOGLEVEL_DEBUG, dev->dev.parent,
+					"%s %s %s%s: %pV",
+					dev_driver_string(dev->dev.parent),
+					dev_name(dev->dev.parent),
+					netdev_name(dev),
+					netdev_reg_state(dev), &vaf);
 	} else if (dev) {
 		printk(KERN_DEBUG "%s%s: %pV", netdev_name(dev),
 		       netdev_reg_state(dev), &vaf);
@@ -1000,6 +1032,20 @@ EXPORT_SYMBOL(__dynamic_netdev_dbg);
 
 #if IS_ENABLED(CONFIG_INFINIBAND)
 
+static noinline void __dynamic_ibdev_dbg_prefix(struct _ddebug *descriptor,
+						const struct ib_device *ibdev,
+						struct va_format *vaf)
+{
+	char buf[PREFIX_SIZE];
+
+	dev_printk_emit(LOGLEVEL_DEBUG, ibdev->dev.parent,
+			"%s%s %s %s: %pV",
+			__dynamic_emit_prefix(descriptor, buf),
+			dev_driver_string(ibdev->dev.parent),
+			dev_name(ibdev->dev.parent),
+			dev_name(&ibdev->dev), vaf);
+}
+
 void __dynamic_ibdev_dbg(struct _ddebug *descriptor,
 			 const struct ib_device *ibdev, const char *fmt, ...)
 {
@@ -1012,15 +1058,14 @@ void __dynamic_ibdev_dbg(struct _ddebug *descriptor,
 	vaf.va = &args;
 
 	if (ibdev && ibdev->dev.parent) {
-		char buf[PREFIX_SIZE] = "";
-
-		dev_printk_emit(LOGLEVEL_DEBUG, ibdev->dev.parent,
-				"%s%s %s %s: %pV",
-				dynamic_emit_prefix(descriptor, buf),
-				dev_driver_string(ibdev->dev.parent),
-				dev_name(ibdev->dev.parent),
-				dev_name(&ibdev->dev),
-				&vaf);
+		if (unlikely(descriptor->flags & _DPRINTK_FLAGS_INCL_ANY))
+			__dynamic_ibdev_dbg_prefix(descriptor, ibdev, &vaf);
+		else
+			dev_printk_emit(LOGLEVEL_DEBUG, ibdev->dev.parent,
+					"%s %s %s: %pV",
+					dev_driver_string(ibdev->dev.parent),
+					dev_name(ibdev->dev.parent),
+					dev_name(&ibdev->dev), &vaf);
 	} else if (ibdev) {
 		printk(KERN_DEBUG "%s: %pV", dev_name(&ibdev->dev), &vaf);
 	} else {

-- 
2.56.1


