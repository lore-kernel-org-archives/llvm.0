Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107005;
	b=Tg4rN4GyKtea+HW+jS/ATSwDjgqdQ2OevzJvDDuaG3OBAws6Q8cEQnYQR/rnxMcyZ+GG
	 2yxxgh9SLsBdMPropmLB6USOcT9iEgTxDOFP1/bHNuE+zPJSZLQv/UmvYdHZSidxokFpH
	 Jt5FU25bcN/3yJArzPF+JPiaomk9LGZ1wAu+urxvnKKBbNVP6+wERwoB/DBz2ad3sfYN/
	 mIibgTpZ7cYeFheht8q4795VhA77S8gddtD4f5/16BSNwrg9f5cE4AEKDRZhzgtodQx6W
	 WfA+Oz6QAzmFh2YhYx3JIv8NAW3/qoKv9ROF5H7mCXu6U024cDR8rao6biV0C5OW/yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107005;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=bEqOylgXKIr/7ins2TprqMrBAQx7bJqKTyd+reo1lwI=;
	b=ULfQSsHLOGP7/ciqw8RLo9BikjJSkBqZpgLYQtlVwhKIJfsRZRypcgEucR0RZr9fOdl7
	 QkrFyDoWlwYsQe1gN4+XX5J1q4pu8NyVINgwtb1YhzktTSKSQ2jV6SD9Ql/U/N49RYt+L
	 XdTJz4cUJls5/sfq51foHov2LuK/vZofhEIOnUK7gjGGjeGeodtC0+DveXN8WaBonCUN2
	 AT30ZmkE6nsdJe/8SQYt25B6QMxf120vT9WUewb1G0WapRYiFF2K3tuK8ZeSaQ4/Oipx9
	 K13EcrvR//QdOwZOqPW4rhLKubhqpZlG71xRxtI984lzrlqNv9+FS0n1Hr1bmSFiAVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wolber.net;
	spf=pass smtp.mailfrom=wolber.net;
	dkim=pass header.d=wolber.net header.i=@wolber.net header.a=rsa-sha256 header.s=fm2 header.b=NZVtF88e;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=gF1J64Mz;
	arc=none smtp.remote-ip=202.12.124.138
