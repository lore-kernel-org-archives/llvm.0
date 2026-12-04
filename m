Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418470;
	b=D8VCuCzwLPYwAeJF6syyRTgKK2ot2JhUljIEg/WYh8VtEeAuhefNn8p7DDJlqHFU7rO3
	 MQ7U7lokx7YP0SxAmsvlT2zVXWDZk0RoE1afupipNOtUcp3QCvxSApJAOn4jvWplsxb0h
	 7bQf1rVbvH2g+Jmh0jb/h+Z64kEFpSS1rc1O2kVZj3zRqtIPHtNDQGorjIkeNJLQFvR4K
	 51AWbsViMwdH41s0yzIT4DOhiA+jfyAdwI/rpgIanWVqqaPRdtQeuTrb7lVSFly7AZ7KV
	 stqoAw/BLZcyTFym7SaXHWMbuJDXhFNevWG94uMSaQenlTL0Nq+8/kQu0kA9Aom+WIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=7W3rAHJEsS/5rAyB5OkFWxHPIVGDXzLcXtZD90gV8VQ=;
	b=GfFnZQclu9x3wyE3EVT1hWzI39Ik/DdaEQfbIe8ZhWSGX5S9OamAFyGbKtVM78S06UOX
	 qF09Zet5xrw8WxEruiqF8tUSOayPCz3ve4FYY6DE78a5dzhrUBp/nIUNC8nMlZvYhaAZm
	 dXePfX3WgBFhefZi/QNe/JaK6v38KQHRndW3uTPZOdxtdXuO8KilIYfXyifeOtLkOb4DH
	 FNEeZXRwyc7EO7scmFXZXQliDGE4Dn2lp8+XADChhfYStiDiE0jw0GTPEpU+H3gQJQDUc
	 FwW6ApX7vBaILRF7Wq3txKIStCjLdMG+sWcw9oDHBq76wyIegHIGz2Mi4vqDVyTWcwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfN50KEK;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0889B606A32D
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 21:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0889B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfN50KEK
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so762797a91.0
        for <llvm@lists.linux.dev>; Fri, 04 Dec 2026 13:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796418469; x=1797023269; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7W3rAHJEsS/5rAyB5OkFWxHPIVGDXzLcXtZD90gV8VQ=;
        b=vfN50KEKP2pNLuR2ZwwFg08mZO4vba1SgeiTSmbcgmfzYKk5pDyZh1ITBL7yk1KE08
         b/UxQPc/Y/Mj/aLeniIs3uqF8fMDHW3srg0YNx9K6WAb4QbdrZb1wGyust2LTPAX50WN
         tYa8y2PYCg6ywfjDD8XllD29SECD1V6nMZVFpgALojZEIb9ztbbZDAQ1Rg2nzSdaM/QF
         L59EyZ0xqR9x7Pfm8pAyOTRVk+m5DBajlaazIm+6Cftz9zC+NTw+hjsKysm3dkLWjMk5
         7mEi79FX2jIuiHbGQkS6KF0xyIazpmIQTTGFYpBxt0W+4Pn268yXUA3aho+pYfLD5zyy
         T3nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418469; x=1797023269;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7W3rAHJEsS/5rAyB5OkFWxHPIVGDXzLcXtZD90gV8VQ=;
        b=1lj0w+yqIf65GwlynZ4cSd+HWu1FLSkQppf7S6Lz8CSbmwN1b8/CKBk/mgaNl102H3
         CGTJO0f18PpZHUXmiZ61CyBjpbDuJreFLChvJi9cvQ3YfJyT+OjCxYkrPDOEgObZ561r
         pBpPHL8gotiQNkWJcur+bdWLkS24FyHphcRs2+XeTsVrQtG3aL1R93W0Se66FxmACB8C
         lmEmLE2qCFetkkIo10Y/aI7uO9oUQSxjlSeTRKnIlv8Azlk4o99HwXOozmw4QJTHPYXH
         Z6Jmlnpf80ihaLHHNga/VRUUMHBXkJPaPzdtL3Hv8NFlsAFcqzYmMDwYG4+2lzN3xdbH
         E1tg==
X-Forwarded-Encrypted: i=1; AL+hErHQpa2PEu5vSNB4F+anTPFBksaiJsyXV90oo77U3iLX7dusgqKRFYoo1YMJCJ4COyojSZfJ@lists.linux.dev
X-Gm-Message-State: AB4q+uGrE3SxA8b0NcSzw83cRz8xTFPKLOyYiSXBdDHOdsbRjKsw2hgB
	OBCiblwTVYPOvaTaAhE+4Ov8O4n40KQckDSVBknPyoYxqXn7ozZn1u0b
