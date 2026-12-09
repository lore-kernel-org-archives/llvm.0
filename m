Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854102;
	b=MBEhCNA7hHAHPeeg14YBb0YQrzVxohyI9mIaCn5sRTAwFobpLBMMN840Eo75tb4n+JO8
	 xP8TDEaBMsXa+M3vgLCAbZtItzkJ2jRT0QIc1qJS1z4x/lEfRKGsicvIw+yLlQE/IXFZ9
	 AYRormkx+dUWi8d0wxMDkXrXAAL3OGSYKaqE36ELKOmnmSP/lAu9ir6GHC85Wtn/s4/iO
	 l2lbq9lw/CaBWtnFzmUCAPIcp8cUmyd3ZQKcSEfPLZFx6N0z9NZQFPmtDHDnQyBNO6Xid
	 f1AqB3UXHxLQNq6ONdvObclJHzO0kAs9175jik3gP8cZ9LuOGV5CJ01X1V8bcUvvwlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=A5fHQn/OmMJKSORpQezoG0ACh/Vnx+9gXrM5LdSHIwU=;
	b=fN7E5Ey0EvMYBqNqx0KQmzfIwqbZN+lLnWnTlyxWXQwcBh0bMVQ6vlEr52sSEDRpIJtF
	 bqFTlFM9HSOzjUY7XYjokq5dmPZSfGiSbrJEpFzmEejTTnuWx7L4F+/e94hrP6yzumPYd
	 C7nGxOoz+impuALfvJNQ7C/eClENugIY82Nrt+czPgeZHhBslGg/LTO2KorPBSaloSf+k
	 KCKj8+fO/CZ2t3azlZhZiYAoUEXRkJUKtUQDZlNLgx5GGhckf643M+eRY1ivMVAbAsnon
	 Tf8i9BQ/IgtJnreOT4YddnlTDYr6VcW9HTTk23c15gHOOHdCcP6WEMjaRjgHlVQ4Bnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Q8zXrEiE;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C3D606A31D
	for <llvm@lists.linux.dev>; Wed,  9 Dec 2026 22:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C3D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Q8zXrEiE
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e2e3488d66so771709b3a.2
        for <llvm@lists.linux.dev>; Wed, 09 Dec 2026 14:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796854101; x=1797458901; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A5fHQn/OmMJKSORpQezoG0ACh/Vnx+9gXrM5LdSHIwU=;
        b=Q8zXrEiE+yi+Gz8Wc/SBrJFy3qvKCvXa/3bRcsJlB/n8SAPIgOsohwe3CqQMJmGnNY
         nZyKbu/ZKzWdnuFKNHwbzLovZlAz2BB0rCmgj9pqDW/5u7TAXtW1pG4ZZ9EABhJm4Gj+
         39yJqaMmp/6X+SKj4RuY/huEqdmXjLUG3M5WXB1lBnyw2kc57qRMDTU0glrZ8l+L5jV2
         obUsCt2DMcgRCDi0XY7j3zGo+SraPxpO+m/yssJdV+l+hMvlh37q6GKCSdsA1aAu5HR0
         hUlczHUERhJZnCe8foKc3Iy8BR3AojM7SrUmQ770Ga7iIP2pEplRH2iT6cgagyKIfvmv
         0v5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854101; x=1797458901;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5fHQn/OmMJKSORpQezoG0ACh/Vnx+9gXrM5LdSHIwU=;
        b=GSz84VIxz+K0N36CDPAXnpCOnavLbz0jd/RyOlKSufrYOG2NbpdYQvW72Kt0lU7eOl
         xqvVIQk9cC2+NISFlGhlLzhZI9uh3OmXCvrGASsARMYBJSpcTYv+aTMAJcAV6EjcF1D+
         0YqeMxjYT5vtTczY3NYWXcv3kIOMn5Y2qbfRT5HHdnCt/lMtDjU6v4Lq73fCdbNJ85ku
         shaf/mtEKdF8HMvRIqgvt6qFWInR0DALTFR6QjRJG6U2PUysG3Sm88N7ftHevEtqCgFm
         1gQ7ysJJpVdflHn9fRXXtczpE6ZE4ZGl79PGRzWrt4KXpnL6vlk6zRtR+Pi6VLIjX07v
         HbJQ==
