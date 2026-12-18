Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.42.244.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586256;
	b=kU/K171pNX7JreP1MFWdI8BP0sZIBS99XEcTP+I1DitX3Mm8VuOKZaeHgX0OEAkaX192
	 C+4/jSpHaQYA1jmPgJI/tfGEMN4cTTTXiiwTrXZR4bjkfUDlN6uj3C4zA2TmnUNRSgjk1
	 JUc7xlwG8TjpX9Rd6851HnTnV6xMu8r8vYWJmb2eY8TRk2i5cBYNk0TZG/VaFa7vmjfDY
	 53NN0nyb2rrwuDjOCuA/98+IjosjptH/eemI9yFIW6h4YO6xgaoTsoHNwaD61Ya0Uaqi8
	 Fw8l/03kItN1MezndYwgx0rC8xkqa7ddfWygkMMSEqFvPSCH9jwbDvuYl5C9V6ZNTZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586256;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization:x-ms-reactions:
	 X-purgate-ID:X-purgate-type:X-purgate-size:X-Notice:X-purgate:
	 X-purgate:X-pfmilter;
	bh=ASw9xItM9ldQmdbNEJXC2jk34gjutEkyXgrTzhBtqRQ=;
	b=igrO1B9dhuRPnV8XglEAkg6Y+JtJFkXpuMZcrQPkgOAvjnqHioHMvxuPLqW3B6SOAnMp
	 1K+z1zShgYSCMaRuUEPQ0F1QspGtE5+LD8KJNcv0QlBJuGluiVZA4bz4tg+gZL/zCeROC
	 irC6/6zXhaIw1s1oeiXgN2A3aa87vx/wDrMYAeq/CcExp855+TJmRC/2pV7v1l2M6BZFw
	 aQridqPcvU28HKPNJ03gZPd/Jo8UVgJbnvQpH7vWvp0/Li9VD7R93LBUI0rWeYZRJYdPu
	 7i2G2j34JwDGVV0NVNEf7yf2YHC7GWsiuM7HdYXL1G+Qi3/v/jytDb/uNPmJFxfHOfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fritz.com;
	spf=pass smtp.mailfrom=fritz.com;
	dkim=pass header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=G4QN+cxD;
	arc=none smtp.remote-ip=212.42.244.119
