Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796301950;
	b=Pd0iLkOiXaCUexlxtS0157SOEwNakQ+SB9Rnq8Bvm7+1ShlaIE8CV3FzWiY1N+yF8I0O
	 khOggnEW3+cKZEtka8b6R6eAo+eZypC+Pkg8Vf4fYNdiQ+NLLcggI+aNAaZ6katMOt/vj
	 GiLymscBl+ezhcq2wJB/ar07XCGuHS2JPFxpo8DnXV2vK1WXs9ECZSx07NlOgEP3YrkoS
	 VdxzuSc0lp4e88oZu4wV1MCT7Ncrnnq1NhvljuJuXRQWZBvOCSFRhTdOw5eAEqIRxliVP
	 eFfbpQq7XzvOOO9JO1euvUJcl27uO1lMmOP1wIwMSFi16dLgb6YBHSbqZpmiY/bv39Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
	b=HExybv8RQIbvqxNCMg3UF3CCBn+isHlONxFnz8u0zkOGSwDzF2HxI6V1DlwUVDR7ejKp
	 +KJCj5ZZDiZrDR81+z28U+fWxWTRtz466d9hsLaA3XDmm5328DanWER0jfsOi8PUIbCd8
	 DL+oi8LoFBMnKBTBOiqqKI2ay6hflgdc6lHQ3dJHZj0GdH09u48S8otbTcyaeVasvsmVu
	 Yc4iSQfCYAHjwaeJJdM6KhSQF6tASg5hEsGkGEqz3dvu0/nKDx9ztJKsvhU8kpgazsuB9
	 G+HJS/AU4kxyOI5xZ8vPJcglmzwQUzMNB4/OBOQg+CMyYKWvfN9PvJ7auuvQOcfRScA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=X5i291CK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBCD606A32D
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 12:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FBCD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=X5i291CK
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-862b3938d98so6910640a34.3
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 04:45:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796301948; cv=none;
        d=google.com; s=arc-20260327;
        b=pLcYsftQZwVMO3ooEm2z9JobXoafsj2p9/CDMiUgP0BJehVNSoAN+sKF67sS41AWg2
         TTIo/iSjqwf3+p7rynn+Q+pWUti/bOAVFS5Ve88fbrc0iakB2Ln/JjjYGtUDpGsQ04Ri
         kvl3Jkge9L3J+rPuRfReWnGgmLMJbf4vsruMQ2gqLKZ8nSp8uxoOLlwcsqnLkbJtmhyV
         BxMkQeB7HxDBUHpSrlrMbJVApGEAWPboCk2d441WpHQkas/PaurN3Ug8LOpOYxCSGukL
         zciErBrSDBYmwSOCFvbbszrZUeXG4u5PDSJfy0IogcoHwjB/9c3COV6kSP5JY4Ulzxxu
         tG0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
        fh=0+NVDN5rlwVL/f26s65LAuEcckhjo8cQ9g2bzkS3Nc0=;
        b=UJmDEFInu8XzlXYUFNxfAJ6sDhlgpJVkj3uc4t+qVdKqLRIu7R2DbXLl8z0hbcl6Ay
         UyJ4j28sDwfWJtqMAKSuD96SHIetcZ0UmycApuqraJeeRoKMLK1zFM26abiwqDvlxrep
         zEc8kBIgtNUkHZ1NmRcSTfS5UUQoHh+wson4J3tNngOqFosro9QiZNn4XoZchZcTbSOn
         3gaQwGL94CztYIO0N7pHv3dqQ/ePCmJHetMgs1T4ia6fcdYxfIL6G7YVpE4YxORzAbmD
         NKEuNh9uS96vinCP8rXWNPHAsq/oqhSa21wmXQ4i341ukPrw9M8hHd94ENuHOqZ8Y9DX
         Wuhg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301948; x=1796906748; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
        b=X5i291CKtk085heGCYFub4b63TwXcVTUM+/Z84iIhAQdl9P6Brt36K5b6WQWS5Jriu
         m4GIV+HYS0vmUHysqUP2LunFLaishk/Ejca3IRrfBlHtL6Vo1QiCBPDkAjOMH/G9/D4u
         J7i7tfWbrjd/bluC0ppCopbxxiWBtIGjGmTUkkEecTq7Ntn1EVIlegItGVlTzjeaheZM
         3RxjO8WAuLbL1IMwkhVx18Q3viTgOvzYVBNWrQspFllpO/iNE1OSuHiugoY4LZUWAAmJ
         XTVaf/bIvo6r2uXKfqH+h2OfH7+CEjgJXxOd7+EZbx0iNAX4sgkU6AyDoSk80mEIk6RX
         UZaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301948; x=1796906748;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
        b=w5Zp4e0ZwMZ1yEoWTcN0TEboT52vTi9IMaTJ+ls3m9bupA5cwCT0lUyL93JTisuUdl
         ZNH0YfIUxHp6Hxs6sVFIKvjeBsI5jS5Wop86aVwDhwXsEyCfTbjXh/Pz02xk14TUUmO5
         t1K94/NefWWSWHXDMmpdUXTETBYuocIdH3x7i90dpn+qrB7ioJ8jePKAKGPq5Kckyg5I
         oGVKmYyAU1pPXOuPqO6Ss4G3TihMX0OoibdjQxFhkdpr0qx/oxm4oqgPJckrOqVDWUGK
         RbgxpVGAZei+tKylXlbq+xHx+7XLlucJJBKlK9ms0cw6Y3WFwQ1GcLYfl7Rhs+r1Abjp
         ReQQ==