X-Forwarded-Encrypted: i=1; AL+hErG6Q+MdltTMd+FZX7XQXRTjtUbJ6RaCRk2YaAE5alJE1NelTa2k2ymU4r5ljuFbaE8+kX3f@lists.linux.dev
X-Gm-Message-State: AB4q+uENvGiIWPpaiNIuSHPOe/cnWvLUQxWG+9fCDrlQ3WJXtKPTCZ4j
	MasFWCF8Nhn+zFz5XYVnMf4akAsWvOuwxzCpBjIzqAYxR4cwMUllHmF9OR8EdbsjgjA=
X-Gm-Gg: AZFdTZcoD4CV5NiDIDymvX9Lee+75CZdo/bhAkKQhOOqoLSwRG4c0tYhenKoCu4ZLO5
	JoTcvbN2H9HT/keyhE8rkGg+duTClCe976jooyQrmay0fUlinlkJOwFEoeiV8EV8ExmDS9U24Gq
	JpzNNR9MnXzWH7z4YDN20DGWzx8+wKNBWePT5RC+N7J6G9BMPxxNjO/u1kwByssZOjsmscemF58
	swdQ+cZViZk0m8yjyRGBVhlYdEX2xsOTELU9ogLmp23C7r+QiNlJeZnQrTpufB3M1BcxpWuVCsH
	Rj4Mg2wiru2dNRKyYCdn0Mz5ElRi8lUgYkleeEjLVv2mQy2kZ+Ii6Vq1pIdM5y/CCMukre6i9AJ
	ozwPd6hFEKmkRvH+uc4JFNODUHJaok8wC2osWEYVEHSfWd5flmn1LKdKIsF1wV4pdXgZF8QB566
	iyW6iZBr7cjJ4ijqEUx0mLi8QN0Olok97p3e9tnwIezIA0sRNoBL1wQ2Y41LU7V6tOKOzdW+8pp
	tmcrLByeybMGg0E9tLsUmcmaBMINf7yt7Om1Z9zv3ZlCoLOGguHjPORnHp2x3ceHDRckshe5St0
	iJgMxmhnZQfZABK9y7Oh5PYWrenni0LFpEb7pul0Tg==
X-Received: by 2002:a17:90b:4f4a:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b86f84f972mr4130599a91.58.1796854100810;
        Wed, 09 Dec 2026 14:08:20 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:45::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5eb2sm24484135ad.23.2026.12.09.14.08.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:08:20 -0800 (PST)
Date: Wed, 9 Dec 2026 14:08:19 -0800
From: Joe Damato <joe@dama.to>
To: Martin Leitner-Ankerl <martin.ankerl@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Andi Kleen <ak@linux.intel.com>,
	Youling Tang <youling.tang@linux.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org, Youling Tang <tangyouling@kylinos.cn>,
	Nikolay Borisov <nik.borisov@suse.com>
Subject: Re: [PATCH] x86/cpu: Use prefetcht0 for prefetch() on 64-bit
Message-ID: <axnRUyNyQNMUXgh2@devvm20253.cco0.facebook.com>
References: <20261103060658.696994-1-martin.ankerl@gmail.com>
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
In-Reply-To: <20261103060658.696994-1-martin.ankerl@gmail.com>

