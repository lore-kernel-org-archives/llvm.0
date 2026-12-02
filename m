Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240934;
	b=rY8tt8XwpYxi8v59Z9xwdlN06DEr3/YxCJaVz7+ZNih6M/OQEdKUHqQVsc1rsrWrZV0b
	 FjgPzGYdBRgqopkzREQgEmduG6wLJB3dYoZ8G/EF0Bqu0Mct/jjWUXtlQlZNDrxSmHJuM
	 WbktILTIiwz5Qc1LlTqfTC00NrlcCqRRlhiUbT062a85NJWmXemCdy7PCta5e5XvyJkzO
	 GUQ8JPqdWGgANgliZ7crreKlpbzU+/j2CM8P9DAhPTEJYMF5qcnrAZ4PSSHJK7SQmSq2G
	 E6dIU43FR1J5OOG7X6/Hu2XKLGuM+lIhnYuxiSbnifqiBy7dTurvCZmEeyUkSxRK3Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=UQU0HDRwxXSmzLL0aUD2BKkkuahs59x3sRJ7BXxwPec=;
	b=NJPa2oq7CFNFDDFcrl/PtiuQAkZ+YPsigxmh9QnwyjlZDiZiKh4BNbYHaHrnIi90U8Ho
	 0llpjBkvRw+nyT6V0KQvp68KqHP3IiDsdkfJaweTbFiGl+jBOmw9HBekOFtMaDn7JZC0i
	 BjaL92+steobf+d99NbzepByeTDi8bgRtPabqTmsv7Gx4m11D1qs2RooGD9Cz8gi1lvFa
	 ZEUL1naTq5TVx1wxu6JxpLUxGiyDIVS7kBf4dUtMybt5jior4Nj23lDwHPvShDv6//JPS
	 BCh+jGMva3aA3J80RaBzMsJxV3tGcmWS7TmVxBSmdZknrjdHmRJboJAQhuAhL8/yCgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vzyv/zcN";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB06606A333
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 19:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB06606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzyv/zcN
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f11330e550so33185875ad.0
        for <llvm@lists.linux.dev>; Wed, 02 Dec 2026 11:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796240933; x=1796845733; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UQU0HDRwxXSmzLL0aUD2BKkkuahs59x3sRJ7BXxwPec=;
        b=vzyv/zcNAUrIYNXEEJv0qu0HtmNOiQyd88qIIz4HnNACtojctjsm8Kr9KdH9gV7jvm
         VCFYsTluQCdTZJJKofM3lG0G6e90UypQMTSiTRN4FCPUHLSRwEjDEeXlYjf46uAEnu2w
         n/rrS9yL91VNLGZL4ASq02L3ISGGApXMrh3Q85k6N7gzH9I2zqX2WvsavwCgUEFvDOYY
         0Oyl6TUJAvymM1iz21cl1zkOQNmKC7gY/zKfWjttNO8+KkbJzXf6i05OgSw1gSZq/j7S
         hS19gAG0yB+Mxyd8nndNtRFhvnTOA1hSEg8iweeypTzC5gT5XGDUQ32SUHCyCRwJ4Ru+
         O0Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240933; x=1796845733;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQU0HDRwxXSmzLL0aUD2BKkkuahs59x3sRJ7BXxwPec=;
        b=NfODzZDX2jPtrk4BOu4CSjayJlky8Q2m/26OZjS5ePASKlPwPaKSjqFT0p0IC5SqOt
         DvxvMbYIk3T+b1x3lnO9ZreACNfrqvFoOE/grMpomX2hL5yIl+we7fHI18qz4jLyAsQr
         U1rh50/MU4tWz+eG+RlyGxK429brgIfPax1HIqnMjjwZnrpNEHQOSGq+dwco/reMlqb6
         SmLztWdyrgUICG4suZw4U0fUgjiY/Ydp2ukCOTvPrX7CS/+EhY4wuy3Mgsy1T0uxjOAE
         ISdQqaaJFxmyjRgH6uyJkVGzRE1qxgbskywNbQunim7QtHzNy8fRGHO8BiDMIB2z3KLg
         OB2A==
