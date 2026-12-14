Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222335;
	b=AdMKgD6coSeYaz5Uyfx2eB6Wnf5rXsp7YAfYWTX3omVPqnCwTZng9MIlAcZSknQdeucG
	 eqm80tdPRLsEMpgskNgjHmdGLtc8jtyqcfZ5xWU/2XB/cN9lGHKf/fRyydt8C7LW4Zl1u
	 S1EEXx1gTLeOdZj9x/cTirRfopBZ2jwpHj+0WMVDbYbVcy9wfjmyBtkj9vYcQet4OjRGF
	 Aat5y+374z38igwcYuZSTw0tNXZNFFAbSEIm48LFb1ejuw2RWUw8m89Y4sVfE4j0sYEfh
	 0UxWrZvFtLjxPfPk8mUzVZRRxlXDC+v4g+KNKLvaxR1Gh2rkza9yon+geGuL+qUL9CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222335;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tYhr/C35NgorWAvvKzD8URx2yn4ueAFFZSRVgdY0oPU=;
	b=5F+5vK6t+h50o4JAJOmujjxm3LB4X4bx351uQFm2hHNLum/AdPjvwm5Pr2PBO1MWL7Ut
	 CH84iTd4DsC7n87dgmoZa8A7Q9WVY11gpvsRqML6F4YBEp55VKs2F08Nto6twrogPJ4Hw
	 hqkXMGjpftEe/wcOL8WriCpgTnZmAko+I95FieQj/3pocqqUGv8gyvO2hceuhhhcmtoAD
	 nkM3tGZN20VE+yaTHIYeiskvsSXo0eGQOsbw2Z3uhFPU/WAhgeit22BXJF+2qVFozaeVN
	 WSWD6FKnU186oge9j1fcWbkk5sd5lMu9A1vDDfVMd28tn0zlJ7nb+JR0fPDqsIH6pdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j13w0pFO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA7C1606A31D;
	Mon, 14 Dec 2026 04:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j13w0pFO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E7271F00936;
	Mon, 14 Dec 2026 04:25:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797222334;
	bh=tYhr/C35NgorWAvvKzD8URx2yn4ueAFFZSRVgdY0oPU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j13w0pFOmn99qftFqexf420HxaiPla93JJa81GeHLcZhafmEOLV43Ij4IMzjDWoM0
	 AgawwVY2iRy1m4ExMFOFv5TbKxQ1GCUt2ian8THHNOjI3cMLhFErQGFXgYqkfDrpCK
	 eEyJf6ksREgPVSqeD1jxYk2+VCf8i/IWh9ATcBojZ9deAMkKG8tU0r4APl+G4RUNwS
	 5u9NFxTyBCRe56cTA1UBlLW8tdYftct45Jud49zZ91W3qX4+2iRkcAxDErXWMJira3
	 o2+G2ZZ11DFqosN4lBvMAIXBiAqXcHJUdCioizopEOA6semZx1x8No/57PK8D/Siz+
	 9BfDysBSlVeOA==
Date: Sun, 13 Dec 2026 21:25:28 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Martin Leitner-Ankerl <martin.ankerl@gmail.com>
Cc: x86@kernel.org, tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
	dave.hansen@linux.intel.com, hpa@zytor.com, peterz@infradead.org,
	ak@linux.intel.com, ndesaulniers@google.com, morbo@google.com,
	justinstitt@google.com, joe@dama.to, youling.tang@linux.dev,
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
	Youling Tang <tangyouling@kylinos.cn>,
	Nikolay Borisov <nik.borisov@suse.com>
Subject: Re: [PATCH v2] x86/cpu: Use prefetcht0 for prefetch() on 64-bit
Message-ID: <20261214042528.GA5430@ax162>
References: <20261213065042.1586041-1-martin.ankerl@gmail.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213065042.1586041-1-martin.ankerl@gmail.com>

Hi Martin,

