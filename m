Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796324127;
	b=Us+tShIpSkLAlXVONx3oU1XVVka5eqa1s+jkdyFj8fcMG32ZgmMZXZSSzPVMDbwW6ovo
	 oTQVncMfisHvmVzmMDkOJRgeaJOohHYU7t6k8RegB10PjiAJ/bIcHMuEIqSnsJVyPqlmn
	 qY8BbEfwRLAavPM2cW98eGzglDd/jWhtk3fxvSJvFZft3qbIUud0cTTm/1NRcauAI7o64
	 xmvNotFL3XpC8RL4VEmkfYPuBVz5f4NxafScH+MSPprY8NXoUKry341g4nlTFJYl6aS8k
	 VuNxvSex44ZWSkHh126gX7Jv/fa13QDu3nM4dEDe9r48L4yaunnGDbWkMwsKtwRdTZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0sDgsb4Xst5QidDE4sDdCeJUoqIPQj3V/bqxyPNwl5c=;
	b=xC0CFlZp/cfKiTECn9Va4yrdEydd5ALlyoC6q2nBsPEYekw7uULYQ1wNjRGTNNEzwLA4
	 Vsq5n8DQALmyXNdwan3gr0BeIIQAc239+gky0OFl0bQdnyt7nhu32N5eKCfyuqQPcqrPh
	 mul4xYZ/DrG1AeBpSYctEqEI2oOS+lwV+GpwassvxhZdXxKC49iSpAyuYr/29Tbt00QmD
	 3lmtfC/4w/ABrd/DAUnzcwomQP0MF82cxFhAPw3D/gHg4um/ZHutaN/0ClKeZVzfv+TM+
	 Fus7Ai8t8yqaRhEil0qT5Ha4wA0ZUdoGvdtSNmLuLP/X5pg/2V/EAVIMDeLu21R0WJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txwwvMXo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BE1606A322
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 18:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3BE1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txwwvMXo
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4e2ec4b42so766307b3.0
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 10:55:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796324126; cv=none;
        d=google.com; s=arc-20260327;
        b=D7IQfWi55E9i1v20i7i0jLCwZU/kHzDgG1l3sNOIMmc0cZtjeTQN/IUVbc/6BPQ+ON
         +x4P5i3aJv3Rmdj+x7LPmui1ghOGc0DDT1udOqTJn6QsP9N+rVkppICrEO9cfFmfdP2U
         NKd3gF3wcRv0L8eJ+IqERGfnrCxAOvFAnDYbY9g6ScBY3OiieMhuiqGn0Bv9+zZZ0n4h
         pMhWyTwQJt05LBBCLd+LX0VrY07jNQ4w6Ck/VBc7mxdpVszEVpUytnvec6e78OMOxzVy
         xtTBpFTRefcPXIvvmomvBUR06YeA1TRt6cg5aV1DcGIJ+Pp/+/DVaLtbWLURKTJHb8Xo
         Oeag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0sDgsb4Xst5QidDE4sDdCeJUoqIPQj3V/bqxyPNwl5c=;
        fh=38PQyA0cLNL4CHbZCtZfbm3yaemrlxL58g5iE5rnbYQ=;
        b=PtPzF5IHRuMAgzMbmJrKJCLYYTIsl6LUsQiS1pA5MbOW+Q+4jPzbgYd6w1XUrFJfyP
         K+BgE7aSDXAlN5rZbxRFJ3jsG9mkntUyeQMSR14bCGJXhhZe17QPr2t6Vsq+T9RZ0VVn
         vxZBE0caG79MqM6HLz4vxakXJ/XG9wErury24ykcmiAjYOqDbOKhedbRwHNIdP6bFIRm
         ZSk6ZiAKhR1KMfFMT6mGXqDzrHeTX4olJ6o0CrhEGLOpYODF1bi0erkC7/QWmRGmeeDc
         JuIAHFCUN0Ot1cklqMkOTM5UL942AMS4Y7+rhpsjDsgswlcijECA3ioKtFWUt5sREKn5
         5SZQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796324126; x=1796928926; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0sDgsb4Xst5QidDE4sDdCeJUoqIPQj3V/bqxyPNwl5c=;
        b=txwwvMXocVESQiVOdd2OAW4wPChB+PCpWRaSj2kZeERQaQjB/TvQUmxH3AJUh5+E3x
         HbeIhhVb/6xOPCoG11h8mui1duZb8fo42QRnS9F7yw9CuVeeNsGBSTo1LSKDQWHqupPz
         0XjXSZ/HmZp//jt8FrH1BEaOGkH2CVW736+G7CTbOWWL5sf4bzFIinu8x+vfKvYCGPOz
         KcxkA2lRqfuYxx3zVDNM4t3y54FnNCXBPe2in8zKruQKb9SUtbA1eQvH0+tMLbPPe6qS
         Js75rbCKJjSlukM5bbwBmqeynLJuYn7kL33kc/sg8lyxBva5tZ2CIw2BC+4bZNJMdl68
         2F6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324126; x=1796928926;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0sDgsb4Xst5QidDE4sDdCeJUoqIPQj3V/bqxyPNwl5c=;
        b=faVMd/iqnEHmhwS6TPDA5ZwE8DKAuybqejHdoN9U1ZSagBBeiC5iXoBG+ZzCRkx59I
         nisc3MK5XbfsEJd8BVaxza5mDqte91qh3gVKOS5kxIiAGSGMFKbmdKSe9XCbOLUl9VQD
         9vNr3xe4o9EHOXdXt2PIHr147SL0Ol3xQUnw61R8eFepJJ2yH2o+GKKij9sGptkFUVYL
         fk+xf1e9kapErlqUQCzmLDVaae2mpX8uoJlklKLm5BABt0qf8KBZy5dJZJRMGrwPSSbQ
         Jel/dPJaTiyHKyJEy+T/ajjHE7EvZMzop20f4HMNTX52iXyzD/JhBzRsFRE/MTl4p8dD
         aUrQ==
