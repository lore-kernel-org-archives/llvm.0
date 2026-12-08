Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720923;
	b=cO4BUF9zcLHyMYRGG6MXp1xdcIj9Z+geT03m6+3fV/vqP5F6dTVS285Dv7ZcES/lbKPd
	 oQQ0wuNp03vOq0KWBGMAnbiO2iscRerigwBV5u0Dc9hQMuWGdUkVO+dMkspuAy2Evu6p2
	 1hl6rzpLiDkYlKcPh4SQ5jEm5K+emCnhtU8NagXWOvzMDr9BBdXkeDDFVn09A02/aAjPm
	 2SNDWXZzW+TACSkS4cpfKKjZc9F5RaTQQyqj63t36cP3dytpzXS1/1fRJy+/PvHdvgltr
	 hJMPdfD/lnbx7uIhur60SovpovAFL7n2Uu3G62iCZG8BlIEdxiRCBwELG/ccMawM87g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qPr1CNdnxDu66CxQXd979mOW+F7W6twUIGZVYcrNCCA=;
	b=e9eADLJUeR03C7gbAn6HewqMo5ZcgOl3UAem0hkuVkE4k3Z/mON/RMhF5W350yW7JEBr
	 pg2xwqa8m1YoVJ+94m3pb7onJy+fqHI+z5FGcULNKhx/S05FJu8zDgypiKh0Fj6Z++hnn
	 CoC4ZxnBzqtiiUD6ziwIP+aZOIY6sJ9fWjzp0j/t2WXKEDYtGk9lbrMym5kF+YT+t8cRR
	 fXHK9UgeTj080+m8NgpzZRHqtXBgwriAgV0BSuiWD0mB+Vw9zNNCDpWPJOFF0CfDT0VRO
	 TncadmuAtWFdqY4wbI0Jq4ef8/SbhmmsaS9ASt3/2p1qHE+yfyRyGJmvX8kseh5qamg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=izIM2mLW;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5652D606A31D
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 09:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5652D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=izIM2mLW
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491846221ffso3750359f8f.3
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 01:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720922; x=1797325722; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qPr1CNdnxDu66CxQXd979mOW+F7W6twUIGZVYcrNCCA=;
        b=izIM2mLWUq5rNMyv8qm1bD2mht4kEFcuVfYD95TpF3wVyIVDQgE52PGYp0NVilfbVn
         70QGVTkZbL0T5PVyZElgx0cYKK/o5MS62PmCEiNR+bjbCsNf3hBAIJXbuKvSCiIuMYTX
         UP4ICMvlWIji+D+4qejjOzBCM2Z0S1kdbAXhrIJQ8Tnozybz7qNuGFiOnHoCgCBhgm7p
         kT6Xm9cAypP2Bay6Zn/dC7m0d635NQtuJn5hqAuhdetknzgQbAJKht9bxt8LUl40EwJB
         mXK5Dy6WQzgPu9Y0PWc3AzvcX7Lja121+zNiNYZ0foe328yxRbot3QG3Ul9VTay0GVJL
         PR5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720922; x=1797325722;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qPr1CNdnxDu66CxQXd979mOW+F7W6twUIGZVYcrNCCA=;
        b=As2FLfQLdUxqTofnO0lh2zhFqXADP0DQMoOcyYQx44ZvuwzO/6esjXUrNUN9+9PBTd
         zi7eAQ2Y1MnBQkk62pIvvFB9EBKlhd0rGXtm3XEvKFL74CXJ3aH3l0MMd6J5nKKsBg8S
         j+GbS1YEgHWPBBGsSKZ0rcnkUmiu2wNpDngfbE8qntu0fZSblufkpPJBOXwhOay5zkT9
         0VLvQz7AzTKwtNS7Q/Z8uu7G4krgi9qnReOMpcrp4e2RplvrtcADXU3eYypnvbXk9e35
         OMQinxJohaoDXGxH7+SoNGWI3B27fYgn8Du3ifzZrqVFmr/+xmYixrotA5Ry00kyl3FZ
         tVgA==
