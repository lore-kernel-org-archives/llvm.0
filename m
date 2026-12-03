Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317792;
	b=LlHY2XASWJUqS3HIhpNhEKT4VZ340WBx3feo+J18f8C9pC/Q/t+or4xvwkV8E2YoEebM
	 fcMSmJqFuXYL+s3lCcGqQ+H1MMjnM1FXghlo+hCm4lMZM+e/n8B3iv63WMU3n7W1z8npS
	 GUjTiOmGL7NFzZSOzMG4AEElwN3CxEtHSLZs1Sme7ywOIzC7Or7XS45ZZdp2wQo8rc8CG
	 3pupWHdZrEADZB2xP7RInB2IEtQ1kDjyBbytcysOGTwsoX9R4lbcsaHV9HzQ7CQ2mQEAs
	 hB4DA1z/aHewkTExFjgcf682dwAPb6s6ll5crM+BCen3C1P1FUELoI6iPjyXGXuR+cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6wfDSBSvYPgbnPX/IMDpHMCvuolkErrcQz4fZovcGL0=;
	b=R2mYe0ZgSy/lZmBaEYTKKssDjWaZ105dquXCRXAPIhD9KybgZEUKHk6OTHDs35ROWH/Q
	 m5cFm41jofL1+syJIPdFkgpkU0EtnxzFXabytC2QR0gk4AkJ97edR25kAA8MLBR2uVH8L
	 TZBeNPo5HP14Qgqcefw/I4AFkHBa7dDGZDIJDZBzFUCl9HUY0XmStMnPbI9eub6o+RGaA
	 OT6mux+8br+YRnmtQIimD9Aec0XGjXGEi62pf15F0N/uAvzTWRaxQf8xtOlW6N6s2De0M
	 IEAq3R8MrPGw/97g//rYWdOQIJhfRsPFRRGIM4J2A0/atPDi87TSYZeXSr75KGwsMdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HmRTrgmz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BEE3606A32F
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 17:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BEE3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HmRTrgmz
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55c7445cf85so327481cf.1
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 09:09:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796317791; cv=none;
        d=google.com; s=arc-20260327;
        b=Fih69a4eh1N09hme2zRc2Ht+n4QMnobG3N6QEvwBBixa5FzcX9VsrjFler9Y04Do9q
         ZESqr15pUJcCmir0ExIb3AqtqPe77w/sb+PJQ76+lIcQGbZelNdBQusQ8IPnQw0sGId9
         vFXV/4Kx1OFqRasUTxgmXduOMIVBfwveG6ZmN2vkSWQb7sDwNXMz7FD2IIqCGutoiKRK
         8rlRHZ+CfDgarz1OMk/4LRUjwOwtWDXcG9iVLEoPwBdPnm4IWYUWLmG+PBoV5DxgNoMn
         tSldzaEYeO9GKYD9w5yasFMp/L9s6t/ZzkNAHzu4CXl2a5Pr1837GLH2TSZBMh5wuaUi
         f6wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6wfDSBSvYPgbnPX/IMDpHMCvuolkErrcQz4fZovcGL0=;
        fh=0BlENYH00RU8hy87vjQz7caCRQYcIPH17Z4OYf7bZUE=;
        b=sxKiiBCmvxiJD3EbV1mMDcToEHQqATXzJPyzGRjUMealAF8b7DRUBDjXloGT/iRR4F
         9WFCOW7w0cbfJBaAiT6z8ZJfXo19CRw6WhCY8c8klkf0CwRsYytFylcFyxbOeMTiiuuo
         yd2MZtgK0lQqi+WOQd1iOaZQ5g28HHAdQQzMmw6qoscgq1lrj1wcIA4pk2nFRsKVEWfT
         qUHBXEwRI3q/pRHIv2RvAK9Rm+vUXsxfXSYN1t+qELubafZ2HCC2Ewe0a4qOLGMAZWiX
         uinY23/7eK94lGIK8Us6Mo6D5fV8LM94c1agwrY5cV0WsvFr4edbGtoB5hUyca/hU7Km
         Yh+g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796317791; x=1796922591; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6wfDSBSvYPgbnPX/IMDpHMCvuolkErrcQz4fZovcGL0=;
        b=HmRTrgmzceNpT8MyB/5lLFmwuMJDwF2t6KT0H40PNSbbsLCgnrkR1zUTjZulKEt4gw
         zaq2HAAqnU3Jrem9HeFo/CkP6N/Lj6hGN/Gj8/89hqVMZe36HADgvMT5J6MBMm9bFMhi
         Xsjpbsz4Afyzj/U2KReOvKwzGoUk2KpcassoPyR8egllIjm6OgnbjhmH0cSTQ8zsa7th
         BNiOrsnfUvKpyPpJy6zYDvzkoZHHA7XgpQonT71Jv5QfJKWP5bH9LlecS0Nk+oe0yEsN
         ISf04U6gWZ2Qyg8zMwX54cxQhJ+HrM3bfhqtIibt/OXgtpYLEDBs2a/EjwlGQPy5odAK
         NjPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317791; x=1796922591;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6wfDSBSvYPgbnPX/IMDpHMCvuolkErrcQz4fZovcGL0=;
        b=efIIZiLR5FlSwOyz01zT2lvlLG67Xkccj0juD2EAgswofUMEYr2JdzFwBzv7CS6nhL
         0ipkj1kchAHVYdsp5Np9ySMPOp8A12kQqo7yusUzLs5yK1EWW02s/PucqOPgnr0nVKze
         VHFYCPaSjd7m17WLWmVSqcEesrg9cRYuak5j0XNBmztivHcdsCDdRE6hM1g97MRZ/4qG
         9AgGGvWZ9yXFl1vMFuD5aIU9xkTunRU+MC6PN5upqq/LpjyFYWHfAwr7NOse7L1ODwNF
         hi1S5lg9Nx5Jr7x0MwwakfBj/4eHEOKTAJWiV+Y2AzCi5nbbCNanvJYK3SHUFK0BX3VD
         1laA==