Received: from mail.avm.de (mail.avm.de [212.42.244.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894E2606A331
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 09:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 894E2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fritz.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fritz.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=G4QN+cxD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=fritz.com; s=mail;
	t=1797586246; bh=vJ9ySeSETkK6kgLgFJb/tCmzSBObkwlqhyyv/ZEhnVw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=G4QN+cxDfyWyoa7xUKnQhxoL9AbemBnJwIiyl7zltLrggaiTDkNrDRjX/uU35n/Yq
	 N8ZMU3FjEp6TDo56pE+h2997PMIWCfe8oa8RG1npb7lnCzyr9I9YJIjeuOd72KMrBf
	 Qwgc468xt71PjAxuAJv3ZTbtK+xN8/msh5A30a7OyX8HFqufqcBrI/0THre/GeoPWt
	 LtLuDrnpK9MwlNtA0l1JC2IkSvUzp4U2fDkcYPtNRDIDnMnfL0LyAXg8hYXEFKPqBD
	 3E6xhG1KwmGXs9AGHeMXvI8aV1ZB27Bxk9ugeudJ6lWfxLzQM5WW418cmd5+hM3jRE
	 ibS9MPCNoT5MQ==
Received: from [212.42.244.78] (helo=mail.avm.de)
	by mail.avm.de with ESMTP (eXpurgate 4.57.1)
	(envelope-from <n.schier@fritz.com>)
	id 6b24fd46-8b7b-7f0000032729-7f000001ecf6-1
	for <multiple-recipients>; Fri, 18 Dec 2026 10:30:46 +0100
Received: from mail-auth.fritz.com (unknown [212.42.244.78])
	by mail.avm.de (Postfix) with ESMTPS;
	Fri, 18 Dec 2026 10:30:46 +0100 (CET)
Date: Fri, 18 Dec 2026 10:30:45 +0100
From: Nicolas Schier <n.schier@fritz.com>
To: Nathan Chancellor <nathan@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, linux-kbuild@vger.kernel.org,
	llvm@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH] kbuild: Move clang's -Wunsequenced-volatile to W=2
Message-ID: <20261218-visionary-wealthy-narwhal-eabeb1@l-nschier-aarch64>
References: <20261217-kbuild-unsequenced-volatile-v1-1-996659b09cf7@kernel.org>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217-kbuild-unsequenced-volatile-v1-1-996659b09cf7@kernel.org>
Organization: FRITZ! Technology GmbH
x-ms-reactions: disallow
X-purgate-ID: 149429::1797586246-22FAB657-E907A214/0/0
X-purgate-type: clean
X-purgate-size: 2969
X-Notice: Whitelisted
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-pfmilter: host: postfix-mx-02  mail-id: B380AA07BB  external: no

On Thu, Dec 17, 2026 at 04:35:46PM -0700, Nathan Chancellor wrote:
> Clang recently added -Wunsequenced-volatile [1][2], a sub-warning of
> -Wunsequenced, to warn when accessing a volatile object multiple times
> unsequenced, which is undefined behavior per C11 5.1.2.3.p2 and 6.5.p2.
> 
> The side effects in an initializer list are indeterminately sequenced
> relative to each other (C11 6.7.9p23), not unsequenced, resulting in a
> bogus warning in kernel/sched/topology.c.
> 
>   In file included from kernel/sched/build_utility.c:86:
>   kernel/sched/topology.c:2008:29: error: unsequenced accesses to volatile qualified 'jiffies' [-Werror,-Wunsequenced-volatile]
>    1998 |                 .last_balance           = jiffies,
>         |                                           ~~~~~~~
>    1999 |                 .balance_interval       = sd_weight,
>    2000 |
>    2001 |                 /* 50% success rate */
>    2002 |                 .newidle_call           = 512,
>    2003 |                 .newidle_success        = 256,
>    2004 |                 .newidle_ratio          = 512,
>    2005 |                 .newidle_stamp          = now,
>    2006 |
>    2007 |                 .max_newidle_lb_cost    = 0,
>    2008 |                 .last_decay_max_lb_cost = jiffies,
>         |                                           ^
> 
> There is a proposed fix on the LLVM side [3] but there is no guarantee
> it is accepted or applied in a timely manner. This warning appears in
> every clang build because build_utility.c always includes topology.c and
> is built unconditionally, breaking the build with CONFIG_WERROR=y / W=e
> (such as with x86_64_defconfig).
> 
> Most of the other instances of -Wunsequenced-volatile found in tree
> involve jiffies, which is marked volatile merely to avoid coalescing
> loads, not because it has other side effects. Those instances were
> generally in old code, so while they may be pointing out undefined
> behavior on paper, they do not appear to be problems in practice.
> 
> Move -Wunsequenced-volatile to W=2. While it does not happen all that
> often, many developers and maintainers uses W=1, so they'd continue to
> see this bogus warning. If this warning is fixed not to warn like above,
> this could be re-enabled to see how frequently these warnings happen in
> new development.
> 
> Cc: stable@vger.kernel.org
> Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74750637fc82dfcc423 [1]
> Link: https://github.com/llvm/llvm-project/commit/46512279b688d3db7fbda7e97420b9a398d1333 [2]
> Link: https://github.com/llvm/llvm-project/pull/248346 [3]
> Signed-off-by: Nathan Chancellor <nathan@kernel.org>
> ---
> I plan to pick this up via kbuild-fixes.
> ---
>  scripts/Kconfig.toolchain | 3 +++
>  scripts/Makefile.warn     | 1 +
>  2 files changed, 4 insertions(+)
> 

Thanks!

Reviewed-by: Nicolas Schier <n.schier@fritz.com>
