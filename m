Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374869;
	b=d9JYWBC/twPXq5uCmcVjFR2NGqcspiXQ6aVudhvcos6KjnorjCQiCEXfiUA8NaPzQEtz
	 R0PVm4WZftIj3JaDpn7/FWbgOXYGoRVgaN2Z835dGVAgGM05PnBiMTxHaNvYs3YHbSU6Y
	 hSERx1FseZo7+aYl4cKY1EU5zYAJRZOMnktxCFFefUrEgSDGRjw9g8sskGxZFAfPJWJKA
	 UAPr0ePVwrzCwRHV5APNbELI6W8HT9BfIvy1eolRlg4S71q6iUJio+eeDvUFezg4q3Z8k
	 G+q7bwZtmyRr2XFgxYe7c1QEe5wvJ8w7Bd6P457lm6mGg/U2Bdp2KTNBY9lZuczn80A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0XMBmNzg0XDAmPdJFcpHeq9cQ5EHgr83ndekxo3dV+Q=;
	b=OzV4nSzYrjmObeJgbk70qVsY25hbMEim5nlYPIc7kxlDlNCWOLQ5Zx642ILb0iQlrIgf
	 /Q47Xh7RcaI0E5gEKMJXTYn3bUo8P17ou2fqli+WZHCClFzsrM7syoV2w12mYirLYiL1m
	 fpzZDxJm+S0qRRhtQGTyZ7czuepNL+7Ph+/4IFM1il9oQVv0v6D6T5Kk78fUsrIfsxCzR
	 nP6tsT9NdDM5ryOahT5c8n1y7pj8BcY8rKbbWq76/wqZK0aD2f5frSf/G+EC134GAUhYV
	 eY0plxTdntvkMaTRRr4iPfIj9oMC7TYCu73M18CNAR3YsPLPls0g1adAHKRbFO1nkSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=JrKyevhJ;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04A2606A322
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 09:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A04A2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=JrKyevhJ
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso402556a91.3
        for <llvm@lists.linux.dev>; Fri, 04 Dec 2026 01:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374868; x=1796979668; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0XMBmNzg0XDAmPdJFcpHeq9cQ5EHgr83ndekxo3dV+Q=;
        b=JrKyevhJElPsI3AHJAdwwFq1o9gxIapix7RIdKQ496GiEkX3RgjRqV6//7mMKkw428
         cIrLzF6aykRrOBjXJ3cFoLwN1SdzPt0BITOpLH/CWKiEBsm4rVsCI0kvFsjWhpCemB4I
         gagoVn3omTh7aHtX9lozVin8a9lRu4AnnKJAczztjkk10AYZIDZ9nIiVwWGdD3lYhDsU
         /dFuXgurbtVEdDCUs0DJhPLrwmaBUfNKgl7qKLNUEsuKjO07BmrMCeFicK4lBR27sAzE
         v+HW8dnGD6SLcFF6cEyTo5vzK/IJajLhVEnTMg2vHYMmo6wPMHhqNR8JVIH8SSjFTnQC
         KRpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374868; x=1796979668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0XMBmNzg0XDAmPdJFcpHeq9cQ5EHgr83ndekxo3dV+Q=;
        b=TjYoatRA5kGev2/nYW1iNfwS9dR10XcUDyuPmCBipS28H1E8i6PfmVMlJLfF4OHo7/
         5fchdXtw7MQyhyui86NXn0sEYILMpaV2uRNHMUg/DDlAQ68uztm7AxulO9QW8U2C2HEs
         H1ToZCBztj1zZ/ohNjCfDt+cTqNYsohZIGHZnrjZ/EyA3tEQpezMF/vBKqPiTxzZW2cm
         6nX5YOv3H4N3inOL3h+kOWltDhPlUwnSM+vlv16EIUTixnhsMm7tPGgW0c2gSxEBVvwx
         uTpaePIAPC8yjGouNWtEwF4ieenTSy260RZDD+0ZXxSkxAPmwfwLV4ZPq0kLVArt7MVM
         wM6Q==
X-Forwarded-Encrypted: i=1; AL+hErGdqhwsbFyLvJZPrRc6p9M08HzGaKKMX4I4ukZBG90xbNi+ITctax0enlNW+sssJv9YnIyH@lists.linux.dev
X-Gm-Message-State: APuU4Z+zxluA4f7rmZSO1d/0AmPXXwWH3uuvrmku6tcXsEMTsQAjxeYb
	/GE+BEpG7m0f+LQElWgmO8KcUw/2kKguET/XW/4zH/Ey9mMN5RRMNSj9Oa1AJlfoNI4=