X-Forwarded-Encrypted: i=1; AL+hErHkfz1HS23bShDJEeZU4GpvHEMcTZwNDsqYyDMqIlU9I0iYBCHzsxh/cN1zPNhkNIZxqVqd@lists.linux.dev
X-Gm-Message-State: APuU4Z882x6IUPtMn1szEY4/j6Nv1iLn/YpHdF+j4xQpg/sJSi3HhUF+
	W/TyltpZDidI3ZkzHEZVpbkPgUdVw9XDgGetJJiwX988UMxkk2HDF2e4WfpZibmf9BVGJz2OAsT
	8JyZZ9j6I6Ft3BUryInC0ZesuB3f7TJl+/DXMFKMy
X-Gm-Gg: AZFdTZfZdk1fZqrfkWQjZG6U8OpEIDNipWntzuZ9A9TaZjiNFWtl6/w+eCuma2VdG65
	dSV05YLBiblwiTpPJX2ZwHENPl6b/nresaT4SXCM7kk5bxsGhKnbENWWqBMW5ZlYQxt3jUWRNtz
	686w7qNXyBOwKHDiYB8hwO1hkNLURpsi2c3JWBBkPtSaPWl08cPXT46AwD8uX4hhCDYnTXfOakC
	waUom0NZHQ0oLJMrQRS4onkg0EqzNYND5MoeRw46zQq4Z5MyKyogfA7DlKFZrzYS1Xmsub/VOGi
	2hWDcAUEvWLb0W0z5UNnmV5Y9On0PSXFopujv6tQxqVp43us0V70wmdZ5RTxt+yfBV7M0QnSStf
	Ei6Fn24rY+YQv4+Yg2ZxT17+dh/Dio+DWUJNNQQXC7A8lXo7QsfwAVLQ3Ib7U19kS3PTU/C4pn9
	rzW3cXUeAUHg==
X-Received: by 2002:a05:622a:1f94:b0:55b:ce7e:e65 with SMTP id
 d75a77b69052e-55e29b9934dmr14678461cf.12.1796317790603; Thu, 03 Dec 2026
 09:09:50 -0800 (PST)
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
 <aw6Esz54Cx2dG5JE@hovoldconsulting.com> <CAP-5=fW5r08PAHJxiVKe6=CqdhxB-95p7Ukakx3ow6yOt=UB-Q@mail.gmail.com>
 <axE8lZ5r-p3VX0ff@hovoldconsulting.com>
