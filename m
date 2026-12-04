Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796353370;
	b=PjrQgzXoP+P5+yUMk6+PZcoDlK2WBWl/Lb2U7dWvQbSZnzyEmdhGuxTZheosLYjulPAA
	 +yOB6kucCkC/olIgCTc6RygrW1uW78XBiCmeW6touYZP9M6A3k56ykVDC034TnbrDHSfj
	 KxYohRs2ggPd6BkIjzlc1YhIXraeFmhBOKAIcGxp699BDpN6GfrKrohx9asmvEhl7gpSr
	 aS2YSaz/8VadmOXX5Walzd1r/Z4deub0st9bPt0ksO9nIk4cTCwDTHQWTV+OiVVPMjp3G
	 BFEiwPVl1bGDqlCe7k3GVAfw/FStIGVmEEVQ9VX2V2WPoix6wj/shHyKkcxvSilISlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=a7KRxPxwInq5hURpku15heHU0C59/3RTignzgM2oGys=;
	b=wK/2zpR+kGN7uo4RGpJ0LwyIwWcWDIPztDwIsbgY1+5HGy9FzPwKV/+n3+MqXfL+ZjSx
	 8ncD8V92FP0IR4JgDttQ+9TGQHEOX+wc0gsv+kHNC6vpWOI+HnmYA+GO0LPOSBePCW5Jd
	 LC638yoVWcsTx+uc6G6SNrEXB2PAcijbcsCzxqHW4hfO4tVo7J8FPe4FFmdybuSSgSIFr
	 6e9MVmhufrq8WWwfA7+CO1IX8DrsUvPKBoZAGWQi37xbXJIE2pVmbG6WocaS0dvDGbtME
	 RmG2FdDqJZbVdwc4haqXOJiDdJhxPZUDxihwZIymg9pwYNRb5eU/vPjwdtLwV0S4NLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R7+iB4kp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA8E606A338
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 03:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDA8E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R7+iB4kp
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55c7445cf85so89561cf.1
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 19:02:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796353369; cv=none;
        d=google.com; s=arc-20260327;
        b=jN4ICppFg+cL9Yx1Onkd4zG6bwNPuJrYXeOLsq38gSWwvROOgd75hzNxJ61Ir23zZl
         vZyUfOQW/PtsUR8wTk7zBB5AVAMrKfW19kxmVxC4SoqJJTszqtWtJJDdh8Uj7N/OSyXP
         n+T8neh1uA0i78VS4LY5bN4+GKNGApOdm7J9lmjDDciGc8Xz3j8HEKwAQty+KzJ0Q+p7
         NaFdykvFfUMq7uIVUcUP693QmgIY/1ymQeYgIt7ImemD/AvRAgscmGhIjOSPwojOsLJV
         TUFk2yP7KzLuBS91To1UsDdewv5gtlFSanZjuJMYvu+NO6hMAhCYN8VEA/5vY9/TCpbA
         +uTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=a7KRxPxwInq5hURpku15heHU0C59/3RTignzgM2oGys=;
        fh=2uD1SUTzHsEUj3E/EWE9yo5sALH3tYKC1+86vlgUok4=;
        b=dKrFpbRO5UKaF3uCMYcNCg/Xn88OdKACWcFz8wN5tvSBGMsVsvkCyUW5dLDEciSrmp
         ZKBREBG129Z7UdBwqpF9sI5pVgJQ7tYGwtZydwfX/vJ9xG0mESZfysohmI/SpN5PQXum
         ty3B85xFpz6q93WTEXGGqirVnVlobpKaQcIyw/ftaRn7XDcST7AH4x0l6LsZbb2CsQ2G
         9UNXPG6UD9dfJursLH3KD/xLqFQqWr3vMma1haFLhSbFGs7gb7XnRGSVdk7c2e3ChMOs
         JeF4YRie4CCDPBfxQjdEPp39P+armwei2gGOav0Fja4J6S5HG/51vk86JfyfpvWBC5Rh
         hE9Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796353369; x=1796958169; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a7KRxPxwInq5hURpku15heHU0C59/3RTignzgM2oGys=;
        b=R7+iB4kp9nTJ1H42ILoMdnzdTQ8h1MI0wazcoFTyd1oDFQCxYNjli/UpGq9zjfKT9y
         cK2bSMvMvIHPEWZdhlhkp0oP2v0U2/5vkfn49P4w0O5wnjHBznHwm8cCEMqhDMtBmHIX
         leu1lSQ1SiaUVoMGpr8wBXzCgLf/Ri7lwBIu5/AW1KS7hK8Hzi3WG7yzo2+cba0iiyPg
         +v2wOCHUbY1cxm6OIMUKwdnWhkBVZSyYXT/k7eiXbGkTXsHlR+20YB1f7N0RR5fn++4b
         UpuXNGyRsjR5aC/AUd5WvizkRomRek8fGlaiLC8fsuJVzoaNnnLvcJsXYpaE8BbV3RMP
         45hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796353369; x=1796958169;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a7KRxPxwInq5hURpku15heHU0C59/3RTignzgM2oGys=;
        b=Wz4jN/98YlJ4M3Zb7jPgvEbqCKfCt1w/WRgoC7+qD+G9hWIdyld2Zb04HqQPXvlS5A
         3LA6nRD51/d94ssmsBQyvzy/R4yCANqEJ6tMKC9IwUBfkhpr10F9v4qZg1EtXfNujkgL
         J4EW1G+/G8m5MaQ3jonXiDtKnB7eLLVirWdqQ2d19Se4m7FBrz3bkEyzR7inNK2Gttym
         mUs4VvDYZIbqqnfwle5VtNbGhFMju9LKPmof0q5DKzK9+Bze3WqV+Wz0Q3P7fkKA3RiU
         qsJkwvfhvzg33GKp2jxGV2Y1tnTy7Z24aYYtOa/ZLxW7kPKfNpyRQcj8+BsUadu9vASf
         rbNw==