X-Gm-Gg: AZFdTZcNPBrf12vOi7BXfyN3we4v/cdqcdy6fr8OdMETNjUIaNRgp4HlHhSgM+i8xUx
	WPTl5GMBBrkY4NVDzjy0CKolgZUE/mezbamqKRvBfwPMz34F5QkjxlaXQxLX3Hsh5q/0HxKEJ00
	6v8ikMCJfXzNkLO7JjOGWMQhTq9J+Ms9Tj83jJ4kxzZXgrcQoDMCXYHZdL1TXHzbJShnhuPu3Jd
	WoX2+TMETOtfy4GeMjO5sSJA8xllEw0t81R4Bw2T0mceWdZE0aGgs0NM1nAVGfnTIP4HWnlgVB9
	U7rk8nwjMDpugI0lsfo0Wx3t0nIOujT5ZuRLWnp5JnWoRJ6vukSeWtIw3vbbysvt9IS6hVduxxI
	P9LPGEFAeVxlS3FcOjbQR9TDHaVjUrKWkLnqSR3LLiBpYOY6u6D7HtsEACL83wFIbDQCcVtk2i/
	rdzvvqcLRTPLJnq53hcMoUp7MwyN/iIdq14GSX0sBdjXwy/InCexocmiprZChKn0+nEYH05hZfm
	3S7HMIci0MKuuh11XP/dua6uSnxAlc9d7ItnlHoi0trJKl4njGjq3BXc7s4itZqVVevfNCq3GHW
	GxiiKw4hRH91wcrnG6USkq3ci0ju60Gfab2HWC4VjxJ7JT3krJEJVEWysbC77o9guxs=
X-Received: by 2002:a17:90b:3852:b0:3ac:7e3a:1033 with SMTP id 98e67ed59e1d1-3b5e06ef384mr1179884a91.59.1796374867285;
        Fri, 04 Dec 2026 01:01:07 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.00.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:01:06 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	oleg@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bjorn@kernel.org,
	pulehui@huawei.com,
	puranjay@kernel.org,
	broonie@kernel.org,
	cuiyunhui@bytedance.com,
	dave@stgolabs.net,
	david.laight.linux@gmail.com,
	jszhang@kernel.org,
	tglx@kernel.org,
	conor.dooley@microchip.com,
	thuth@redhat.com,
	ajones@ventanamicro.com,
	ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	debug@rivosinc.com,
	seanwascoding@gmail.com,
	andybnac@gmail.com,
	menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com,
	wangruikang@iscas.ac.cn,
	atishp@rivosinc.com,
	apatel@ventanamicro.com,
	arnd@arndb.de,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	morbo@google.com,
	justinstitt@google.com,
	qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v12 05/10] riscv: implement preemptible this_cpu void RMW operations
Date: Fri,  4 Dec 2026 16:58:53 +0800
Message-Id: <20261204085859.42277-6-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Apply the recoverable per-CPU address handling to addition and bitwise
AND/OR operations. Use the common RMW helpers through the void wrapper
to make the updates atomic against interrupt handlers without masking
local interrupts or disabling preemption.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index d46a32c78c5dc..6d0a11b49563f 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -223,6 +223,23 @@ PERCPU_RW_OPS("ld", "sd", 64)
 PERCPU_RW_OPS("lw", "sw", 32)
 #endif
 
+__PERCPU_AMO_OP_CASE(add, 32, .w, +)
+__PERCPU_AMO_OP_CASE(and, 32, .w, &)
+__PERCPU_AMO_OP_CASE(or, 32, .w, |)
+
+#ifdef CONFIG_64BIT
+__PERCPU_AMO_OP_CASE(add, 64, .d, +)
+__PERCPU_AMO_OP_CASE(and, 64, .d, &)
+__PERCPU_AMO_OP_CASE(or, 64, .d, |)
+#endif
+
+__PERCPU_8_16_OP_CASE(add, 8, .b, +)
+__PERCPU_8_16_OP_CASE(add, 16, .h, +)
+__PERCPU_8_16_OP_CASE(and, 8, .b, &)
+__PERCPU_8_16_OP_CASE(and, 16, .h, &)
+__PERCPU_8_16_OP_CASE(or, 8, .b, |)
+__PERCPU_8_16_OP_CASE(or, 16, .h, |)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -243,6 +260,27 @@ PERCPU_RW_OPS("lw", "sw", 32)
 	_pcp_wrap(__percpu_write_64, pcp, (__force unsigned long)(val))
 #endif
 
+#define this_cpu_add_1(pcp, val)	_pcp_wrap(__percpu_add_amo_case_8, pcp, val)
+#define this_cpu_add_2(pcp, val)	_pcp_wrap(__percpu_add_amo_case_16, pcp, val)
+#define this_cpu_add_4(pcp, val)	_pcp_wrap(__percpu_add_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_add_8(pcp, val)	_pcp_wrap(__percpu_add_amo_case_64, pcp, val)
+#endif
+
+#define this_cpu_and_1(pcp, val)	_pcp_wrap(__percpu_and_amo_case_8, pcp, val)
+#define this_cpu_and_2(pcp, val)	_pcp_wrap(__percpu_and_amo_case_16, pcp, val)
+#define this_cpu_and_4(pcp, val)	_pcp_wrap(__percpu_and_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_and_8(pcp, val)	_pcp_wrap(__percpu_and_amo_case_64, pcp, val)
+#endif
+
+#define this_cpu_or_1(pcp, val)		_pcp_wrap(__percpu_or_amo_case_8, pcp, val)
+#define this_cpu_or_2(pcp, val)		_pcp_wrap(__percpu_or_amo_case_16, pcp, val)
+#define this_cpu_or_4(pcp, val)		_pcp_wrap(__percpu_or_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_amo_case_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5