X-Forwarded-Encrypted: i=1; AL+hErEIoDkDKZTLvwHHEwNkRFAs0JjbWgfJmI3FtBF7WL4V+4OXJ7y2BNulD8xRVHJmONApRvWc@lists.linux.dev
X-Gm-Message-State: APuU4Z8umMzBwnRodXedl1luKGIG8FUV1kazFvgGQR0obxlIcgH5jRon
	TR8X/PVr7GTV2OIlmMyYPnzetF+LDa1n2h38iY8wHa80SG2SbiggNJMv
X-Gm-Gg: AZFdTZdIAYDhsIY0Jr+Ljalo+rrSbR/P4eu4EleUq6xigTFuDl3ea/CJQEWfdv8Q6Nl
	IcwjT+bMRjbYoWQUgF+75TUthvo8x3wr4QxAIVmV902H6kOuQHoA7WYRZHIBo28y/hj+lF7qU30
	yOT6SfOGoO24h3w7asSAFXDJUncuf53ToqT7BBsP7IAf53yVtc7glyQhtJTA+ClCPCN0+kx7B1r
	ip+NtefVYDoWCm0iRan6eVIerAF/fKtdKsM1IdDO3G8q84eXCGPrIYQe3hSKIL7RRVh46akOpoR
	t+EovQR90/1iEPhZNlUkxg8qZYAOC/71h99uITy5S85sLWQTHvNfjIPFtZiqNaqxMjHsXf+i9KB
	ewDxAjuUGxiEn5CNCp7J/oVTCgIRustDJw8RbhXHhN0PR7MJvpQ+OhNbbAtoxvijs+XgA4BOXwX
	AOJlY6aNWE107a3Tgc4mn1urwNuhI6U1CamKfBCjeIn7Rm4eBpO0JZ3fBYSAZcEgF68ZxSQnFUp
	GCz8u7MX7XbmKKNadpn8Ho6qpC8dMYcc0oDNyaVSPThAPIEVEH7++AcK8v0RSM6qcLcZJE3XmOI
	N5idZwukRZMKeszfc2R18G7zM8RgEC8jzBL9OSpaunf+SeANscPqV+MeVGLhyVQW5TC7aVUOpfx
	ghqEAt6nKMIuVNCHPrTaGJqYM0hzgRXpkBA==
X-Received: by 2002:a17:902:dacc:b0:2f0:25ea:8fc6 with SMTP id d9443c01a7336-2f03f1a47dbmr417558905ad.28.1796240932811;
        Wed, 02 Dec 2026 11:48:52 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c42b1sm206137875ad.17.2026.12.02.11.48.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 11:48:52 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 19:48:51 +0000
Message-Id: <DNAI9O880A4Z.3AT1X3EJ6KHCM@gmail.com>
To: "Andrew Morton" <akpm@linux-foundation.org>, "Vineet Gupta"
 <vineet.gupta@linux.dev>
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
In-Reply-To: <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org>
References: <20261117220824.609017-1-vineet.gupta@linux.dev> <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org>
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

On Wed, Dec 02, 2026 at 11:03 AM Andrew Morton <akpm@linux-foundation.org> wrote:
> On Tue, 17 Nov 2026 14:08:24 -0800 Vineet Gupta <vineet.gupta@linux.dev> wrote:
>
>> and GCC warns:
>>
>> 	processor.h:232:36: warning: ignoring attributes applied to
>> 	'struct cpuinfo_x86' after definition [-Wattributes]
>>
>> which -Werror turns into a build failure.

It's a prep for GCC support.

> Sorry, I've been hiding from this patch because I don't understand the
> BTF stuff at all :( Would it be more appropriate for a BPF person to
> handle this?

The BPF side is fine.
It's really GCC behavior. clang does fine as-is.
It's arguable whether it's a gcc bug or correct behavior.
I feel the latter.

> otoh, Chris had a good look at the previous version so that and a few
> weeks of -next exposure is enough.

I think it better fits in Nick's build tree, since it's about GCC
and less about bpf/btf.
But if folks are fine I can take it into bpf-next.