On Sun, Dec 13, 2026 at 07:50:42AM +0100, Martin Leitner-Ankerl wrote:
> x86-64 does not define ARCH_HAS_PREFETCH, so prefetch() from
> <linux/prefetch.h> is just __builtin_prefetch(). The kernel builds with
> -mno-sse, and clang before 24 then drops __builtin_prefetch() without a
> warning, while gcc emits prefetcht0. An x86-64 defconfig vmlinux has 8
> prefetcht0 with clang 23.1.6, all from inline assembly, and 62 with gcc
> 16.2.1. LLVM 24 fixes this with "[X86] Use prefetcht0/1/2/nta in 64-bit
> mode without SSE" [1]. Also prefetch_range() is empty on x86-64 with any
> compiler, it needs ARCH_HAS_PREFETCH.
> 
> For clang before 24, give x86-64 its own prefetch(), a prefetcht0 in
> inline assembly, which every x86-64 CPU has. gcc and newer clang keep
> __builtin_prefetch(). Define ARCH_HAS_PREFETCH for 64-bit too. Not the
> 32-bit alternative: it becomes prefetchnta on CPUs with SSE, a
> non-temporal prefetch, which would change what gcc builds emit today.
> 
> Afterwards clang's vmlinux has 55 prefetcht0, the new ones in 32
> functions, e.g. __blk_mq_alloc_requests(), prepend_path(), __alloc_skb(),
> tcp_ack() and the receive paths of e1000, tg3, sky2, r8169 and forcedeth.
> gcc's code is the same as before, object by object. With gcc,
> prefetch_range() adds 16 prefetcht0 to hfi1's receive functions and 8 to
> scsi_debug, which a defconfig does not build. Youling Tang proposed to
> define ARCH_HAS_PREFETCH in <linux/prefetch.h> instead [2].

Truthfully, these three paragraphs are a really dense read to me. For
example, I think they could be slimmed down to something like

  | x86_64 does not define ARCH_HAS_PREFETCH, so prefetch() evaluates to the
  | generic definition of __builtin_prefetch(). Clang versions prior to
  | 24.0.0 [1] silently drop __builtin_prefetch() when '-mno-sse' is used,
  | which is unexpected, as all 64-bit CPUs support these instructions and
  | do not use the SSE registers. GCC has the correct behavior.
  |
  | To workaround this bug for older clang versions, define prefetch() using
  | prefetcht0 in inline asm. Fixed clang versions and GCC continue to use
  | __builtin_prefetch().

without any real loss of information?

Additionally, I think this should probably be two patches based on the
"Also" in your final sentence in the first paragraph. The first should
define ARCH_HAS_PREFETCH and add the generic definition for x86-64,
which is done to implement prefetch_range(). The second would then
define this workaround. Each patch should generally do one thing,
especially if the reasoning for each change is different, which makes it
much easier for people to review.

