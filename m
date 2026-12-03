Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796301456;
	b=l3kmZ7XBkpCEproLsIyzLDQEQ0JHBiqUrSOMUKj9Qq86vPMNGqfcY/B19/pLrutFSTZN
	 95y/VNOt3C6LRPxuzjV8wrE/Rd0zIBJQp0IPg6VKJNcZu9iz1VuR4QFA00fWNV8U09fHK
	 fLsSk5IN+MolfbAeSrSSfrIS8YtYWiwLazsrrT2Eq1BZEzxWklwGFYLZi7dMDABxPG46A
	 wc8eo/+nGfEVdXpPLnvnihQzDPtOLUATM9B1yxo1a5eD+xJ/euE/MOQgneSIDvY8VhcCQ
	 nCqoPdj6k9HHlNqB0fitC77fAqe1mxIg1x4K17uuoZGDPATPHrnBcYyvtw2AqTYN0dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
	b=qx7lnj1t7un+TeJmM3OFZwPYjh46obmwq+iu22YMptmnhAS4AI/9iT1fcqmJISzUGce+
	 OlM7WIuH30i6/FbXCraKfPjZwL0/KTtlzffGax0t8+wXkLW96qlgLEkPiqzkbjHhmMUlO
	 2BBfhDMB6KBktSa4TmBq6dmUsU4Xeftbj48cUWKUjeUQDivEW7w2laNbxnLOmOI8QXy2z
	 idJC24PyS7TH43c3gJsiy3iP8L+yzl4ojE8upJbSkn8ULR72p/LReHgJ+hxd0Zufw6+Bc
	 WmDbtiRc4u5ijz8nHh6AQuPN0mBZ/LhSg9kYVRKy1D7tnKMk+bZRxwnNk1IWgXcsJsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=c2sI+twN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D123606A335
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 12:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D123606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=c2sI+twN
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-57ed36fe509so2305320b6e.3
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 04:37:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796301455; cv=none;
        d=google.com; s=arc-20260327;
        b=Wb4sUk/Mvt2PRAU6I/sOqm3h0RkdvYP7w2huS+it9Yiyl0SUylTWCK4TTAHOxikNUs
         Q4Rdn4XDoIoQBdHRDrAXTnDM7Lvj9h0JQdQ0r19MlE/zV/GaMTtLyqz7cqeEe+qTOdTK
         RcpsWjXi6WpH4NEwNpxG5eKo/Kc1KCr7HN3mQ8JBGjWAzs8KSTe/7CAVF1dmrG8Ahi2o
         CPzlU2ImX3CAPcnJkebTooyxMsWK53jf+HwUdSouX6ayZpm6pcRukR3WR52BeWJYrsXK
         +rTvaSlPXnKkXspSCKIoyyVAgUrLAjCdm0b5EpHg/UcAwYDVbv/Xwe6J+VYuzTusQB7f
         EcaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
        fh=rvgnuMVKJS2JwsAloGN14QdwVkI4Sn6Da03CFax/3+Y=;
        b=QGnUQp4IDAPy2Uqa1k2H36taEfKUhrj+CNDg1lxaEPVbDIi1LxyWtR/xvWki2JEYkb
         +UsJnz0K6E2zSMSHjiBu7OjmQgxAL2RtbMOOQ/46LZhrw35ArkYmWbnd+WDPoBz39/qs
         DPx4gecbw35aUd0sxS0gcs4LNYn82DJ73IrWnDyjYmCH5mGGiIHmzJggvpvEJjmJvemh
         sePtksHERL3seoZuUgn9shaKQuLCWg2ZHXqKTdlCLGqfBUTl8k0Bj8aZJ9OxYV/eEbTD
         Ig1H79Uho7G4hR/yQ0pmta1ix7D12EiGS0igy8JmC5hcwmeEkEEIbtcITrjxmJ0swT0G
         HVwg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301455; x=1796906255; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
        b=c2sI+twNxmo1p62IfM1KbMvLQx2mC+lpBIDydBwIZ9BQlbh6d7zKoYmMQxVI+1EHla
         zXLEbneznIN3u04eis1z3Mg8fR7POuK3wa45KIvvlVFODH7iPcbqfcRHsf3q7KPfNPba
         123yOwOQcXUSRB+c+3L79cWgQ9RrNONdRqu1LqySJp1QmOiUTVvtxAjSy+EWoCM0Sqtm
         LKnpQjo1JyLux17Hov7TGwFeQgTgxCS3VWT1hs3Fc4nr2jGFaUahcTFfrHVAeYimTS9J
         vGDlgNuEPDbMdgIEecwVaHLlKFxktZS9ihp+8Pe9IoPKeW2IBu6I6kGk+siVK0wfw95w
         xcNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301455; x=1796906255;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
        b=pmimYqE+gFOOuP38P56Ae+xE6rWPhqRqkccyYshca6PYNl+PeoYLlgMk4T6CuLtI51
         WgnaQzn2SXYMuIDQ36eF93Cc0p5f0wabDMy1CT5FE4NkhFo5WJjMN76I92BeMBVqLDpi
         irbn/656h3C0Wt2dC66q2yzbR3osqt8k9Yvv/zD6ge1mgRCeABATS3ig7S9CyUggkOyv
         bhpMryJeYauZTpfTiOA285CSfjMQJM5m6V7BBpzANbg0IJbV/malL4tPUrqMf2nkf2B7
         J+1b1jajYsT7Zgqs4ammbdPkvVp/eManbiRAai/v7N4eVEU2Kdt0rXdNuTfX3AeoWvod
         EDiw==