On Tue, Nov 03, 2026 at 07:06:20AM +0100, Martin Leitner-Ankerl wrote:
> x86-64 does not define ARCH_HAS_PREFETCH, so prefetch() from
> <linux/prefetch.h> is just __builtin_prefetch(). The kernel builds with
> -mno-sse, and clang then drops __builtin_prefetch() without a warning,
> while gcc emits prefetcht0. An x86-64 defconfig vmlinux has 8
> prefetcht0 with clang 22.1.8, all from inline assembly, and 62 with gcc
> 16.2.1. Also prefetch_range() is empty on x86-64 with any compiler, it
> needs ARCH_HAS_PREFETCH.
> 
> Give x86-64 its own prefetch(), a prefetcht0 in inline assembly, which
> every x86-64 CPU has, and define ARCH_HAS_PREFETCH for 64-bit too. Not
> the 32-bit alternative: it becomes prefetchnta on CPUs with SSE, a
> non-temporal prefetch, which would change what gcc builds emit today.
> 
> Afterwards clang's vmlinux has 57 prefetcht0, the new ones in 34
> functions, e.g. __blk_mq_alloc_requests(), prepend_path(),
> __alloc_skb(), tcp_ack() and the receive paths of e1000, tg3, sky2,
> r8169 and forcedeth. gcc's stay at 62. With gcc 16.2.1, prefetch_range()
> adds 16 to hfi1's receive functions and 8 to scsi_debug, which a
> defconfig does not build. Youling Tang proposed to define
> ARCH_HAS_PREFETCH in <linux/prefetch.h> instead [1].
> 
> KVM guest with one CPU on a Ryzen 9 7950X at a fixed 4.5 GHz, clang
> 22.1.8, 6 boots per kernel in turns, ns per call, median (range):
> 
>                     before                 after
>   io_uring IOPOLL   680.1 (679.6..684.6)   664.9 (663.1..668.4)   -2.3%
>   getcwd()          912.9 (912.0..1019.4)  901.4 (900.1..907.3)   -1.3%
> 
> IOPOLL reads 4 KiB from null_blk, 32 per submit; getcwd() is 40
> directories deep. Built with gcc, where both kernels have the same
> prefetches, the two differ by +0.4% and 0.0%. pread() with O_DIRECT, UDP
> and TCP over loopback, times() and clock_gettime() change no more than
> that. Unfortunately the NIC receive paths need real hardware, so they
> are not measured.
> 
> Fixes: ab483570a13b ("x86 & generic: change to __builtin_prefetch()")
> Link: https://lore.kernel.org/20240529032059.899347-2-youling.tang@linux.dev/ # [1]
> Cc: Youling Tang <tangyouling@kylinos.cn>
> Cc: Nikolay Borisov <nik.borisov@suse.com>
> Signed-off-by: Martin Leitner-Ankerl <martin.ankerl@gmail.com>

I could be mistaken, but AFAICT this patch was not yet applied. My testing on
real hardware shows a very significant impact.

I don't want to steal Martin's thunder, but if the x86 folks want anything
addressed before this can be applied, I'd be happy to help in any capacity from
sending an updated patch (assuming Martin can't/doesn't want to) to testing on
real hardware; please let me know how I can help.

I ran into this independently while testing an mlx5 RX prefetch patch
[1] on a clang-built kernel (clang 21.1.7): the patch's prefetches were
missing from the binary, and so were the existing net_prefetch() calls
in the mlx5 RX path. A gcc build of the same mlx5 en_rx.o has 11 prefetcht0
from prefetch()/net_prefetch(); the clang build has none.

I backported this patch to a 6.16 kernel and measured it on a NIC
receive path: Xeon Gold 6548N (Emerald Rapids, DDIO on), ConnectX-7 at
200G, 24 queues, one per core, a chain of XDP programs doing XDP_TX,
678B average packets from a traffic generator.

18 Mpps (97 Gb/s), no RX drops either way:

                               before     after
  prefetcht0/packet              0.01      2.01
  softirq, % of 24 cores         47.3      38.4
  cycles/packet                  2423      2046   -16%
  instructions/packet            5273      5247
  IPC                            2.17      2.57
  L3 misses/packet               2.12      0.57

For comparison, the mlx5 prefetch lookahead patch [1] on top of this one,
reduces softirq to ~34% and cycles/packet to 1752, at 18 Mpps.

The 2 prefetches per packet are the existing net_prefetch() on the
packet in mlx5e_skb_from_cqe_mpwrq_linear(), now emitted.

Tested-by: Joe Damato <joe@dama.to>

[1] https://lore.kernel.org/netdev/20261104195241.1883539-1-antonio@mandelbit.com/
[2] https://lore.kernel.org/netdev/axnLW8wP1VYcqxLT@devvm20253.cco0.facebook.com/