X-Forwarded-Encrypted: i=1; AL+hErFxsumXbyeCb7NZhQaFOhusFDU4mYCCEOPomDfCCW7cHt+UZE/n+FqdwhfE6giCO3qZmsvS@lists.linux.dev
X-Gm-Message-State: APuU4Z8lQEhzJQtY4gXhwanuZr1+UqBIwzU/50plXLkElYc0iriNn0nN
	oJjoCgp3JkaTjko02TQ4NFfbeQGIzcl888WKyGeFpQFR+FdZUJiNdR40unzaiFW6JlVpyPFo97s
	ak7G26T6l0RFlO73OhXJtIbJBfosc4PiiO7mUG4jsreW15s2kv9DUZUCVwNo=
X-Gm-Gg: AZFdTZdJG98cJEk2NK41msW7u+z7lPEfwz/I/a52jeANMqSEPtBVvcQvLYID7f22a0d
	imDsVch62geAnYduyovH4sH6HrE7eqXUrb6Gbh8QpDiB8OMB5/6JdwfTIQrdDBZYkaS7cgObzUb
	lGVbFjanrOLHT5uK2klJc5AcSw5QsskYtlp37aQl61DkE6a66p6RLhbBXsIfxD12i+ERdBnGnng
	az1Y5gP/Nnqj13K48La6Mrl2/psDhboSa7E0gGdCDvRzJXDeHGTPCSIq53mXTsHE/bJGufUpjHV
	J/jsaejTRNJdTZHqiCU9awvJJhdZtiiYKE3tbSXqleecIKvTGBBrGj/sANEH6zIGE2p6r72e4cc
	Uucs9CU0bkWBVhUUIMVo7/YGwhWKPt1kwIASZUyyQlMkfBJAcZeiKZkt/dA==
X-Received: by 2002:a05:622a:4a89:b0:55e:36eb:dfb2 with SMTP id
 d75a77b69052e-55e36ebe3fcmr1814811cf.28.1796353368180; Thu, 03 Dec 2026
 19:02:48 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203171549.438355-1-irogers@google.com> <20261203171549.438355-2-irogers@google.com>
 <20261204015723.GA613470@killaraus.ideasonboard.com>