X-Forwarded-Encrypted: i=1; AL+hErF+4iWA9j+T3clZiUot97NmMMlSKYtiTlUZspSuf7v3g6X5F548B5rQatDTo5O1OQ5OBHn2@lists.linux.dev
X-Gm-Message-State: APuU4Z92sam7vMix6/lZi529A/9KMpkzoT9coF2ovfnu1NZVJDfLlyJ6
	5RiCt0cjyEEMtwK5EZgSi1hWWYrptA01c8uOXBIh5n3W96mdQ0AHwlpd
X-Gm-Gg: AZFdTZeS5rReREsKjE3THrhBx7og9DQIXjCpeogPXQGayrNy6eEmZHwmuAO9C8jiD6e
	ho6eKNvS4SO2tse38OtW9APGL0uLuR0e4TtzkAyc3etXy9r1BR8og3BWzn00C3G08aOZ58UAFbG
	uF569jO7RqCecg8yVRKQyU2pYQ5baU/CTkSlYVWIJF6QrLXDuMvsysWeAL9aEhwbS8ATMpUksPs
	LdBet8vBojY/Nl4P+LEs9h7Tp5nw+X/WmTL/nT7/Sizb06rvDWEyc8ingPqKO+bLEiisgUfF/8m
	rJZiGIPsbTED0iHcLmouyzmqQcuifJewGWniJXEqrzzUP7PLtCNI/LYPyilXJstnSA/DrgYLXJG
	YSWyMw8xxj4eQHfJMGXNjQU0cD9upBVNdLRlfUT15KckmzYQXw/+57MRxemE3hTvDLoBbUdj7cq
	t0ufaruA8dvAZzma6KEL6xttZBBy5BsAdFYyRiOHoHh962mG2+MSwxAzR6oxbhc9zoutoS/kDgp
	Ef/xWLKGzZPKKvzfaVeFTqvCmTua2z4ihKfE+zRC9nKyo8OdiJ5T4v4Wh1vuvW8JCYAMwWhwQLI
	wgyZSMJaznbMab9C0fW1G8+Q46X0P6L4sOt9rvYtGtiUwlFvpIsSlb5k04O6xH+I
X-Received: by 2002:a05:600c:a49:b0:4bb:e8b5:7c8e with SMTP id 5b1f17b1804b1-4bbeb8cf93cmr246680285e9.35.1796720921501;
        Tue, 08 Dec 2026 01:08:41 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c5efecsm63935705e9.15.2026.12.08.01.08.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:08:41 -0800 (PST)
Date: Tue, 8 Dec 2026 09:08:37 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Yunhui Cui <cuiyunhui@bytedance.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
 alex@ghiti.fr, dennis@kernel.org, tj@kernel.org, cl@gentwo.org,
 oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com,
 puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net,
 jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com,
 thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk,
 rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com,
 debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com,
 menglong8.dong@gmail.com, cyrilbur@tenstorrent.com,
 wangruikang@iscas.ac.cn, atishp@rivosinc.com, apatel@ventanamicro.com,
 arnd@arndb.de, nathan@kernel.org, nick.desaulniers+lkml@gmail.com,
 morbo@google.com, justinstitt@google.com, qingfang.deng@siflower.com.cn,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org,
 llvm@lists.linux.dev
Subject: Re: [PATCH] riscv: clean up AMOCAS handling in this_cpu cmpxchg
Message-ID: <20261208090837.37fbdabf@pumpkin>
In-Reply-To: <20261208034923.62248-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-9-cuiyunhui@bytedance.com>
	<20261208034923.62248-1-cuiyunhui@bytedance.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  8 Dec 2026 11:49:23 +0800
Yunhui Cui <cuiyunhui@bytedance.com> wrote:

> The native-width and subword AMOCAS paths duplicate the per-CPU address
> handling and operand constraints. This is a cleanup suggested in review,
> with no functional change.
> 
> Factor out the shared assembly while preserving the expected-value
> input/output constraint and helper interfaces.
> 
> Link: https://sashiko.dev/#/patchset/20261207023553.4591-1-cuiyunhui%40bytedance.com?part=8
> Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> ---
> Please fold this cleanup into [PATCH v13 8/10] "riscv: implement
> preemptible this_cpu cmpxchg operations".
> 
>  arch/riscv/include/asm/percpu.h | 51 ++++++++++++++++-----------------
>  1 file changed, 24 insertions(+), 27 deletions(-)
> 
> diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
> index 275abdd1c5a76..1bb2d7e5d992d 100644
> --- a/arch/riscv/include/asm/percpu.h
> +++ b/arch/riscv/include/asm/percpu.h
> @@ -290,30 +290,38 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
>  __PERCPU_8_16_XCHG_CASE(8, .b)
>  __PERCPU_8_16_XCHG_CASE(16, .h)
>  
> +#define __PERCPU_AMOCAS(sfx, isa, ret_arg, pcp_arg, new_arg)		\
> +do {									\
> +	__PCPU_OP_CONTEXT();						\
> +									\
> +	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,		\
> +					pcpu_offset)			\
> +		".option push\n"					\
> +		".option arch, +" isa "\n"				\
> +		"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"		\
> +		".option pop\n"						\
> +		__PCPU_GPRS_END(gprs)					\
> +		: [gprs] "=m" (__ti->pcpu_gprs),			\
> +		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
> +		  [ret] "+&r" (ret_arg)					\
> +		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
> +		  [pcp] "r" (pcp_arg), [new] "r" (new_arg)		\
> +		: "memory");						\
> +} while (0)
> +

Don't believe everything the AI bots suggest :-)

This adds back hidden arguments.
Something like:
#define AMOCAS(sfx, ...) \
	".option push\n"	\
	".option arch +zacas +zabha\n"	\
	"amocas" #sfx ", " #__VA_ARGS__ "\n"	\
	".option pop\n"
with the define below then having:
	AMOCAS(sfx, %[ret], %[new], 0(%[addr]))
would factor out most of the repeated mess.

Although for grepability passing amocas_sfx through instead of
pasting on the suffix wouldn't do any harm.
In which case the name of the define could be more generic.

The ".option arch" is there to stop the assembler rejecting the opcode.
It can't matter if all the possible extensions are always requested
provided the same version of the assembler adds them all.

David

>  #define __PERCPU_CMPXCHG_CASE(sz, sfx)					\
>  static __always_inline unsigned long					\
>  __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
>  			   unsigned long new)				\
>  {									\
> -	__PCPU_OP_CONTEXT();						\
>  	u##sz ret = (u##sz)old;						\
>  									\
>  	if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
>  	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
>  	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
> -		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
> -			".option push\n"				\
> -			".option arch, +zacas\n"			\
> -			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
> -			".option pop\n"					\
> -			__PCPU_GPRS_END(gprs)				\
> -			: [gprs] "=m" (__ti->pcpu_gprs),		\
> -			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
> -			  [ret] "+&r" (ret)				\
> -			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
> -			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
> -			: "memory");					\
> +		__PERCPU_AMOCAS(sfx, "zacas", ret, pcp, (u##sz)new);	\
>  	} else {							\
> +		__PCPU_OP_CONTEXT();					\
>  		const long cmp = (long)(s##sz)(u##sz)old;		\
>  		unsigned long rc;					\
>  									\
> @@ -357,20 +365,8 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
>  	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
>  	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&	\
>  	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
> -		__PCPU_OP_CONTEXT();					\
> -									\
> -		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
> -			".option push\n"				\
> -			".option arch, +zacas, +zabha\n"		\
> -			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
> -			".option pop\n"					\
> -			__PCPU_GPRS_END(gprs)				\
> -			: [gprs] "=m" (__ti->pcpu_gprs),		\
> -			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
> -			  [ret] "+&r" (ret)				\
> -			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
> -			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
> -			: "memory");					\
> +		__PERCPU_AMOCAS(sfx, "zacas, +zabha", ret, pcp,		\
> +				(u##sz)new);				\
>  	} else {							\
>  		__PCPU_8_16_LRSC_CONTEXT(sz, pcp, unsigned long);	\
>  		const unsigned long old_field =				\
> @@ -532,6 +528,7 @@ __percpu_cmpxchg128_case(void __percpu *pcp, u128 old, u128 new)
>  #undef __PERCPU_8_16_OP_CASE
>  #undef __PERCPU_XCHG_AMO_CASE
>  #undef __PERCPU_8_16_XCHG_CASE
> +#undef __PERCPU_AMOCAS
>  #undef __PERCPU_CMPXCHG_CASE
>  #undef __PERCPU_8_16_CMPXCHG_CASE
>  #undef __PCPU_8_16_LRSC_CONTEXT
> 
> base-commit: 3e9715c757358569d1fadd1231c04667139d0055

