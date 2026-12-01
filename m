Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145583;
	b=mfl1nFD4XEMH2+/N9AGSuR0BnPi3MF/RPhB+einrwLguMJubYf7UtWjkZvZAP2TZspZ3
	 PgmExeMbfjwBTPzWTeWByDJ2r6095g3PeR4KpRWvsAURy03345WHg9ByGCWZiqjGTkeFG
	 tCfEkfBOK/bA2B/5ZIVXhwMgjnLzV7DbW1Nkq9wYk4jSLFy43ELX7l61Re/TQAVkH0ihP
	 MHS+g33/4umrY8tuAE8/6tYu0VwEQ5rK2CucqpEMTvNj9g6J0gBnnKdmIVbU4nbFSDHRF
	 j8SmTA8i8y2aMbkavdJkH13+Zme/PB4DM23DOPQ1Hvx8mmQaWg88IyrescpvMHXXprQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aYEEZWKWWsI7b/6Uxc3sdJVqARJ4vsE/vuqIJ16bOeQ=;
	b=tvOAQsuyhjHrB7HUjGlaB7supEd5ZLh64NVc8W667Tyw3nFHYOLoht2NvqxE5YPvcV4U
	 /b/3gzY5zCo2Soq+aZaVVB6CinCPVV9rmucFlaozwCX1ZpbprNKuGUwpwr89FDuNX3uPy
	 sheFNh+Y18LBZseT9O+UN8A+qmkE4G+2KeAE0ZxZKThMd94hJ8u08MNB5bRCcWUEkiHge
	 Z0FtP7vIPsKGS9rLCWsSdc3DNkpXh46GgkidqDcYxnYNWx9+MGH4qcURpy2R8nzbM3UBV
	 B9qapgvV9u71NH8I3fVbghLZgBtfKGv8kfBDjDXEcEI25wXiZZ8LAKOUEo3welgOrUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VF3t+B90;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9C2606A339
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 17:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E9C2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VF3t+B90
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-54492d8a988so3025241cf.0
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 09:19:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796145580; cv=none;
        d=google.com; s=arc-20260327;
        b=JT/Sv/dfk9KzBZWueX4xuCx2cPsjg3OCCk8fIzUhWuKbeRY470pdHhmXAe17XtCeLJ
         JD+srQR078RX0ZFRyxse7kFhrHFBLI65+H0OmRMpVrjtCa7QDsHowhg/aMcQ9RDCLF3G
         0KPovgBs4uXbAFjmJBF1K8RHmzyXu9EDG4bUhrWm2BdfjLd4SyurKuFml3EyN7neL2Z+
         44VFGC0qT5hZFTNmmcDjpZ33dG3WT0wd4kock5iDLGA1uAyw/GEGEC+IjfTgosCalJoq
         g8mXTG9P4fYMJTflrjlKJXUOlFPjrvaZxydS9ceJbWZ/CWIajHCFJsYn4fNUNOrp/Kp7
         zhuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aYEEZWKWWsI7b/6Uxc3sdJVqARJ4vsE/vuqIJ16bOeQ=;
        fh=YJNHjazG2rBliR0l54wJSrHLDnsSn+ElO+rzLXSG/J4=;
        b=dvIxa+mvOO9Hj+eu2eXTKLfZAALTkMd3IdQTPZ3G5pkxy2q4BXKSbqKpSXmXHTCuu3
         G+zrPcGDCrABd0PjuifdOlQu6T+QGUqmc0IX5HoQwcD2PWZqAkFhzDuk8uJCmdUWqfzl
         g6qrK3eyFNtEVbz/9ukunSrZ7i/vvrOETFyBCAnW/O6MvUtNC2dZbF4qY01AlRd1daV1
         Dgne8ajmyu8AyAyO+w6vHIDbfw16gMlkBpWnMsxa173R7mrZ1nahlRqfrCccme3hXFns
         igAoUIHkKa+y6t1jfeyUUhx0CBRMqZ2xVSyb47a/FELkq5Dfx5+t6mByk03ABfvEBbQe
         xXEQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796145580; x=1796750380; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aYEEZWKWWsI7b/6Uxc3sdJVqARJ4vsE/vuqIJ16bOeQ=;
        b=VF3t+B90dnI4mOz2ILtFXoO5i267dM0scHAKH3yFUrdNdCoUSiDSGPGgU+gPiXdA5c
         Z02X+z0NCEsJagZy6gmF+wcWKUSOOEE3TeifTohFIPcy0LUKpCJlQe2GKFsD+RkSNrJP
         Hf6sBaD2Sp5D4iWvgQyOkyyN9us2E93+93EJKwVv8zDzeIYqlsOwx6d+yl9+JKr10xfW
         D/kV94gPcYU2f+WeYxQMdzouFLjRVd0rkxVkl5LdMNanKohuyC2nNpgZhdF+/2J8n2ml
         OWLnCbE5h6Fv/8MFwW0XZBN4a3DSouKKYnIFlMcji/Q7tbrAhzY8ABGk7AGFTyrweXrS
         KV5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145580; x=1796750380;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aYEEZWKWWsI7b/6Uxc3sdJVqARJ4vsE/vuqIJ16bOeQ=;
        b=q63dvW9QGMhDp2ZCeVCd4unb8UieV+YbAyPnIl0la5OU5WQFFNjCtCtNeH/VRvdRmj
         PoMCbpbnZFVVeugRQ9vB2iKtScucoNws1x+aXvVCyyFZ5Gb73rJdx2vqwQ1jp2y98eGd
         AxLl53bJHrablNW9VysOGec+XD2EtF4w8MnS3NvHbY4H7WFm1x3rwUYk/wfc/S97mCUg
         M9RZP2CnMslVtSJAtiNEGd7FlyhLdv1z6Zbnj49jxWxADnUWIft1QB8gFhwfpAhVgNDP
         rQUL46BoIwMNgHa6FKYTJ3FFbGx3dDDlwp8s9g1hXM5Qf/a83Rm0aX/G6ukTkejE44NE
         G6uw==