X-Forwarded-Encrypted: i=1; AL+hErGJb3UFVwiCzU0LQNS1gSI5FYTMQhc2QpP3/0bQSAo5P2q+RWrKuRhHMBvD640aspf1TJZt@lists.linux.dev
X-Gm-Message-State: APuU4Z+953CZAXopNQ7WGRI7DtQdjUennPoddPi5hVwntVZvNVM8OKfa
	YR1WXTsOxc0MLjtJpiqsGnAXEpbUDVago2ik91piXXkwyIGMtmP99nmVDvgFaAaNIJWhNVjwfGy
	K/8qMBduUOhZWDP539eXxsuPU6PVAdXwGygPrSIq73Q==
X-Gm-Gg: AZFdTZdJSo2rs91bBBTyQT+kzR7Rh/JPKUByWgopOtRGSxyvdFNgwWhV7mS5JpIXAea
	DfLmrtV9rVKLRiOFyOKSNHVGd3fTNtaiVlHVQirT4eN7mYg1DREYkREPOWrno64VPNysGKMnqUn
	8gHKXc1GZVEb3iCO3catr0010qdy2yLZ2iXgKOx7SgBKRCC/sMm4z/aLlkxGLCZ5nVQcmbbc5Jp
	QxZ1Gk00U605F+cE435YrP5d5OixDoC/gEJ5P7P4oMMrULGyP2598/85f7ncLlou9pGjCL1tnw8
	FkoTjCwhZqfvWwSjbFr/kMYZAO7sSO0PFKs2J9IkWgAMwoOW6Y4Buq+mb+paRZXeSTIb/3RfH1S
	qZNMVhxaKzZcjHUHNrKt0dTEPk7HS+RaMQnzuBWIAQvB0
X-Received: by 2002:a05:6820:a510:10b0:6f7:b0e0:63c3 with SMTP id
 006d021491bc7-71b3963c8fcmr25482186eaf.86.1796301454887; Thu, 03 Dec 2026
 04:37:34 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261112104149.38589-1-cuiyunhui@bytedance.com>
 <20261112104149.38589-3-cuiyunhui@bytedance.com> <20261112120248.5c8265e2@pumpkin>
In-Reply-To: <20261112120248.5c8265e2@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 3 Dec 2026 20:37:19 +0800
X-Gm-Features: Aa3M54qbBZk71V83Jj3YVDOw8hblWK5Kf0VurdnZnLULpdPhuRXCkt7qI3V89hI
Message-ID: <CAEEQ3wkJijB8uV-i92ek6vaZZ4TTfpbUYJbSqx-=m-NPaNTeHg@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v10 2/9] riscv: add infrastructure for
 preemptible this_cpu operations
To: David Laight <david.laight.linux@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, 
	thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, 
	rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, 
	debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, 
	menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, 
	atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, 
	nathan@kernel.org, nick.desaulniers+lkml@gmail.com, morbo@google.com, 
	justinstitt@google.com, qingfang.deng@siflower.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

On Thu, Nov 12, 2026 at 8:03=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Thu, 12 Nov 2026 18:41:42 +0800
> Yunhui Cui <cuiyunhui@bytedance.com> wrote:
>
> > +/*
> > + * Mark a region where the per-CPU offset and address registers may ne=
ed to
> > + * be rewritten by exception return after migration.  The three regist=
ers
> > + * must remain distinct for the whole region.
> > + */
> > +#define __PCPU_GPRS_BEGIN                                            \
> > +     __DEFINE_ASM_GPR_NUMS                                           \
> > +     __PCPU_GPRS_ASSERT_DISTINCT                                     \
> > +     "li %[off], " __PCPU_GPRS_VALUE "\n"                            \
> > +     "sh %[off], %[gprs]\n"                                          \
> > +     REG_L " %[off], %[pcpu_offset]\n"                               \
> > +     "add %[addr], %[pcp], %[off]\n"
> > +
> > +#define __PCPU_GPRS_END                                               =
       \
> > +     "sh zero, %[gprs]\n"
>
> Those are quite nasty with all the hidden variable names.
> It wouldn't do any harm to pass the names though.

Thanks for the suggestion, David. I'll update this in the next revision.

Thanks,
Yunhui

>
> David
