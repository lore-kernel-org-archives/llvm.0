Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796148175;
	b=LT4LAPGoVf/1ZGx2i56fOhchkyPxHt48MufnxLMrewdYEwrTxZCtrIbLlGD6+m1Gzb+F
	 nKln+4gpsmom0iF0Tk+DtlIh+47FQqjNSzZDd8vtV/NE6X7ytguWwEr6kl8K9tSa/8FGR
	 rm+ratk9xkvywhXNAlmJjYSHDvVOlnLHNRFbsdsztehkWy313QIZyvP5KQpJhp2wdfXOQ
	 9Q9MqJeWCFatdWhhcE+kTIqx/k6W7qUHeg1n8gAdmRzLFjLJzHcfE3+fgo/qgBm4/zBtc
	 jOGZKScUOndvRbhTU427NELRLWSmUXG9FFEeA6KpagQllz1kSJLjEx61tuLDeTBJTOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9fY6RIcr/203G+SG0My8HukC3pxPZ29sxLdM45Eqh6o=;
	b=ltTG3OUXF0UdUY+PKXgnlK8hpgWhnuLU/Lz+L6+psWKJ6uqAiCLRd+7qV1s4yY8Zzzda
	 6M0aW2SmS2qjFAJQVpxqMtm28k00SUeMom/UivsDm97TsbsWxp8eRR5xbwa4RjA7HOXE/
	 s/1kTccAs9NhIq/Mkn7z3ThGIqaNJPvH0qBz+n33IpO6MUF75+RgvHmMFiw2LU1w8tFx9
	 Zk2jVkdu7MUBZg8OxG3IkcIub4Yezxuo1JBaxSSOAT5jmxvFZmf0fxb7tamCqejTlhhMz
	 jlqSBZTijzGN4XnIQvBBAf76yi0SsvN7e4Rj+zJF1VbI0OqTYr+j5VDw8AleVxu+rXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oL0B2bKu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E86A2606A31A
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 18:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E86A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oL0B2bKu
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-54492d8a988so3041651cf.0
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 10:02:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796148174; cv=none;
        d=google.com; s=arc-20260327;
        b=EnvuFt4OMEZNMFUEy9+l2dxO5G4x2SNIsZKAIb9lknsshP2eVFhbVKNK+6zxTyaAX0
         se6OsTxFhZ6/5vcSd7YrAcGG9hcTX83XL9E/hoqe4tkBLqWnyy+3x4B/dCnyjb42K2/w
         O81xkNtWOnFH07gnuu2YzzCjTe/20Fe9YrehsRY5J+zQcGcPv5gWIeNH/GsZGpTsN8EI
         wlqqjjLP2OkSCPbaNiL0PGLIWwP464MmaWJDIMdvgo3m3VkqdJYUp/5yVzjULmKJjix6
         x4GULcxZB5Z9iz0Y9RSyImMkDT49n3jO2zZ+k6ZGcD3FRar86n2iIpXYXfJKj4RNFJ7m
         IsSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9fY6RIcr/203G+SG0My8HukC3pxPZ29sxLdM45Eqh6o=;
        fh=TWp8y2Meq88IxJf+NRU1+apfGeyGssQqwyScTXjJ3/I=;
        b=o6eZnB/JC+9/3Zd85wfIZ7BYx2zg50fGJVhRh3wnvQxUbgJAI38ZWxmXLwiYnzAZk7
         RJSN7c/cgFii3wLQOWFFwGxoTkt+EajpKcCfgPnpEZlmPCPJrF10OjBEsKnGHWyPZHpm
         4QmnK+I7ooM1exw/tbcmRj9mMHhDaE5sLmMspZX89Nds8BdWo+9YRmn6mylk9umiNbuy
         yKCLaYLh1nILbKIOQaoAt2JjjnOjet2Y3hRwXwguaHQyCeck/cUYzk2AdrHBRtx8Jl2K
         nDQxdHiTKkOK8ElB2RQaGLzND69fAYig/E6FOfqQtpzrrQuwphb95f2/5gL3BIdg8mFn
         qETg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796148174; x=1796752974; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9fY6RIcr/203G+SG0My8HukC3pxPZ29sxLdM45Eqh6o=;
        b=oL0B2bKuqgqRTl8qePzOERPmLOSRphR7H9oQlchs9eJr+QNb3t53r/02preFSViDvq
         fpM+/q9IylTEU/MiahX/JhGdWLY6qmp2NWUz/hz4gufjoGNpAS2+DvMls8WAZuD9MCwn
         KOM3D2MhpON2Feaw7k7cDze/2dqGy9kL47FL53Q0rlmsXgPg9tG2dVndHHNnZDOjcBQ6
         uAdv5hwgLp21lz4/AU0w3XE6PDMUan4OmKzz8qtef31lUZwT5aYTRQLaiGCcHhbaoWTN
         SMGhR/ORIjbsOkStBKleOyzi7yahVLV3XbAWlyHpPEgf9mJ1hmi+/AAttrpPHnc0bi+5
         FePA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796148174; x=1796752974;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9fY6RIcr/203G+SG0My8HukC3pxPZ29sxLdM45Eqh6o=;
        b=B98oV86TaF4yKxBC7ak0zRkjiDlKmYH5CXAZKZAoxPdrV9fqFsBGSDGAfmkUYU1ztm
         PQ8zWKnuZnIHoaKHpWbNiHw/Ha838kbGL9WWpA4+abDXbvjFS3ZTUHjzNdcUuJof/y8d
         YVSobNNUUxqV0cT6chl8wMqoLcITG7nqVFJbawkJ++Jdf9wZKRWgnrIfTtGBYsfOBeM+
         4/tzslWm8aXc1UFMM5UuI1+sHOEvv1szXYM4C/BpxjSmZ8eq0ffMGv8gIeOrgpEgCm84
         WcBMFmKiV5oJjftnVc9CFInok1Pvi9bFxBPnsgYoSd26HLN+DOJjhL6ChiKGprME8sgj
         0e8A==
