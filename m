Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143001;
	b=LkxV92PotTFz2rJXz36f8W87JHoXgcYucqQHFHK17xLDeRDFTM6k57N2/SuGQPjRfRmA
	 QjkpUbIs3pGa6+59Kcfthy6wmAbNWISKftWZD770CsUFwUl4Akc5b5+9WPD86cMsWBrdx
	 tjzRjnm8O1MMjwdCpmDYYt4997pCWdWBgzdO0jPg9BUXhaGsURKbxezX+3l8hOdBpSZFo
	 oY/Z9PuOLGdGU/IbVAgT8wRvVIp6h65eBmxI6xqnoM8hDz4WG1NkOYCC20kevC+GBbG5i
	 OThw6RSYlGZwtq16x6fMnxrI+zt9kIlpFv0zTgeWynvJI6tmFh9h1e0mP6zJY9yo6WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5jD5AqPszLjg2X22l3cJWo5BGJx28lKMg0g44dn/5F4=;
	b=ZlW72asLKtoxrYLn3i2DyZeoaJsmYka1JiZWfNMyokapBSOjTdbwZS2nDWnD0UOEl/Fu
	 WTUM3M7fC9u4+/3oaq7D9jiNPFY3k6XJdiRfgrCTRR4jN3hIPyaLlpweF1kCngpPVoXVJ
	 nwLm3EmDxoDAwS9bbJi/11u43vW8sjyx7ETVAX+JCV4L4twFvL8sSiNKHFPtY+seOPgWn
	 rSyd1Pi/B0mBC0v22c6skBNJzwTYl5bJilhmiT3q/vKrgttBKSaeRnQVefi8hrh6uXM+x
	 1EcwtqJEilSFj7k10GNBe9qumcj18VxYGGfO2XPPKwbM1d+NApoHGmryLN+oG+pIbDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="j8/IxEse";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C17E606A320
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 16:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C17E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j8/IxEse
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55df91cf1e0so569491cf.0
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 08:36:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143000; cv=none;
        d=google.com; s=arc-20260327;
        b=JefHldzsmuLjlN+vxdSpl9sVdyrx6webva0FU8kMUy5hsj/umcWcWQ29dxOZdiq/Cn
         rWO6zcddP+hH1tDT1+G+/oLYU6xzA+TCwNOcr36f+1gxNG1Iu07eIpJex86WLvv8ESlP
         U2O3/RtvxUEBqy9+tPJVQ+iNHLBTCOgxunufHoZPKY1S3kRSBBhRVp16xc0vpy74Xi4H
         Lfa0Oe26ziEv740cznH2qTn1fB4oHg+n3+7wJ7rRqFQUyCMxz/559QOr21ohEV6LM6W4
         gnRaVB2IiCi2Ds+G05Df2cq/2hLzd1ZZED4kfTwPUJTRhsvzT6wodc86rHdYGLFS5pPi
         l5mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5jD5AqPszLjg2X22l3cJWo5BGJx28lKMg0g44dn/5F4=;
        fh=vpGmCHFZ5CR10ZCYd+UhsnsytxK08ugKt/iWHCvArBk=;
        b=jdP5i0/FZJ+skMb0xtoYKybE5CtS0V21bfV8HI8pcNT/QrkzJfRqBwQoQytb1UIYLT
         JIjZQ3aEfMb1OjIaXwFaAdGRDgM9Y6cvoMiuvK2hnk6UJry9m16hUjENSGQrwLC8VdA8
         G/fdDqdj8m3zK9tJsZIGWEHEnjqC9hZWXOp92Nz8HadC6+aryeUqN3HxMcWlAI6gDKDT
         gtTgmnbeDxmxCD+fDdDmBOGvaIfkMvbUGn9TsmOi88zC7vlqwPaTjBNPtFyyvW5rtgpl
         xP8fiuGAOwsNPAqsDLkL/MGfsXbBiRghOxIeEAnl+NePJV2WLdwSDxgBB90UC5/VbRwG
         KRlQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796143000; x=1796747800; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5jD5AqPszLjg2X22l3cJWo5BGJx28lKMg0g44dn/5F4=;
        b=j8/IxEseVDI+L5cHPOUJX5MYFfF3aJuWMONZxMmjKp3pm3ysopJAbAS6ixIOhIIyt4
         E2Y8yEg6mglamDXyqyGnE/AorFhwLLYuYeWCkB/oYpPWHtVlRioFjaF/Pt5CtIW1Ow/V
         DL5lY6s08+LWV4S+4VPS3W46FbaPHi4HFguu6IkSSY9mk7Nqq2DdFIapuBXn9yW91UUS
         G4sYy4ydRprdHzCia+sq+GQlRmOLABYJFG/8FMiVg0WtZ3065noy03jcnhUe+nPyzOct
         LpaiUVijcU0/Ymkw1A88RrMgb/MuE4wejT19N2w10w9GVD/Pgw9TSwPyi04gyMChZOU8
         5ehw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143000; x=1796747800;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5jD5AqPszLjg2X22l3cJWo5BGJx28lKMg0g44dn/5F4=;
        b=f5sikEDaEOl28sHEFXWtbp1Q6f7OLEAONjxEdTSRTm0/wbdR/uwW5h37WMfVGHu4a3
         SaP1tH5Tg8Qbt1qphRpi2gage/wGgNNnSeuC3HD2JeeZskQwTQJHGF6mtLcg2WcOvoyy
         3p+Q/07xH864x2ePAY9wsXx0NRpkGXwWi+ilHiLaA4jOp3cq5qA+LmnRFpgywnXB8rwi
         vccc68UH8o2SJVRlgNH1PsgfApI6g+P2aaA9l5vPWCWbep136t7WSaA9BChfsBKnqQsO
         ZMmnN9HtuoqMQdFT+SDgVPzw7ejrFWDGsAGXm2JAQV6T6enpx9G8uiumKLLtb3Z0R3vo
         HIog==