In-Reply-To: <axE8lZ5r-p3VX0ff@hovoldconsulting.com>
From: Ian Rogers <irogers@google.com>
Date: Thu, 3 Dec 2026 09:09:36 -0800
X-Gm-Features: Aa3M54oL5MAhaTS8WmoLRPM8ttSqmpCxkYAR-rtVqXjeCpS7wdcDREov1NTdUs4
Message-ID: <CAP-5=fVOXVc-52NT3DDZZsKxEyQt8v1YqhL8_S0WABS_ru55RA@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 1:55=E2=80=AFAM Johan Hovold <johan@kernel.org> wrot=
e:
>
> On Tue, Dec 01, 2026 at 08:36:26AM -0800, Ian Rogers wrote:
> > On Tue, Dec 1, 2026 at 12:26=E2=80=AFAM Johan Hovold <johan@kernel.org>=
 wrote:
> > >
> > > On Mon, Nov 30, 2026 at 02:53:38PM -0800, Ian Rogers wrote:
> > > > class_register() and bus_register() pass .name to kobject_set_name(=
) to
> > > > register the subsystem kset in sysfs, which fails with -ENOMEM if .=
name
> > > > is NULL.
> > > >
> > > > Annotate .name on struct class and struct bus_type with __must_init=
 so
> > > > missing names are caught at compile time.
> > >
> > > I don't see the point in doing this as any superficial testing
> > > (i.e. registering the bus or class) will catch this.
>
> > You are right. The hope is to push a run time problem into a compile
> > time failure. If we have good run time test coverage a compile time
> > attribute won't catch anything new.
> >
> > For context, I gave this presentation at LPC:
> > https://lpc.events/event/20/contributions/2392/
> > And the series adding the attribute is here, with the first user being
> > kobject::release:
> > https://lore.kernel.org/lkml/20261119192520.1983406-1-irogers@google.co=
m/
>
> Thanks for the pointers.
>
> > The patches here come from a desire to try to capture this __must_init
> > behavior as much as possible. kobject::release showed issues with
> > users not initializing kobjects properly, these changes did not. I
> > think there are 3 things I can do:
> >
> > 1) try to adopt __must_init widely based on inspecting runtime code to
> > try to make runtime problems compile time ones (the approach here),
> > 2) adopt __must_init only when bugs were encountered and __must_init
> > would have prevented them,
> > 3) just avoiding __must_init altogether.
> >
> > For (2) it is also evidence that we can add runtime checks. For (3)
> > the feedback from people like Kees and Greg was that the attributes
> > were useful and we should add them.
>
> I can see it being useful for fields like .release and other callbacks
> not used during registration/probe, but for the first two patches here
> it really only helps a developer with recent clang before the very first
> test run (e.g. in the theoretical case that they forget to name their
> new bus or class).
>
> So maybe start with a variant of 1 by adding it to structs where there
> is a potential benefit?
>
> > I feel this change doesn't introduce much noise. There are advantages
> > in terms of documentation and for new users, so overall, I prefer the
> > change (and approach 1 in general).
>
> It does add some newlines and clutter to the declarations, but I guess
> that's not too much of an issue.
>
> > Do you feel the change is excessively noisy and creates churn, so you
> > don't want to see it land or are you just kind of meh on the
> > __must_init attribute idea?
>
> No, I'm fine with this. It was just seeing this applied to two instances
> where the benefit is essentially zero that threw me off.

Hi Johan,

Thanks for the clear feedback =E2=80=94 that makes a lot of sense. Focusing
__must_init on fields not exercised during basic registration/probe
(such as .owner, .release, teardown/error-path callbacks like .remove
/ detach_ioas, and flags/masks) matches where the attribute actually
caught real bugs in-tree, whereas class/bus_type::name and
auxiliary_driver did not.

Going forward I'll follow that "variant of 1" and prioritize structs
with clear non-probe/teardown benefit (plus any registration-time
fields subsystem maintainers specifically ask for - e.g. Guenter asked
to mark both owner and start on watchdog_ops once __must_init reaches
v7.5-rc1: https://lore.kernel.org/lkml/0cb20041-13a2-4b10-a019-facefe8d18ee=
@roeck-us.net/).

For this 3-patch series, I'm happy either way if you/Greg/Danilo
prefer to drop patches 1=E2=80=932 and only consider patch 3 (fw_upload_ops=
,
where cancel/poll_complete aren't necessarily exercised on basic
probe), or take them as-is.

Thanks,
Ian

> Johan
