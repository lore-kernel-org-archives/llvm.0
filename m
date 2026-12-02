Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170552;
	b=UHKLe2/b7OG7SiRFCcf4Y6iFX/H292aO+xXnDbkf6va/EcKVM1FxNNMd8bOkQEPsxNLj
	 7qrWcas2nRwUpruYLMrA21irR1f0oQqMB9FbawoY3RZWWCVt/tC0pf0ovEDXdPaVthMb1
	 lj8dSIQ2zYP6bBrNLo8cQ/6fFUwg9zTuNFN9ib4y6SHu0IKNl4EFz7G528e/sKE4BNyZl
	 74N/oU7EzgKC10CsBDZlIC6HaOeaNS7652+EI4/niBnCmcjrk7xRiewqLF6zz31oiH/MQ
	 5rlkQQIASC7KCkSJyN0qsUO7K2meZWlCqCfYK2tYR/SjoUzAvYyRsUzWrNPWdMp74Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=edz+Do09U8abd451WrrGqkK9cEWm8Wuj8wEhZ+4u9zA=;
	b=scO+tBRd38cx832EOe1+NlHzPm8VCW7mfWdxNLMTvvfWoxrJO7EPlN905+1sTvBRqN2y
	 8DF5gLIWaLl7dfVN64ZWAfOTwEjKrLc9Ew9ydMRZwkds7PCD4ii15vodQ3wC7ytelix1M
	 vbKktEO2Edg04krcQ/RH3ijSMZRIOHX26xEOW7ecCRFwIWLEHq6YuYByLf5tvPFNTHXik
	 Y14iXP7nBVzixL5Q5IMrn64k2csFvlJek/+6W3zwxvzDuu/Xx8aE/mlUefeETA5jrgPPG
	 KfS60wG6wkDpZzfonzlo34T48MEpOgr/l9HTN6Z9z7rPQvs3xxofdyUyMTYDUEM2guw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UAuQnxf8;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C72606A327
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 00:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81C72606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UAuQnxf8
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a0f79047so13770107eec.1
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 16:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170552; x=1796775352; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edz+Do09U8abd451WrrGqkK9cEWm8Wuj8wEhZ+4u9zA=;
        b=UAuQnxf8sQ0vFlyM7Ig7lj/gJZ8Qhl5ocJOo0EddFhEzUurPKr/KNIncixogEexDx8
         hfwGUFKuRlNFEsmvQKxZloIvITeovBHG7rviqBOGZz8ePw1lqKuVsyiq3ffBQrAIptrm
         4UNFmIOgKU+k4iV5ed/E5OFSi6lR9JcuSwm3PaC8AV3E8qUL+v8Rfv4NRaEwXaAiE/hq
         tGvxWdtd2lrtPMxpcjPFTkBR3KSX6Gk1f1XIRyIGxgttA7aQbnb2UIUSWSSUuQNawLFH
         0EQMzMPRNVBHW0fjQuPLOoeuhXfh5dXCQuSgAUDtCbv9FN8N/sXekERcuW614NsK4s/t
         LdfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170552; x=1796775352;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=edz+Do09U8abd451WrrGqkK9cEWm8Wuj8wEhZ+4u9zA=;
        b=DnSysmwb7/O0ZMbPNK5JE1NCsexOFdvWitSIaBzy70QclkokE2dEIBXIW8U7l1yZv/
         JohiLcrciKU57CkxxQEjbWoyoZ0XeYYtGjdvtJqhYtpuMYA6aijmwIHEYSrLG5Dce4wl
         bN1Rnmw/vFks52qFNiJRbQkl7MxJ6sOMFovS4GyJVjy7OdAgnhcDnVvgxPyvRIog2KX+
         5rm3ujr4+BuFSSDRmF/QOSnbPWHI1BcOcC83CS60GdAmWDiUp4/B7Asgr06weqYj5m7b
         sRV34PZznHc+BJOw55gbUeIWAybqL99AeJ8Tk4xKhHCPp6zyzOGUFW7Ss6lvJ7UPgjBT
         c/5g==
X-Forwarded-Encrypted: i=1; AL+hErEjeJ9O7kb6BnHIIEBgkb3NPnjsliCn9gS+4J43+3KWVIfQcQGBwssq3k4g9EpXOXlBJK+A@lists.linux.dev
X-Gm-Message-State: APuU4Z+yPRMHovWQ457cNW7Jd7qRfjI7Vw4F58042cEqgMp1M0bJZoa0
	U9m2XYI+e1S7EByenXJHngIjU3llsNjFkjNYbpaRc+WddpthRnMFWNIpUJ7pl5+JKy1xToqqjUt
	eiEAi8YoKbwGk+A==
X-Received: from dycnr5-n1.prod.google.com ([2002:a05:7300:e9c5:10b0:386:cb22:2e5e])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:8816:b0:385:5b47:8aad with SMTP id 5a478bee46e88-38570451daemr40037410eec.19.1796170551171;
 Tue, 01 Dec 2026 16:15:51 -0800 (PST)
Date: Tue,  1 Dec 2026 16:13:47 -0800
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
Message-ID: <20261202001344.2721429-18-wusamuel@google.com>
Subject: [PATCH bpf-next v4 06/10] docs/procfs: Document KALLSYMS_QUERY_*
 ioctls on /proc/kallsyms
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: david.laight.linux@gmail.com, akpm@linux-foundation.org, pmladek@suse.com, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Add kallsyms to the /proc file table, and a short section that refers to
the KALLSYMS_QUERY_* definitions in include/uapi/linux/fs.h.

Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 Documentation/filesystems/proc.rst | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index fa7a468e8edf..442aae9ebd9e 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -761,6 +761,7 @@ files are there, and which are missing.
  ioports      I/O port usage
  irq 	      Masks for irq to cpu affinity			(2.4)(smp?)
  isapnp       ISA PnP (Plug&Play) Info				(2.4)
+ kallsyms     All kernel symbols (see text)
  kcore        Kernel core image (can be ELF or A.OUT(deprecated in 2.4))
  kmsg         Kernel messages
  ksyms        Kernel symbol table
@@ -1368,6 +1369,14 @@ Provides counts of softirq handlers serviced since boot time, for each CPU.
     HRTIMER:         0          0          0          0
 	RCU:      1678       1769       2178       2250
 
+kallsyms
+~~~~~~~~
+
+Lists the kernel symbols of vmlinux, loaded modules, and dynamic sources such
+as BPF JIT images. The ``KALLSYMS_QUERY_BY_NAME`` and ``KALLSYMS_QUERY_BY_ADDR``
+ioctls find one symbol by name or by address without parsing the text. See
+``include/uapi/linux/fs.h`` for their structs and errors.
+
 1.3 Networking info in /proc/net
 --------------------------------
 
-- 
2.56.1.911.g883d8bcb20-goog