X-Forwarded-Encrypted: i=1; AL+hErEtk56UI9l7X1s4XWdYmJaqNXjaqbGLHadokkY8tysedibBktP59nXfMiuGlT2q2LecD5A7@lists.linux.dev
X-Gm-Message-State: APuU4Z8FC37XUedywThuOVdBHBbW/K87or3kAV/qcoiKbQ71TczwCQ+l
	/2+x5p18ETERtl+7y5N4jyNnJi1QWyqMVtKuGtMfvTn8cdByMd35CPb3S1rhat0kZ3hbo60cAh/
	fZlaLt2xdILLX+vQYdg14+l95C5A4WDENMAAQcrGXHQ==
X-Gm-Gg: AZFdTZdiss+fV7QgJq5RjdYynmy0xE9oucENMIu/WUHkbykq9V+wTQ0Uwu2aWcyGprB
	TPMaCMG3Dld2qaJfbiZlDbSoiwxwPhxcyvXKf1xteFarPlgUklQ6MIJ+U4bfwdKRyK2FfDNwUa4
	RDdq5EK3sBtNId99kd+DImwKlp143EVGW7aGL23muDmFAxUV2oyJDpWm2iuS4h7n2ErIR4IfGLE
	i+QT73l4lvqfznxCD5gUNDAqK7UAhxlHz61PFROCzrbSZXrcp+Igy7HLtoSAkOtS/OuieeCeU6z
	6R7bFZGdTbRCOTz3ctU/L4+T0izNQuPFbGYtew7iTkBCrw90BKWs3/qN13ByqNHBnibGNWISEJ3
	NRo5tzSBYU80N0T/0ydk3iwp1PRU3O1z/4q+WTXdauKTS
X-Received: by 2002:a05:6820:3284:b0:715:2787:e1e3 with SMTP id
 006d021491bc7-71b39404b4dmr33133352eaf.14.1796301948128; Thu, 03 Dec 2026
 04:45:48 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261112104149.38589-1-cuiyunhui@bytedance.com>
 <20261112104149.38589-6-cuiyunhui@bytedance.com> <20261112120928.24145d44@pumpkin>
In-Reply-To: <20261112120928.24145d44@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 3 Dec 2026 20:45:32 +0800
X-Gm-Features: Aa3M54plKhhYTVJv5jmYIaYHbKPbZrSy2_OlDe_1GLCODGHVOQ5_d20XSOtwK04
Message-ID: <CAEEQ3w=cKqHnV_dntSLMMBBhB-n88YwmybK-KMFx17JNbBhUrw@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v10 5/9] riscv: implement preemptible
 this_cpu add_return operations
To: David Laight <david.laight.linux@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, 
	thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, 
	rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, 
	debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, 
	menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, 
	atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, 
	nathan@kernel.org, nick.desaulniers+lkml@gmail.com, morbo@google.com, 
	justinstitt@google.com, qingfang.deng@siflower.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

On Thu, Nov 12, 2026 at 8:09=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Thu, 12 Nov 2026 18:41:45 +0800
> Yunhui Cui <cuiyunhui@bytedance.com> wrote:
>
> > Apply the recoverable per-CPU address handling to add-return operations=
.
> >
> > Native-width AMOs return the old value, so derive the new value require=
d
> > by the percpu API from the operand. Use Zabha for subword operations wh=
en
> > available, or a masked LR/SC sequence that returns the updated field.
>
> I can't help feeling that some of this code is the same as that for
> normal atomic accesses.
> Can they me merged?

In next version, this_cpu_add() and this_cpu_add_return() share the same
implementation, and exchange reuses the common AMO helper where
available. The exchange LR/SC fallback and the compare-exchange
sequences stay separate.

Thanks,
Yunhui

>
> David