Received: from flow-b3-smtp.messagingengine.com (flow-b3-smtp.messagingengine.com [202.12.124.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 040B3606A33B
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 06:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 040B3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wolber.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wolber.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wolber.net header.i=@wolber.net header.a=rsa-sha256 header.s=fm2 header.b=NZVtF88e;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=gF1J64Mz
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailflow.stl.internal (Postfix) with ESMTP id 5D4A013035D7
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 01:36:44 -0500 (EST)
Received: from phl-imap-03 ([10.202.2.93])
  by phl-compute-03.internal (MEProxy); Tue, 01 Dec 2026 01:36:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wolber.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796106997;
	 x=1796114197; bh=bEqOylgXKIr/7ins2TprqMrBAQx7bJqKTyd+reo1lwI=; b=
	NZVtF88eskZsmaWtd4tFTgFA1mToU8AqRMZE7796wCZE1iqvAeqJStJmBj0Ba9R0
	QnIWoB34rdXHlrY5jULX78I6M9Z1qzwWPnFvwJsl8hrg9O/3j82BJhKKtmnCuFPb
	4OBTUuMOi8Du2SrYNSajaa75uAmNiZ2gfN7yb5xh+1kBJFgVPmbg0rYZqoSpTGZH
	YjA98beRZZZOnWK+vBmvOiNLHf2QoOD5L7RkWZ+2rdjiA8ufbK81nvB5R+XyvuiF
	TkuaQvCIm6gUVUvq4lsfqJBkrPmGJ2N2KxsiMK4I6R+NJB2u/05d3ZSop8uWakjv
	uk2cE0iEDDhQCjSphKdg8Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796106997; x=
	1796114197; bh=bEqOylgXKIr/7ins2TprqMrBAQx7bJqKTyd+reo1lwI=; b=g
	F1J64MzGsdTmlnhktWDPVWEYkgkGvEHcF6uLh1CMVhxvDtqloEkR9JfvcGoFCuXU
	QlHmswR1NXbMf5LknEY6W3tQgYr1zI8jNMmyZFYgF2aI3uNQsJoG39hKJUa2xI1g
	nqZOUrD89gjp+VrN6gnW91p6fhAIyFrk/cJhoWFdKRvLHjQ5QVdnWJTWmHdFWeaD
	6VMOhve8Tk19qy5x4g0/b5xlx4nl0uturURIvoMpSBxlUMRxcnJgpg0QjRWzYMB/
	Y1C1wBvMmFvml1pKVgvAXPN5Xn3IhVuMG9AudJGPgUd02/GS/XPC9wWRlPhQHojn
	ehb6alwOLtA+HzaW0XxyA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=wolber.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796106997; d=wolber.net;
	mf=PGNodWNrQHdvbGJlci5uZXQ+;
	rt=PGxsdm1AbGlzdHMubGludXguZGV2Pg==;
	s=fm2:rsa-sha256:Cjl7Hra704pp/WSpGCH80xNGBYlcJhuwNlgHNksPqoPYcmP
	ics8QdqzcgWDaBIZ4NL4hGIVo/QUmDy+rIvuTanmNjTaP4I3ptFez5uKpBgFgBq4
	Z0cUV/3F3qSsQmpvVPqtELfnqtsMtH7FktAphCuCl7Nij9KvsDl2sHTv9MMhouev
	DT5dt/NQ9d77BnLjWp4dWOXpaqVFCf6Xt8M6JwVIUIlq2k+zM+Y8dCF8hP9AGh65
	bRePLqw5xmSv052oBWb4/NX9B50RyYiYTsuhLcfF5joK1vx8FlWSiadTzsuH5JYy
	LjFpdcKWxr6FDWLiHUjbCy8J4iUSZIjseqnWRQA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:zN1twbFteaucMN1V27joluYguj66NiTOK3BmRVP71qs=:d5dB1IBoSVz+XN0STz0li1cKGCtDmB++PisfOY3LULo=;
X-ME-Sender: <xms:82oOaxwTiH4H_Vo3H1HSO8zCUka7HUZA8Yit2RhpsOdlmKBpMStxkQ>
    <xme:82oOa8EeeuKW-t3slMy00VzdVa9_yQ0sEUreKbRa2KZ8pIT0nwwm2C_R6NQFI9h1b
    noFU07vwPXkK436CHHRlVq47Sa46Dggh8CYHaG58fP4Tyf_T42hDKqL>
X-ME-Proxy-Cause: dmFkZTFebYMkUoSd23pxzgcQgMu4JmvTy7x4rZBNGIdPb0C8daLYqfuVeMa60EfjDJj8sB
    Q1hqN17i2G15saN1shj7Xxc29gbf3T/MDVJmUiemZF7j6IgOAKt2focNgUdGMBdEsYs9+0
    fr6c1bUsJ7MPhS+nXnlkH8GTojtWjedJrVvQGVM5r7igwRYoWtHC3R51lGYkM11MJVyIvw
    5aEKTf/wfJMXw2VOrIAd4I8X6qMUHUsOoa2QSL1Ri8PaVfL2O0CuYbsqDk54GgIz/t8uFY
    STwIpx2q+wyNBUsU+w+J2YT6tZW/LMFGghEcNKGxeGyjpgzSnfjB/1PgpuD5iSVN/kFAZj
    IRdiFFDT5aRbQ/OZaFE1skoOPjEIOJnEMoIDyDXM5AKXKsNGFCrplXHK3g/B9Mb/ppld9B
    XuJQmZjP1cJLk1zPHtjCHlmNfpKm9fAoFFb5EnsO1QPruuDSC124ANVKol0tPKVJ5YCNKX
    5PV067D4aXTy4IKGUyjln43JtfL6WcTR3Cs/nwxzTGZ3IoPTlEdMFenrUkAt6oK2fBub99
    U6q81j85ELuX6cPIBHh9hQabci+A2aYd4SmFS4g6iIAMM7RpsUjLVVtRc1onB1HT0y6yAN
    FD3JkPOBIM2zPmfJlmB09sTcwWzXZ77WcGxP7Wb4e/JcXiOHR6IJHqYJkl+Q
X-ME-Proxy: <xmx:82oOa33aU1wrGN33jq_M0nfT7OgD2aTfW8snGI8ys_GJ3QrP7TzE8g>
    <xmx:82oOa9VeG4-HmFkzRI1UktEZNTp4Obiqh234kKWWCxwxqViYAuE4xg>
    <xmx:82oOa8k9Pn73aas8T2lSMyKMBB1iys98vYADyvEgQxjTJ85tOUojPA>
    <xmx:82oOa5jEqpg07OmlFhxw3DyrDEmV-udQxx3zRK9Zw3syG5xt71IVsQ>
    <xmx:9WoOa6_H2lrvfTWKz9vgej_gqcMKymrmrmkXCKodGAN0EIkHaUHMnz7V>
Feedback-ID: i5cf64821:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 902F018E006C; Tue,  1 Dec 2026 01:36:35 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AG55NJAxhLYZ
Date: Tue, 01 Dec 2026 06:35:47 +0000
From: "Chuck Wolber" <chuck@wolber.net>
To: "Sasha Levin" <sashal@kernel.org>, linux-kernel@vger.kernel.org
Cc: "Adrian Hunter" <adrian.hunter@intel.com>,
 "Alexander Potapenko" <glider@google.com>,
 "Alexander Shishkin" <alexander.shishkin@linux.intel.com>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Andrey Konovalov" <andreyknvl@gmail.com>,
 "Anton Ivanov" <anton.ivanov@cambridgegreys.com>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Arnd Bergmann" <arnd@arndb.de>, "Ben Segall" <bsegall@google.com>,
 "Bill Wendling" <morbo@google.com>, "Boqun Feng" <boqun@kernel.org>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>,
 "Dietmar Eggemann" <dietmar.eggemann@arm.com>,
 "Dmitry Vyukov" <dvyukov@google.com>,
 "Frantisek Hrbata" <fhrbata@redhat.com>,
 "Frederic Weisbecker" <frederic@kernel.org>,
 "H. Peter Anvin" <hpa@zytor.com>, "Ian Rogers" <irogers@google.com>,
 "Ingo Molnar" <mingo@redhat.com>, "James Clark" <james.clark@linaro.org>,
 "Jiri Olsa" <jolsa@kernel.org>, "Johannes Berg" <johannes@sipsolutions.net>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josh Poimboeuf" <jpoimboe@kernel.org>,
 "Julian Braha" <julianbraha@gmail.com>, "Juri Lelli" <juri.lelli@redhat.com>,
 "Justin Stitt" <justinstitt@google.com>,
 "K Prateek Nayak" <kprateek.nayak@amd.com>, kasan-dev@googlegroups.com,
 "Konstantin Khorenko" <khorenko@virtuozzo.com>, linux-doc@vger.kernel.org,
 linux-kbuild@vger.kernel.org, llvm@lists.linux.dev,
 "Marco Elver" <elver@google.com>, "Mark Rutland" <mark.rutland@arm.com>,
 "Masami Hiramatsu" <mhiramat@kernel.org>,
 "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,
 "Mauro Carvalho Chehab" <mchehab@kernel.org>, "Mel Gorman" <mgorman@suse.de>,
 "Namhyung Kim" <namhyung@kernel.org>,
 "Nathan Chancellor" <nathan@kernel.org>,
 "Nick Desaulniers" <ndesaulniers@google.com>,
 "Nicolas Schier" <nsc@kernel.org>, "Paolo Bonzini" <pbonzini@redhat.com>,
 "Paul E. McKenney" <paulmck@kernel.org>,
 "Peter Oberparleiter" <oberpar@linux.ibm.com>,
 "Peter Zijlstra" <peterz@infradead.org>,
 "Randy Dunlap" <rdunlap@infradead.org>,
 "Richard Weinberger" <richard@nod.at>,
 "Sean Christopherson" <seanjc@google.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>,
 "Steven Rostedt" <rostedt@goodmis.org>, "Thomas Gleixner" <tglx@kernel.org>,
 "Valentin Schneider" <vschneid@redhat.com>,
 "Vincent Guittot" <vincent.guittot@linaro.org>,
 "Waiman Long" <longman@redhat.com>, "Will Deacon" <will@kernel.org>,
 x86@kernel.org
Message-Id: <4802f3a7-3201-4c67-a91c-5df5076ccc48@app.fastmail.com>
In-Reply-To: <20261125020603.3934222-1-sashal@kernel.org>
References: <20261125020603.3934222-1-sashal@kernel.org>
Subject: Re: [PATCH v3 00/19] Unify code coverage and add Clang source-based coverage
 with MC/DC
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Nov 25, 2026, at 2:05 AM, Sasha Levin wrote:

> Testing
> =======
>
> On v7.4-rc4:


> - Clang 22 with GNU binutils, tinyconfig with source-based coverage and
>   MC/DC: builds without warnings. The payload of the compressed kernel
>   is 33 MB; with the coverage mapping left in, it would be 150 MB.

I have successfully built and tested v3 on x86_64 using LLVM 22.1.8
(including the integrated assembler and LLD) under QEMU 10.0.13,
starting with defconfig on v7.4-rc4 and enabling:

CONFIG_COVERAGE_KERNEL=y
CONFIG_COVERAGE_PROFILE_ALL=y
CONFIG_COVERAGE_MCDC=y
CONFIG_LLVM_COV_KERNEL=y
CONFIG_LLVM_COV_MCDC_MAX_CONDITIONS=44
CONFIG_KUNIT=y
CONFIG_KUNIT_ALL_TESTS=y
# CONFIG_KUNIT_FAULT_TEST is not set

I also enabled CONFIG_FORTIFY_SOURCE and CONFIG_AMD_MEM_ENCRYPT to
exercise the configuration associated with Nathan Chancellor's earlier
kernel hang [1]. I was unable to reproduce that hang.

I was able to execute KUnit tests and successfully extract and process
the resulting LLVM function, line, and MC/DC coverage data.

I encountered an unrelated hang in the drm_panic_helper KUnit suite,
which was resolved by applying the upstream DRM panic screen fix [2].

Testing was limited to the LLVM coverage backend. I have not tested the
GCC/gcov backend.

I will follow up with individual patch reviews.

..Ch:W..

[1] https://lore.kernel.org/all/20241003232938.GA1663252@thelio-3990X/
[2] https://lore.kernel.org/lkml/20261119191038.146963-1-lucid_duck@justthetip.ca/