X-Forwarded-Encrypted: i=1; AL+hErFz0vaFcXH4h1VEkpbHYmreW3RoCBhNVTgSyNooT65y9FKNqFP8xxYEG2s80TYvwk3tMCrS@lists.linux.dev
X-Gm-Message-State: APuU4Z9hfaD1g7keDnBcV1bsPfpTd1DcK0OZXbaOsF7FtwoKXX9WKBuX
	eYz5AIfb0gnTAZvgSZvB48xrLMM088zoSR+cEy/wn3Gnxh5qbdEC+5AR7XMnju20k3YIqK4vFZx
	5DCpUB82zAafqM8pg+73A+rne0QmPBMJq5GFuOctk
X-Gm-Gg: AZFdTZfg6GbfvEs1lITBuGTEXZ6ob+kKAChmRQNUdgmXRZj10T2sPqkKz5BCJ04LKE/
	KcC+Ir4FuVsVZahef5lA7R1Rge0XZp+flLPYUWqlICab9cvkfmucmss5etzHGvJuxehWbw2CA6O
	z4yq9qEgvb5ieBa8GCa5nxbtAf9Rsg+cC1MrL2TWwgHYn/UTC0w2Mv2PgKFot321fl0ziJD01ZQ
	eDVDEIU9F5Hf1Qd4b0O3XhOUW9AA7TEG3Bp6gIhRyihPb00hr5uSxYPQnLaNrRZ3b90mvAHNq9e
	972Iap5FnAzfPd3M/uPSogC6BMKF4pivmiTm12vIS0RVEYcIJJwCOv+84sLyP00kIP2/61lyGAo
	Ork4pmFqFE/ES8VAuAOCYEoeanU1Afnvxkd74Hk3q/i9PEOhmnlcKKtoMyqVleC+zE/8=
X-Received: by 2002:a05:622a:4010:b0:532:9220:a9ae with SMTP id
 d75a77b69052e-55d8818abdbmr175650201cf.6.1796145579573; Tue, 01 Dec 2026
 09:19:39 -0800 (PST)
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
In-Reply-To: <122533eb-1d79-44d9-85c2-5b7977f02f08@roeck-us.net>
From: Ian Rogers <irogers@google.com>
Date: Tue, 1 Dec 2026 09:19:27 -0800
X-Gm-Features: Aa3M54qQuW7fPW-XSLnyrQfpjO10sirIHFlO-PEK6CGIINy1zzqcAtZYE7uG7mA
Message-ID: <CAP-5=fW841OMppUnPFhQHruMJdgJvKQtbCN9SPCp_kDrwu3z5g@mail.gmail.com>
Subject: Re: [PATCH 2/5] watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops
To: Guenter Roeck <linux@roeck-us.net>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Lee Jones <lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 8:19=E2=80=AFAM Guenter Roeck <linux@roeck-us.net> w=
rote:
>
> On 12/1/26 00:03, Matti Vaittinen wrote:
> > On 01/12/2026 00:54, Ian Rogers wrote:
> >> watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
> >> watchdog driver module from being unloaded while /dev/watchdog is open=
,
> >> and watchdog_release() calls module_put(wdd->ops->owner). Because
> >> try_module_get(NULL) succeeds without incrementing any module referenc=
e
> >> count, omitting .owner =3D THIS_MODULE allows the module to be unloade=
d
> >> while the watchdog character device is open.
> >>
> >> Set .owner =3D THIS_MODULE in bd96801_wdt_ops, found with Clang's
> >> require_explicit_initialization attribute.
> >>
> >> Fixes: 09dad69757b6 ("watchdog: ROHM BD96801 PMIC WDG driver")
> >> Signed-off-by: Ian Rogers <irogers@google.com>
> >
> > Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
> >
> > Thanks a lot!
> >
> > This made me wonder, would it be possible to do some macro-magic so the=
 .owner was automatically set upon driver registration to wdg-core, when dr=
iver is built as a module?
> >
>
> Possibly, either by defining a macro such as DEFINE_WATCHDOG_OPS,
> or by moving ownership out of watchdog_ops (no idea though if/how
> that might work, and it sounds complicated).
>
> It might be simpler to just add a check into the watchdog core
> and ensure that the owner is set when a watchdog is registered.

Hi Matti, Guenter,

Thanks for the review and for applying the series (and fixing up the
extra Fixes tag on patch 1)!

For preventing missing .owner in struct watchdog_ops going forward:
__must_init (wrapping Clang's require_explicit_initialization attribute)
just landed in driver-core-next / linux-next for v7.5:
https://lore.kernel.org/lkml/20261119192520.1983406-1-irogers@google.com/

Once that reaches v7.5-rc1, adding __must_init to
struct watchdog_ops::owner will catch any driver that omits .owner at
compile time on Clang 20+, including built-in or unprobed drivers where
a runtime check on registration wouldn't catch a NULL owner. I can send
that one-line follow-up patch once the macro is in mainline.

Thanks,
Ian


> Thanks,
> Guenter
>