> Joe Damato measured an mlx5 receive path with this patch on 6.16 and
> clang 21.1.7 [3]: Xeon Gold 6548N, ConnectX-7 at 200G, 24 queues, XDP_TX
> at 18 Mpps of 678 B packets. The two prefetcht0 per packet are the
> existing net_prefetch() in mlx5e_skb_from_cqe_mpwrq_linear():
> 
>                            before  after
>   cycles/packet              2423   2046  -16%
>   L3 misses/packet           2.12   0.57
>   softirq, % of 24 cores     47.3   38.4
> 
> In a KVM guest with one CPU on a Ryzen 9 7950X at a fixed 4.5 GHz,
> clang 22.1.8, 6 boots per kernel, io_uring IOPOLL reads from null_blk
> take 2.3% less time per call and getcwd() 40 directories deep 1.3%
> less.
> 
> Fixes: ab483570a13b ("x86 & generic: change to __builtin_prefetch()")
> Link: https://github.com/llvm/llvm-project/commit/9682f1ea33e3f15c40b0405d03c7571465505ac1 # [1]
> Link: https://lore.kernel.org/20240529032059.899347-2-youling.tang@linux.dev/ # [2]
> Link: https://lore.kernel.org/axnRUyNyQNMUXgh2@devvm20253.cco0.facebook.com/ # [3]
> Cc: Youling Tang <tangyouling@kylinos.cn>
> Cc: Nikolay Borisov <nik.borisov@suse.com>
> Signed-off-by: Martin Leitner-Ankerl <martin.ankerl@gmail.com>
> Acked-by: Nick Desaulniers <ndesaulniers@google.com>
> Tested-by: Joe Damato <joe@dama.to>
> ---
> 
> Notes:
>     v2:
>     - Inline assembly only for clang before 24, as Nathan suggested. gcc
>       keeps __builtin_prefetch(), and its code is the same as without the
>       patch, object by object, which answers Andi's question.
>     - Joe's mlx5 numbers in the changelog, with his Tested-by.
>     - Kept Nick's Acked-by: the inline assembly is the same, only the #if
>       around it is new.
>     - Rebased on tip/master f7cdaaac0596.
>     v1: https://lore.kernel.org/20261103060658.696994-1-martin.ankerl@gmail.com/
>     
>     Code generation, testing, compiling, analysis, measurements, etc. were
>     all driven by an AI agent (Claude Code). I have reviewed the results and
>     supervised the process.
> 
>  arch/x86/include/asm/processor.h | 17 ++++++++++++++++-
>  1 file changed, 16 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/x86/include/asm/processor.h b/arch/x86/include/asm/processor.h
> index ba2e8b71a39a..8e915133a69b 100644
> --- a/arch/x86/include/asm/processor.h
> +++ b/arch/x86/include/asm/processor.h
> @@ -620,15 +620,29 @@ extern int			bootloader_version;
>  extern char			ignore_fpu_irq;
>  
>  #define HAVE_ARCH_PICK_MMAP_LAYOUT 1
> +#define ARCH_HAS_PREFETCH
>  #define ARCH_HAS_PREFETCHW
>  
>  #ifdef CONFIG_X86_32
>  # define BASE_PREFETCH		""
> -# define ARCH_HAS_PREFETCH
>  #else
>  # define BASE_PREFETCH		"prefetcht0 %1"
>  #endif
>  
> +#ifdef CONFIG_X86_64
> +#if defined(CONFIG_CC_IS_CLANG) && CONFIG_CLANG_VERSION < 240000
> +/*
> + * The kernel builds with -mno-sse, and clang before 24 then drops
> + * __builtin_prefetch() without a warning. Every x86-64 CPU has prefetcht0.
> + */
> +static inline void prefetch(const void *x)
> +{
> +	asm("prefetcht0 %0" : : "m" (*(const char *)x));
> +}
> +#else
> +#define prefetch(x) __builtin_prefetch(x)
> +#endif
> +#else
>  /*
>   * Prefetch instructions for Pentium III (+) and AMD Athlon (+)
>   *
> @@ -641,6 +655,7 @@ static inline void prefetch(const void *x)
>  			  X86_FEATURE_XMM,
>  			  "m" (*(const char *)x));
>  }
> +#endif /* CONFIG_X86_64 */

It might looks cleaner to combine these if blocks.

  #define ARCH_HAS_PREFETCH
  #define ARCH_HAS_PREFETCHW

  #ifdef CONFIG_X86_64
  # define BASE_PREFETCH       "prefetcht0 %1"

  #if defined(CONFIG_CC_IS_CLANG) && CONFIG_CLANG_VERSION < 240000
  /*
   * The kernel builds with -mno-sse, and clang before 24 then drops
   * __builtin_prefetch() without a warning. Every x86-64 CPU has prefetcht0.
   */
  static inline void prefetch(const void *x)
  {
    asm("prefetcht0 %0" : : "m" (*(const char *)x));
  }
  #else
  # define prefetch(x) __builtin_prefetch(x)
  #endif
  #else
  # define BASE_PREFETCH       ""

  /*
   * Prefetch instructions for Pentium III (+) and AMD Athlon (+)
   *
   * It's not worth to care about 3dnow prefetches for the K6
   * because they are microcoded there and very slow.
   */
  static inline void prefetch(const void *x)
  {
  	alternative_input(BASE_PREFETCH, "prefetchnta %1",
  			  X86_FEATURE_XMM,
  			  "m" (*(const char *)x));
  }
  #endif /* CONFIG_X86_64 */

-- 
Cheers,
Nathan
