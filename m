Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170521;
	b=Yp4S9l4tadc4r8jaswGMxBR4oUHpYoWmNWHxjDK3PLF681UpC8iKUH9GBa/Z4e9ER5MZ
	 9muPMH/Q8xMNbtWXn3uv0k29sgx5IB+1+ZEBsznZsH6cRFRQtljZoH3WunaBJwslPStR4
	 WSQPnTM8i/hczvFE7FYqQqPARSS1Bpt4sCfNcSVYMKPirR9sFAg4cc7o3BXcim2nhFFUg
	 asJxTmWXGVweDP7cEfbWMUJS0AaOD7sgx2u6fsDhJwq0iFcIh31KtHRbZP5Vrhs4ruuEj
	 GROIzne/LYE73xyPUV0q8bHCl3nfssiU8+q85Tckjey49j25VrNrFttsiI9+cYRBR+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=9XDMtap+PBf5umOm+eVMSkLyfEGfGddJidGGFzaqWB4=;
	b=cdy4Pq01/Ma7pF/89UapAYYfTGanYY5opmGW8bSHSeaOjL1An18pkwcP/L8cWtao3Qnr
	 urTNTftfyg8pjwqCMqH71SQrIlE9tp7fn7o9pCmq/bPDc7vsnTguSqtLwGMmGYoptffQG
	 9pNMDXpqwbShaAWX534mEqdKm7az+2DpcKi9WOTgZAkeJh/Uo9sntCBcfGlfSw9UHvKDw
	 29JgZLvJshKH3QJn+JAnh+CwDPyea6qMpuRo9cCVthG0whcVjBmbn09AIRidJFYIGkQ/L
	 gQ7pZXktzmBkliV7FPrTAxyVu47psyH706nYHgC104FHzpMXwhDYpX7cbp4QpOW4zMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=auZt57GE;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04245606A327
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 00:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04245606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=auZt57GE
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so11760424eec.0
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 16:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170520; x=1796775320; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9XDMtap+PBf5umOm+eVMSkLyfEGfGddJidGGFzaqWB4=;
        b=auZt57GEOA4sMsVmxmpVioT3oLz9Rj1oajn/eMXKGlR6W21N+OMyDAbo4OSJ/wJTmW
         V1C6YJCj74EK/Sdjk3bO7Sim0yQyPrColvJRHJqLiWpAZRDBEXh9TjL6iGhCIq2+6kpA
         qaa5cWrpTL/ESCcuw7KOIjlmj2EHf2gPNK7oEsSSpCDM1vg9ooNsX2lxfBYz/A+cCjEy
         U6Pi/FBgv0V4vCicHOlAzTPup5OvZ0N6Te4NCI1veobRsan61oeMt1Jz0RO3LK2Xokx3
         3HVeii/wTPJRu7ZZmZAXp/+3sG9MoKP+LLxSvkM1iqK9F/f7FeV8Jab+gGf8KhYT+Cc6
         YfUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170520; x=1796775320;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9XDMtap+PBf5umOm+eVMSkLyfEGfGddJidGGFzaqWB4=;
        b=JSXTe12BIQGRukj6Tzdg5F6DCspugi0ck25ghM8uViBx/lo35ZcAE4VDvnKa5gSz9u
         DPFjaI4hVtkl6UBzm8TzloN5AdGPxgxkET7RnKPPLe+ozYHq+/XhCgiUIlVT5/eIPbmz
         DzuR/BYIxLzMo/Hgq8Pebs/v4ye0KdISt6aeafKKTUh7z7HysgdbH5Inj2vkpKn0HLty
         rvz3q64rK85S5X0oR5kJth19GVNciuu9cw56kDdRUeiLHLS5N0W4dM1FcEz3VdqkJlNK
         Zttboa9Bnw+4KZxxED/5mmS6zI4JFGFCKXLbY+lQUHFC+F0Za/qMRGZUNSmkMnBmA42l
         0/fQ==
X-Forwarded-Encrypted: i=1; AL+hErGRjJSzllrBAIfsz3OaNkqtpSJ1ATEag1Q9AcraXSEGABuLYTCyRFWZ1UXpKVuiRrXyFMZ+@lists.linux.dev
X-Gm-Message-State: APuU4Z/3dtxWjVqdYVgKAs0HBvidmHWPFYTATzTZyqo4KFVpa6HVWH7i
	WgAYj7F+ZSGp4SKUv2GOP2u8l9wotsfj4APyt0PfoTYESe383KlGpNjS8zzQKKs4uso6a6JRoud
	wvNvR+d7JiWi9fA==
X-Received: from dlar3.prod.google.com ([2002:a05:701b:21c3:b0:1b5:5c81:f3f7])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:4181:b0:14a:a6dc:9cbf with SMTP id a92af1059eb24-1b5568abf0bmr51221293c88.4.1796170519327;
 Tue, 01 Dec 2026 16:15:19 -0800 (PST)
Date: Tue,  1 Dec 2026 16:13:42 -0800
In-Reply-To: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001344.2721429-13-wusamuel@google.com>
Subject: [PATCH bpf-next v4 01/10] Documentation: ioctl-number: Add
 PROCFS_IOCTL_MAGIC range 0x10-0x11
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>
Cc: david.laight.linux@gmail.com, akpm@linux-foundation.org, pmladek@suse.com, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

PAGEMAP_SCAN (0x10) and PROCMAP_QUERY (0x11) use PROCFS_IOCTL_MAGIC.
ext4 uses the same numbers on other files, so mark the row as a
conflict.

Suggested-by: Randy Dunlap <rdunlap@infradead.org>
Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 Documentation/userspace-api/ioctl/ioctl-number.rst | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
index dbe462040999..fbc3537fc9ee 100644
--- a/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -248,6 +248,7 @@ Code  Seq#    Include File                                             Comments
 'f'   00-0F  fs/ext4/ext4.h                                            conflict!
 'f'   00-0F  linux/fs.h                                                conflict!
 'f'   00-0F  fs/ocfs2/ocfs2_fs.h                                       conflict!
+'f'   10-11  linux/fs.h                                                conflict! procfs ioctls (PROCFS_IOCTL_MAGIC)
 'f'   13-27  linux/fscrypt.h
 'f'   81-8F  linux/fsverity.h
 'g'   00-0F  linux/usb/gadgetfs.h
-- 
2.56.1.911.g883d8bcb20-goog