In-Reply-To: <20261204015723.GA613470@killaraus.ideasonboard.com>
From: Ian Rogers <irogers@google.com>
Date: Thu, 3 Dec 2026 19:02:37 -0800
X-Gm-Features: Aa3M54oFGve8r3yAjjGIjszp6svKH3Z-WIySIkwl5YoXxU7yk7v7V304mur9GhI
Message-ID: <CAP-5=fVxTLHUk-DTkWZUH9nz7x85AZLS8PcbdzDzUY-M99Fsxw@mail.gmail.com>
Subject: Re: [PATCH 1/5] media: amlogic: c3-isp: Set .owner = THIS_MODULE in v4l2_file_operations
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Nathan Chancellor <nathan@kernel.org>, 
	linux-media@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Keke Li <keke.li@amlogic.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:57=E2=80=AFPM Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> On Thu, Dec 03, 2026 at 09:15:43AM -0800, Ian Rogers wrote:
> > video_register_device() passes vdev->fops->owner to
> > __video_register_device(), which sets vdev->cdev->owner =3D owner so
> > chrdev_open() pins the V4L2 driver module while the device node is open=
.
> > When .owner is omitted in a const struct v4l2_file_operations,
> > vdev->cdev->owner is NULL and the driver module is not reference counte=
d
> > on open().
> >
> > Set .owner =3D THIS_MODULE in isp_cap_v4l2_fops, isp_params_v4l2_fops, =
and
> > isp_stats_v4l2_fops, found with Clang's require_explicit_initialization
> > attribute.
>
> This sounds like a game of whack-a-mole. A better solution would be to
> improve the API to make this error impossible in the first place. I'll
> send an RFC.

So the intent is to use __must_init an attribute that will cause
compilation with clang to fail if the given variable isn't initialized
when the struct is created. This should make the error impossible, but
before I can add the attribute I need to fix the places where
initialization is missing.

For context, I gave this presentation at LPC:
https://lpc.events/event/20/contributions/2392/
And the series adding the attribute is here, with the first user being
kobject::release:
https://lore.kernel.org/lkml/20261119192520.1983406-1-irogers@google.com/

Thanks,
Ian

>
> > Fixes: fb2e135208f3 ("media: platform: Add C3 ISP driver")
> > Signed-off-by: Ian Rogers <irogers@google.com>
> > ---
> >  drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c | 1 +
> >  drivers/media/platform/amlogic/c3/isp/c3-isp-params.c  | 1 +
> >  drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c   | 1 +
> >  3 files changed, 3 insertions(+)
> >
> > diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c b/d=
rivers/media/platform/amlogic/c3/isp/c3-isp-capture.c
> > index 11d85f5342f0..da0506548d34 100644
> > --- a/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c
> > +++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c
> > @@ -502,6 +502,7 @@ static const struct v4l2_file_operations isp_cap_v4=
l2_fops =3D {
> >       .poll =3D vb2_fop_poll,
> >       .unlocked_ioctl =3D video_ioctl2,
> >       .mmap =3D vb2_fop_mmap,
> > +     .owner =3D THIS_MODULE,
> >  };
> >
> >  static int c3_isp_cap_link_validate(struct media_link *link)
> > diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c b/dr=
ivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> > index ae0777a20bda..686f22c99d69 100644
> > --- a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> > +++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> > @@ -764,6 +764,7 @@ static const struct v4l2_file_operations isp_params=
_v4l2_fops =3D {
> >       .poll =3D vb2_fop_poll,
> >       .unlocked_ioctl =3D video_ioctl2,
> >       .mmap =3D vb2_fop_mmap,
> > +     .owner =3D THIS_MODULE,
> >  };
> >
> >  static int c3_isp_params_vb2_queue_setup(struct vb2_queue *q,
> > diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c b/dri=
vers/media/platform/amlogic/c3/isp/c3-isp-stats.c
> > index 8a5d7e1a30c9..888a4a6434e8 100644
> > --- a/drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c
> > +++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c
> > @@ -140,6 +140,7 @@ static const struct v4l2_file_operations isp_stats_=
v4l2_fops =3D {
> >       .poll =3D vb2_fop_poll,
> >       .unlocked_ioctl =3D video_ioctl2,
> >       .mmap =3D vb2_fop_mmap,
> > +     .owner =3D THIS_MODULE,
> >  };
> >
> >  static int c3_isp_stats_vb2_queue_setup(struct vb2_queue *q,
>
> --
> Regards,
>
> Laurent Pinchart
