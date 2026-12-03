Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261713;
	b=sfVP88T+Qc1woWihqI7WO2wg34f2t4yVkeOrzYbJPVOJNK04r1wQGljGPoDZxMOl2H+G
	 mB/eWSrH6s6oGeRbIvWsSgEKK5DhS6Uekf9rq6dNWm8p5B7adnoQCwo/hrybXuV+jQ/5+
	 dpznqQ5zp0IPT7PlXd5nrnCbcTUUsmQnx/B5849B2Og7c7gDvkg+nbEau2twuRVAk5SjB
	 OAMchCQ0YFgYV1F+EV6laKFqgiw9tbytkhctu+9znhImtPbLtnKxRuFuCkd6X8LH/93br
	 Bcp9tc9O22LsoVB7K92th0NrNsaVB0lUsC4ic1M2rJliGOn4QnUWC6bs+sht5LUMIIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=IwS2ejav5Uv+ThoW83yrA8sXEwM1wLiJSIGSbSSom34=;
	b=R2Z4QmT+HYQIzAUMhwSWrUFh6wljhUNxvOWNQvKqLz/RwSDViomV1Tp3OWilIj8WZ/uL
	 Vu0D12p1FiPL7MT9SjtWYPchCUwH2uGnm5eQOJVteG2OQ3XVo+QTkFMTpyCJTJ+BUutLv
	 XYU3k+JbNW9ObGZF4T3zZIfal0tYAqDVQxka7+sAmLL6oVbpaEerAeWLLA8VwsA35OQ/9
	 dVo7BMb9euA4pAHAU8r+AY/EhDv8sugC5+Krr1sLK6ZZJuD/VnKFcrlFAx+CQhy3KhPBf
	 aut7GPPNYwTky09K1BjHqqs5Mw75ERiD+30w7VDZsuw64ZIi3joJ+trP4tjFV0rTimQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWsKI6aQ;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB088606A332
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 01:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB088606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWsKI6aQ
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cdece95eca4so2859510a12.1
        for <llvm@lists.linux.dev>; Wed, 02 Dec 2026 17:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261712; x=1796866512; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IwS2ejav5Uv+ThoW83yrA8sXEwM1wLiJSIGSbSSom34=;
        b=uWsKI6aQgXlq4vfXof5L1ZndRREwTsF3cAZcC2DSYKYds1ctkT63sWPn9PY5oR0Dn6
         uetxwpjdeHUmuavtUMMIddWQtDKnnc84BM+KFsyEXWs8MJ+drn319FbuiMjMiWZ4SV0c
         BX3fvHpA6NvzLBw5s6/O48QWFm278fbYWcolJ/tNQa+enxEkn4Hjd2C3mmaG0b5AJWBY
         RMLwqRUr0/Tm6LvAy82/lyY9Uw3esewc4qAjVvQ1o3Is7b3rcC6Pq6Bp1myPL565YQUe
         hRESvwkiLwyi+1vfpN8+6Gr9zTRODj59R28u7Qs3ksLU/kwdFHLmgDa67mbZBRTvuJzV
         qEUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261712; x=1796866512;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwS2ejav5Uv+ThoW83yrA8sXEwM1wLiJSIGSbSSom34=;
        b=dCLi5abWKfApZYqIAywxE7s1p3/Pg+py4RW6LT0iv6MkXwsu18nYoTRMoyFuTHJCsU
         4ByMM13HakIQ7i5YcajG47/vjAXANWfPf2DlYpIzHf6UBoVMTSGxaLE65EjB6o+/W/+r
         C+oOj6kQEr/rzw1Eq5jUouj+0RsK+KU+83XnrNFkpqmTvxxtiDOTiCgT7IzhcHKfNGvi
         CpC0nCdJnZJn5nqLMWwRyLWN5Bq9kYBReQRZPpjU1COIIXkYHbRS/s4GD6SGDmT3TH2G
         TQT+P/ay9SHzuAS7v7VI9UjJ/Wp0fNyUoTgLKDhBQrr5Vqif/4Axzz24W4RBN9WVsGgK
         kaJA==
X-Forwarded-Encrypted: i=1; AL+hErFU9VfrxjB4J7/SDp8zLqKQC8oKpakrtYZBakHHbZ7Upacl1xRBvRZKVV6O3PUCBy/9VEIO@lists.linux.dev
X-Gm-Message-State: APuU4Z84KtiVKJRvslbfUyK1a989O0oBf65xoHnmmwJ0x2vsadczsQxD
	3bo3HpNItpkQIL3ij6amjUTyFKfAD+8eKmeERVsQvGrLzNet3xhLwGGf
X-Gm-Gg: AZFdTZcz1CL7Cp71glh+wTMO9aquQ+cG3N0hm5w55vNdnqpKWwIqoxGnISCVmr9kKQF
	8n7iDypGyg4vWPhAlIeJs/iqiNJemVufnraVw+/2JBEivB7zq1cjR6MMRUqBqV3TiaZgNFugB+D
	wspH5SGSBCMx2LKmFfrR48iwYnxLLnmVNb37s20UblAx/Z7bHmQjvEW0rrpnYSKVeAlp4wI/PNl
	6caUbz8/ljsVtVClk4MWfOjJIu+t4euN0BvA5amFlZDpqVpPFDca/8r5UFu0LJGNfPW2Fdo+r4Y
	svRQDhsm4Bx6gwiJYcUvBrcMSajWGtOPwEVe/grjUydIV24HCbZsgRWc4QhCtSbGsJ5zelBH28L
	JvD6x4kXyeNtNHjze2kZjp19T4ceqoFDWfYLdQZ6z8epp0lpu9ywPwGhx+6DSg/87bW/Y5KVPtw
	b+UsHPAk3BxV/NwE17oGUKYr8ydGstetcQmde0KCAkSpXsO87mdtbX8JEjZE8d2XZizF/+bgIMZ
	ydj2cyp+erAIDO4wDb64zXFkNlP+/xiMmngsNnTRbudo0H0fj4YT0QMyrluQdgwKvZOdFjOVR1N
	RWuEelgFy25X95zHISRxGxR6cSAFgvHx4wlRL29Etxd19FAZrVCgoEPkdS0kyjcfKyAW+ae7PJu
	G9ahWPlUaIg9YLDS0gexBy8iGwGhHqirJBUKJAJGMfJs+89cgnndpRGe8
X-Received: by 2002:a17:90b:3a45:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3b41cb0ca88mr38728415a91.53.1796261711940;
        Wed, 02 Dec 2026 17:35:11 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c78769b4sm1638345a91.10.2026.12.02.17.35.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:35:11 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:35:10 +0000
Message-Id: <DNAPMU4HJ0JT.2GRZYJ1G9KU29@gmail.com>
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
In-Reply-To: <71419c88-4411-4962-946e-d01968e44cfe@linux.dev>
References: <20261117220824.609017-1-vineet.gupta@linux.dev> <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org> <DNAI9O880A4Z.3AT1X3EJ6KHCM@gmail.com> <71419c88-4411-4962-946e-d01968e44cfe@linux.dev>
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

On Wed, Dec 02, 2026 at 12:04 PM Vineet Gupta <vineet.gupta@linux.dev> wrote:
>> It's really GCC behavior. clang does fine as-is.
>
> Because clang ignores the construct GCC warns about.

For the variable, yes.
But clang keeps the tag in the type of &var.
this_cpu_ptr(&var) gives PTR -> TYPE_TAG 'percpu' -> T.
So this commit will remove 140 such valid tags?
Doesn't seem fair to clang.
I'm probably missing something.
if not should we push/pop -Wno-attributes around that one construct?