X-Forwarded-Encrypted: i=1; AL+hErGuFLyCHs8g3BanJ9lvNiIh0pphPDGB3D+9TrqLdwxJQpSVfDYfwGDuEmDFR52beLx56gA9@lists.linux.dev
X-Gm-Message-State: APuU4Z9+TaSl8k802W0eFvId/NOLzEaSr/1a5ZlkAviqT8X6EyfIJuad
	7Tl0PfE7AwKtYRREOvaVHG0wbitojBjJfXterA9wCulutIFgL+bZ+lFkE7he+qy8KPwmdBVtMr5
	E5074wjCX+NRo1c4M/OKvW8r0JuRX/Tki1RRBZeml
X-Gm-Gg: AZFdTZeFI9uGaajyHQgfjesl3TmY6uFP4hBRa9NbafmDull3Cq1vlJenNpkdqwN9oU0
	Gnujliu31RrFPhxwaI0R1ZFGTdzXF9nHH/oz89bdAdIPNlMOSKtlGCaSSA/MWtDH08BlqGwsQZR
	OB7XSEsoFnczciANnRwRLy6mGOs4PtA4h9ecoIYzB+wOvjDqlIlzzA3DSOeyGe7RTNwV0qCWAsi
	kv0ylGb9DTdqRewtxlRH+F2bVQ2Zuj/+0WYjJyft5UMAY36oqXNLy72VGsB0Ny+drJ+ijtTtayA
	g/5riZE8yn8yfSDJRVuXpFXZJsTFitviGdM3Ts4oG/dsJqQhDcwKQSKOpOeUN7A05IBw8bqG4ui
	PmZjn298PRzMnOmcWSiIxCmb/s1DHznqCGIoXud6ar/PgrSu6sx0kBngWRjSfgmiY1WI=
X-Received: by 2002:ac8:6107:0:b0:55c:1ea6:e5e7 with SMTP id
 d75a77b69052e-55d89075aeemr88932621cf.13.1796142999547; Tue, 01 Dec 2026
 08:36:39 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130225340.96859-1-irogers@google.com> <20261130225340.96859-2-irogers@google.com>
 <aw6Esz54Cx2dG5JE@hovoldconsulting.com>
In-Reply-To: <aw6Esz54Cx2dG5JE@hovoldconsulting.com>
From: Ian Rogers <irogers@google.com>
Date: Tue, 1 Dec 2026 08:36:26 -0800
X-Gm-Features: Aa3M54pueIRCPMHI04XmYYPCRUitSxVOFlNkll_7epai4FkslnSODhpyYvkybGo
Message-ID: <CAP-5=fW5r08PAHJxiVKe6=CqdhxB-95p7Ukakx3ow6yOt=UB-Q@mail.gmail.com>
Subject: Re: [PATCH 1/3] driver core: Require explicit initialization of class
 and bus_type name
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Luis Chamberlain <mcgrof@kernel.org>, 
	Dave Ertman <david.m.ertman@intel.com>, Ira Weiny <iweiny@kernel.org>, 
	Leon Romanovsky <leon@kernel.org>, Kees Cook <kees@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, driver-core@lists.linux.dev, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:26=E2=80=AFAM Johan Hovold <johan@kernel.org> wro=
te:
>
> On Mon, Nov 30, 2026 at 02:53:38PM -0800, Ian Rogers wrote:
> > class_register() and bus_register() pass .name to kobject_set_name() to
> > register the subsystem kset in sysfs, which fails with -ENOMEM if .name
> > is NULL.
> >
> > Annotate .name on struct class and struct bus_type with __must_init so
> > missing names are caught at compile time.
>
> I don't see the point in doing this as any superficial testing
> (i.e. registering the bus or class) will catch this.

Hi Johan,

You are right. The hope is to push a run time problem into a compile
time failure. If we have good run time test coverage a compile time
attribute won't catch anything new.

For context, I gave this presentation at LPC:
https://lpc.events/event/20/contributions/2392/
And the series adding the attribute is here, with the first user being
kobject::release:
https://lore.kernel.org/lkml/20261119192520.1983406-1-irogers@google.com/

The patches here come from a desire to try to capture this __must_init
behavior as much as possible. kobject::release showed issues with
users not initializing kobjects properly, these changes did not. I
think there are 3 things I can do:

1) try to adopt __must_init widely based on inspecting runtime code to
try to make runtime problems compile time ones (the approach here),
2) adopt __must_init only when bugs were encountered and __must_init
would have prevented them,
3) just avoiding __must_init altogether.

For (2) it is also evidence that we can add runtime checks. For (3)
the feedback from people like Kees and Greg was that the attributes
were useful and we should add them.

I feel this change doesn't introduce much noise. There are advantages
in terms of documentation and for new users, so overall, I prefer the
change (and approach 1 in general).

Do you feel the change is excessively noisy and creates churn, so you
don't want to see it land or are you just kind of meh on the
__must_init attribute idea?

Thanks for the feedback,
Ian

> Johan