X-Forwarded-Encrypted: i=1; AL+hErE0qPFDg94JM//Xm9khKZZ/okoiub/aL7bEXczwbtxnTjuFvzD1mr0fm7JS2RK5FMbxkBB9@lists.linux.dev
X-Gm-Message-State: APuU4Z+YNr4wxuAA5umA3hcxmwkmM7i/Q2LXniRPMskh+O5n/Aj6GPoO
	7DccDVlKrtkrDUpm96w/YgJjqiAHI6s/11pvqkweS2l4gJkH+173X/bJUzsaYo/9ujDpX7jOHdm
	4OY8iZEjBX2YkUZZcyqO4VthdVD3XNEDLKnKbG8sP
X-Gm-Gg: AZFdTZdICwN+pSPY2fsGujiuVh7KlILhkKLG8NQLTUJvuOTAyCGKAi4ljVrarK/2CXa
	3szdEWSdBBSlZozjxwFjZ/ADUBvsqC0+hS34tGy+1aNmhGqmC5M291cERMbupSzTxcOuTIyWPVA
	PfSExWtxbnYletXddEyQm0nESJsC63ItPKfjxvvkbS6U0v6qcJsUVHMr+q9zm76bTZgHPKoGG9u
	pDRzUTnWFJPj3f9nD2zR1/WikpXkvMbW7YqkY/+8hLVhc+nQz90timmsyUccboQIFBaWiZKFOdr
	e5yvCitrI/rRKtMWr1zYuv1bS3xBUMKi4rXykOs4mCUzJG/Js0j2yNadc/6Q44dV8y5cN+eyVE+
	16tIexqIFNTXJYgpd9brU6nXB8r2ELiDLCQsK0vc3oZOGhLFuR5CSHfD3SVuZVs14ip8=
X-Received: by 2002:a05:622a:820f:b0:55d:c011:7a75 with SMTP id
 d75a77b69052e-55dc0117cb4mr84295901cf.10.1796148173129; Tue, 01 Dec 2026
 10:02:53 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130225410.98349-1-irogers@google.com> <20261130225410.98349-3-irogers@google.com>
 <91a23265-b2ae-4ed0-9593-d31d19a62b72@gmail.com> <122533eb-1d79-44d9-85c2-5b7977f02f08@roeck-us.net>
 <CAP-5=fW841OMppUnPFhQHruMJdgJvKQtbCN9SPCp_kDrwu3z5g@mail.gmail.com> <58ddcba6-d1be-4c4c-987d-eb7170dc716b@gmail.com>