X-Forwarded-Encrypted: i=1; AL+hErGWYUIHXlXWADVytsqIk51pifEb7ddvO7S0yJ6zld5fliM14p7O426HN6uWgGSwU1U/PKlO@lists.linux.dev
X-Gm-Message-State: APuU4Z/8MzRbgt9s9PwxiQr+cbK+alSDT0QWGq6/HJ3Ba9ev+x7O0PHN
	Klf6kbIpELBRKdjnqKe0g1LAlUO4/gNnVhh1t+vnzVgAndVwBQLRcrmAVYVcQtl9EPW5LRiZWPl
	0mIsVb/lSHpN90JTnh8r0hx2GvYCzrIg=
X-Gm-Gg: AZFdTZdolAP4O5+rBcr0LxUnyab4R9G/wOzHteNn2RGNL9OuNsCbAdRbN07umMWnyzJ
	PBawBVP1QEcUE8UbSlrvAVKsHmATQzCJUqthBwY/JD+mjXhFiNe8ipnHm2uNhaKjJXVWRJKK08w
	znBPuBRC6z2s2ZUlUyZtQu/lMkD2GklURIJCEvzd9UqoPgfkQnvSdiHcIp/uKUSHSgeZHifB4xS
	7k8eXtv4AmqFNTxD6X+ldP/ROJckzAbnc/VIpN+7w60LXP1a4n2b2JKwoTTzQrxMC2PkiV3zrJw
	rWDMO3nTbX8S38P7fLvmQvyFfNm9+6qBtsJXgXrKcJ53aRHbUjNtnzYg2QIbesfBELDv0WawupJ
	EAlV1Er85abvBwIDRtaH6OCK3r8SnFZ+MfWP2uSrxgDY3NFCLIJ7/wMPvXV+P2mpH2LTkOq5wQH
	xFM51qdYQV3XPuZx111K3tI6rw0l42F9xAlo9DDZqw9CP45XaJHVcUi8S3pvk=
X-Received: by 2002:a05:690c:6f91:b0:8b3:1390:fc1a with SMTP id
 00721157ae682-8b520319601mr194175347b3.2.1796324125733; Thu, 03 Dec 2026
 10:55:25 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203105952.3324247-1-sashal@kernel.org> <CABBYNZKQc-YzY+q+dhT4+PuN-bbFtCKObwnB=SHD0SD0dy3KhA@mail.gmail.com>
 <20261203175322.4123696-1-sashal@kernel.org> <CABBYNZJmLOs-kt8AfjwXisxGGnD89b0=p-DLNkKg=_eiuiGLjA@mail.gmail.com>
 <acb768544cbba05a6e97134d3b70756e1a7f1719.camel@iki.fi>
In-Reply-To: <acb768544cbba05a6e97134d3b70756e1a7f1719.camel@iki.fi>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 3 Dec 2026 13:55:12 -0500
X-Gm-Features: Aa3M54oBhZS8V32IbNK0RDRV4t7N6f_txxjuarYDzic6dhGCu4fDnPGXST7oyUk
Message-ID: <CABBYNZ+LeyRQSiVR4EbLvqtMbH6OMPp-ZCaMPY5w8ygWP0gFtg@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btintel_pcie: Fix context analysis errors on req_lock
To: Pauli Virtanen <pav@iki.fi>
Cc: Sasha Levin <sashal@kernel.org>, linux-bluetooth@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Pauli,

On Thu, Dec 3, 2026 at 1:52=E2=80=AFPM Pauli Virtanen <pav@iki.fi> wrote:
>
> Hi Luiz,
>
> to, 2026-12-03 kello 13:01 -0500, Luiz Augusto von Dentz kirjoitti:
> > Hi Sasha,
> >
> > On Thu, Dec 3, 2026 at 12:53=E2=80=AFPM Sasha Levin <sashal@kernel.org>=
 wrote:
> > >
> > > On Thu, Dec 03, 2026 at 11:16:40AM -0500, Luiz Augusto von Dentz wrot=
e:
> > > > Can you give some more context so I can try enabling it in our CI t=
o
> > > > avoid committing new code with this problem. (No need to respin jus=
t
> > > > want a lead to enable this sort of errors in our CI).
> > >
> > > It just needs clang 23 or newer. CONFIG_WARN_CONTEXT_ANALYSIS depends=
 on
> > > that and defaults to y, and drivers/bluetooth and net/bluetooth alrea=
dy
> > > have CONTEXT_ANALYSIS :=3D y in their Makefiles. They're warnings unl=
ess
> > > CONFIG_WERROR is set.
> >
> > By clang 23 you mean LLVM=3D1 as well? There is a ton of other errors i=
f
> > I enable CONFIG_WERROR so I assume this is just checking for new
> > errors in which case we need some sort of history to compare to.
>
> There is LLVM build test (CheckKernelLLVM) with context analysis +
> Werror enabled in the bluez CI.

Is that using clang 23? Or do we need to update the container to use
that version?

> CONFIG_BT_INTEL_PCIE=3Dy seems missing from bluez/doc/ci.config that the
> kernel CI build tests use, so the build tests are probably not running
> for this driver.

I guess action-ci needs to be updated then.

>
> --
> Pauli Virtanen



--=20
Luiz Augusto von Dentz