X-Gm-Gg: AZFdTZfETZDiIEiSn1NSd3FJWT4mVNXskwTW9al0KhtRNQg6CQrIwhXQzJcPQx9UhVb
	kON+DV8oljCSzhJ4RcvU7TSAi8zGt+ThT/2IYh8mRo6dQ9yJ5eToZa/+UPRx6tgzc19nCBVl6Lj
	rMe9sd23JTLSlVx/RYUByhmX3Jnug6G5eqg3nZ8+COZ+ksOvoQSLLDg38G+a2lawUssQT9Ie2k8
	nMs1HptrxRFQyuOLvOn2PJXxiGGZzBmdtKx8XcAY6P/qtbTTIsGvcLGnN8LwAxFomjUDUs9m41o
	cZcl3EYWOwMyvijChHPhBb+Nn7GrjtEceahOjSZY7V8I3+VPRtSHeEO6lMLhT66ZDnEfEJ82c48
	pbNkbTOUNXYaJ7/Bj8u/iNnTQqbv5m96rfY8/AsENhPSkhjSBmkyLqiuRN13WBtHyGqr0ZiKBpH
	ATS3moATzwvIfJxsW3s9nngeMAelBiWtXSyDb/q4W9GUMTMeqavjlRiexIiEcgA3SrTkyZl/+PU
	0oWjCxm/9+zO5jAEOsj3rvJXNBRKHNpZXtpJYHTzu4bMlbCoFVWV60/1p3rUbMEnG6OizsPobvI
	EjOwqmIPSb0b1ucsPpz1laJxJhwH5IfOqx7BPSU8ZNeZcc6LHN/S3IZtmRtG3AUT0tkjvxJ2Gk0
	b3+lqE1I0PHe4qbobF+Bdj7QQ0wmiWfy4cRA=
X-Received: by 2002:a17:90b:3d4d:b0:3b4:1aec:3a43 with SMTP id 98e67ed59e1d1-3b5e06628e7mr2672453a91.25.1796418469228;
        Fri, 04 Dec 2026 13:07:49 -0800 (PST)
Received: from localhost ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm2267834b3a.48.2026.12.04.13.07.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 13:07:48 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 21:07:48 +0000
Message-Id: <DNC977G2R8GY.14RSSH4WFQYS6@gmail.com>
Cc: <dennis@kernel.org>, <tj@kernel.org>, <cl@gentwo.org>,
 <chris@chrisdown.name>, <linux-mm@kvack.org>,
 <linux-kernel@vger.kernel.org>, <bpf@vger.kernel.org>, <andrii@kernel.org>,
 <daniel@iogearbox.net>, <acme@kernel.org>, <yonghong.song@linux.dev>,
 <eddyz87@gmail.com>, <martin.lau@linux.dev>, <nathan@kernel.org>,
 <ndesaulniers@google.com>, <morbo@google.com>, <justinstitt@google.com>,
 <llvm@lists.linux.dev>
Subject: Re: [PATCH v2] percpu: do not put btf_type_tag on per-cpu variable
 declarations
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Vineet Gupta" <vineet.gupta@linux.dev>, "Andrew Morton"
 <akpm@linux-foundation.org>
In-Reply-To: <c9a5f5ba-fa01-4dbb-a60c-f93abc5da909@linux.dev>
References: <20261117220824.609017-1-vineet.gupta@linux.dev> <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org> <DNAI9O880A4Z.3AT1X3EJ6KHCM@gmail.com> <71419c88-4411-4962-946e-d01968e44cfe@linux.dev> <DNAPMU4HJ0JT.2GRZYJ1G9KU29@gmail.com> <c9a5f5ba-fa01-4dbb-a60c-f93abc5da909@linux.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 04:00 PM Vineet Gupta <vineet.gupta@linux.dev> wrote:
> The verifier would not use them anyway. It finds a per-cpu variable
> through the .data..percpu DATASEC, not through a tag, and it reads the
> percpu tag only on attach function arguments and struct members.
>
> They come from typecasts: the accessor macros cast to the type of &var
> in __verify_pcpu_ptr():
>
>      const void __percpu *__vpp_verify = (typeof((ptr) + 0))NULL;

I see.
Pls explain that bit in commit log.

> So it would have to wrap each per-cpu declaration of a struct or union
> type, about 650 of them, at which point we might as well do
> -Wno-attributes for the whole kernel.

fair. No pragmas then.

Pls respin as [PATCH bpf-next v3] and cc build folks.

pw-bot: cr