In-Reply-To: <58ddcba6-d1be-4c4c-987d-eb7170dc716b@gmail.com>
From: Ian Rogers <irogers@google.com>
Date: Tue, 1 Dec 2026 10:02:41 -0800
X-Gm-Features: Aa3M54q53tYlyygF6z7nMX5KgDrNj-mveL37Uw3ablZQj7Ir9xEUlhT_EOf5le4
Message-ID: <CAP-5=fX4D3__103FD=LFoUF1khdGEWthehyUi-GvS-=AbtYtyA@mail.gmail.com>
Subject: Re: [PATCH 2/5] watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops
To: Matti Vaittinen <mazziesaccount@gmail.com>
Cc: Guenter Roeck <linux@roeck-us.net>, Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Lee Jones <lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:43=E2=80=AFAM Matti Vaittinen <mazziesaccount@gmai=
l.com> wrote:
>
> On 01/12/2026 19:19, Ian Rogers wrote:
> > On Tue, Dec 1, 2026 at 8:19=E2=80=AFAM Guenter Roeck <linux@roeck-us.ne=
t> wrote:
> >>
> >> On 12/1/26 00:03, Matti Vaittinen wrote:
> >>> On 01/12/2026 00:54, Ian Rogers wrote:
> >>>> watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
> >>>> watchdog driver module from being unloaded while /dev/watchdog is op=
en,
> >>>> and watchdog_release() calls module_put(wdd->ops->owner). Because
> >>>> try_module_get(NULL) succeeds without incrementing any module refere=
nce
> >>>> count, omitting .owner =3D THIS_MODULE allows the module to be unloa=
ded
> >>>> while the watchdog character device is open.
> >>>>
> >>>> Set .owner =3D THIS_MODULE in bd96801_wdt_ops, found with Clang's
> >>>> require_explicit_initialization attribute.
> >>>>
> >>>> Fixes: 09dad69757b6 ("watchdog: ROHM BD96801 PMIC WDG driver")
> >>>> Signed-off-by: Ian Rogers <irogers@google.com>
> >>>
> >>> Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
> >>>
> >>> Thanks a lot!
> >>>
> >>> This made me wonder, would it be possible to do some macro-magic so t=
he .owner was automatically set upon driver registration to wdg-core, when =
driver is built as a module?
> >>>
> >>
> >> Possibly, either by defining a macro such as DEFINE_WATCHDOG_OPS,
> >> or by moving ownership out of watchdog_ops (no idea though if/how
> >> that might work, and it sounds complicated).
>
> I was thinking something like renaming
> devm_watchdog_register_device() to
> __devm_watchdog_register_device()
>
> and adding a macro
> #define devm_watchdog_register_device(...)
>
> which fills the .owner with THIS_MODULE and calls the
> __devm_watchdog_register_device().
>
> Not sure how big of a hassle that would be though.
>
> >>
> >> It might be simpler to just add a check into the watchdog core
> >> and ensure that the owner is set when a watchdog is registered.
>
> I was considering this but if I understand it right, omitting setting
> the .owner is legitimate when driver is built-in. I couldn't figure out
> how the core could check if driver doing the registration was built as a
> module.
>
> >
> > Hi Matti, Guenter,
> >
> > Thanks for the review and for applying the series (and fixing up the
> > extra Fixes tag on patch 1)!
> >
> > For preventing missing .owner in struct watchdog_ops going forward:
> > __must_init (wrapping Clang's require_explicit_initialization attribute=
)
> > just landed in driver-core-next / linux-next for v7.5:
> > https://lore.kernel.org/lkml/20261119192520.1983406-1-irogers@google.co=
m/
> >
> > Once that reaches v7.5-rc1, adding __must_init to
> > struct watchdog_ops::owner will catch any driver that omits .owner at
> > compile time on Clang 20+, including built-in or unprobed drivers where
> > a runtime check on registration wouldn't catch a NULL owner. I can send
> > that one-line follow-up patch once the macro is in mainline.
>
> Does this work if there are drivers which can't be build as modules, and
> which are omitting the initialization (assuming that's allowed)? If yes,
> I am all for it. Do you know if there is a gcc equivalent?

Sadly there isn't a gcc equivalent yet. With __must_init you can't
omit the initialization but you can initialize to NULL, which at least
requires a conscious decision that you want to omit the
initialization. You can use __must_init on structs in kernel and
module code.

Thanks,
Ian

> Yours,
>         -- Matti
>
> --
> Matti Vaittinen
> Linux kernel developer at ROHM Semiconductor
> Oulu Finland
>
> ~~ When things go utterly wrong vim users can always type :help! ~~
