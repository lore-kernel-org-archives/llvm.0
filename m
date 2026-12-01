Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095868;
	b=gDLS9e+BjizIodQZwL3YMdXvNr1RJTYg1uGoIqOm8a4HTDr2OAtdMZWjYk/m5Tti6tOL
	 nzU2j2IJKmY+Hbs0qmhy7jytKZQOODeAljZ1RlLShKFrDnpcGOBrLurCTE8YML+8QRUal
	 KxeA6XfzEJNZjpb7jqdeL+4kRQqms26JC8f5eL0SJPpFIHRdmtp/TvtQ5ovC0fqAIRw3F
	 m7D98XyOu+AkVXnSUaUodPEfg+QkXNNo52EkWTsL9Vbdm0UHg4OB+PL3TWysIU1tSEzVo
	 b0Kw28rEpCB/pwyIJ7i5kvtBEGnOiS69EG4bMyhsW2Gv/3HX2KiCIDGCG75vTY+8gYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095868;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=vAjaDsPQVkIbSgbEx+S5q1i9emJtqZ26OmUuOb6NCoo=;
	b=kHiIKRiNsAQSc7zu/kNPTShRDMMJN4JR03FW3nziSsarGAEV8+z1h0p+dBZVoazqyLmO
	 AHTeooB7IPuLM1rz6DTkx/7p5Av0di61b0/UCfwmD1FjRgV+4btkLNsNYFDaCuTIESHGO
	 GY+QlPdJ5B0z5wU4VEQAdT3nWPBZk6edHjrt/kmaC50v4d5Qw01tfVE7jliLNcPFmH76Z
	 HRr+0rd3xT/aw+2r9/HniQR1wE6QMH7UbgunLNuM+P64ijtQKEMEvOkpHBd8IgvwQ7Wd8
	 nlYHH8KmidROW4Uu89NmctOmbNn2d+QMTPpNj1p/AEctQN0YoJ7lwvfpv+k2fJ2qFwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=B5jrW5MD;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B09A9606A325
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 03:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B09A9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=B5jrW5MD
Received: from [10.94.176.220] (unknown [52.172.102.219])
	by linux.microsoft.com (Postfix) with ESMTPSA id 10CCA20B7168;
	Mon, 30 Nov 2026 19:30:56 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 10CCA20B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796095859;
	bh=vAjaDsPQVkIbSgbEx+S5q1i9emJtqZ26OmUuOb6NCoo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=B5jrW5MDUXAVWtXiqp1hJaS4854qSqqWhvNI2EFo4jxiaJYtDwT6we6GR4TDz47+f
	 s6d/Y4FUgpUhMcc4Zibb0769VptSN/Iejd56U7B03hEHZvgoZk/oRitt1r5ev7Pxlu
	 VnRln3Q38a+ucwO3QM1MM7GyMvUD2ZuGQkqXgGBQ=
Message-ID: <e7343727-dfca-4c8a-b1f9-57afccc3ad00@linux.microsoft.com>
Date: Tue, 1 Dec 2026 09:01:02 +0530
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ARM: stacktrace: Fix Clang frame pointer upper bound and
 alignment check
To: Wei-chung Hsu <weihsu@google.com>, Russell King <linux@armlinux.org.uk>
Cc: Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261130232454.176395-1-weihsu@google.com>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <20261130232454.176395-1-weihsu@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 01-12-2026 04:54, Wei-chung Hsu wrote:
> When built with Clang (CONFIG_CC_IS_CLANG) and frame pointers
> (CONFIG_FRAME_POINTER), unwind_frame() reads two 32-bit words starting
> at fp: *(unsigned long *)(fp) and *(unsigned long *)(fp + 4), i.e. 8
> bytes [fp, fp + 7].
> 
> However, frame_pointer_check() copied the GCC upper-bound check
> (fp > high - 4), which assumes accesses stay below fp (fp - 12 .. fp - 4).
> It also does not verify 4-byte alignment of fp.
> 
> With CONFIG_VMAP_STACK=y, if an interrupt or lockdep trace_hardirqs_on()
> unwinds through hand-written assembly that uses r11 (fp) as a scratch
> pointer (such as __aes_arm_encrypt / __aes_arm_decrypt), an unaligned or
> top-of-stack fp value in (high - 8, high - 4] (e.g. 0xf554bffb or
> 0xf6733ff9, 5-7 bytes below high) passes frame_pointer_check(), and the
> subsequent read of *(unsigned long *)(fp + 4) faults into the unmapped
> VMAP_STACK guard page:
> 
>    Unable to handle kernel paging request at virtual address f554c000
>    Internal error: Oops: 207 [#1] SMP ARM
>    PC is at walk_stackframe+0x11c/0x17c
>     walk_stackframe from return_address+0x6c/0xa8
>     return_address from trace_hardirqs_on+0x158/0x1e8
>     trace_hardirqs_on from __aes_arm_encrypt+0x4b8/0x500
> 
> Reject unaligned frame pointers via !IS_ALIGNED(fp, 4) and tighten the
> Clang upper bound to fp > high - 8 so both *(fp) and *(fp + 4) stay
> strictly within [low, high).
> 
> Fixes: b4d5ec9b39f8 ("ARM: 8992/1: Fix unwind_frame for clang-built kernels")
> Signed-off-by: Wei-chung Hsu <weihsu@google.com>
> ---
>   arch/arm/kernel/stacktrace.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm/kernel/stacktrace.c b/arch/arm/kernel/stacktrace.c
> index 620aa82e3bdd..3cbab5286f10 100644
> --- a/arch/arm/kernel/stacktrace.c
> +++ b/arch/arm/kernel/stacktrace.c
> @@ -64,8 +64,10 @@ static int frame_pointer_check(struct stackframe *frame)
>   	high = ALIGN(low, THREAD_SIZE);
>   
>   	/* check current frame pointer is within bounds */
> +	if (!IS_ALIGNED(fp, 4))
> +		return -EINVAL;
>   #ifdef CONFIG_CC_IS_CLANG
> -	if (fp < low + 4 || fp > high - 4)
> +	if (fp < low + 4 || fp > high - 8)
>   		return -EINVAL;
>   #else
>   	if (fp < low + 12 || fp > high - 4)

Looks good to me.

Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
