Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796750953;
	b=AR95qUIn/EyGsCyyI33wpRtNyKCrwJhfELHXGZW9yC8mmR3H7zjf71nHxHLpFLcp2BsK
	 /MJiJV5wsbhB5tNUdzgT6e4V+O4D571ZqYfNs5LSsuTouxBhZaz5BUqsvHdS+65mGeI6p
	 /1I8Rhd99M/1RRdTg+AhZtxJ52J9wVGQ2tdOMjRhe9CqMhcN/FO3kADQO+UUJzQUwmd1G
	 JQoB9QcEb9mZMufBfLagFMDW2ZUw6ZpLSHvM6HLw9NqhM/++Ums+oY1MCxH/WBwnH/2H2
	 fP136+PwyvMEF1pp6oJmO3f9+peoJtdJQUngDgGfJkFOEKwDiLRaqWPPVg+stY9ueWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fHveuojb8pdr5UjYLyjMijkdrQ5WsH8z/pcb83fF3qo=;
	b=Q/6ShB/7eaoFR62FX0zudes5SiROEguK+nFUrYQEw9QmBm2SAHgjSKA/lnl04QnlbHIh
	 rxuXE+PwjYWSZosIrkVm0Y3po6bHGedzXoNxlwQz1FkQgX3CPi8LA9KHVciAgshA/Kr0N
	 Gqz9d7+UbmWx0QGEiRYgZpdDlrd0vwb/M5uRbGWjJMpvhmdNSz+VQKzeJkE0yh6BJFf3q
	 m4qrVVUSE/2MOkLDN8l1uEjQym9Ddh3cSc9sa62GyrU5DA4BlnUCUWeDAC64NGRFvaqlr
	 Gp7IlFl6mBmlWPs+3FKmUEj+jKrGlX1sf/KDjwSBsBxm+xpcj6CL0npX/EGo+vz3KMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IwY47eeq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9654B606A31D
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 17:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9654B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IwY47eeq
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so42169565e9.2
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 09:29:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796750951; cv=none;
        d=google.com; s=arc-20260327;
        b=RMEl4XvB5KsrPE4fMcLtmN9gkOCXCQRvCFCYu8fzKmsTS9EUOo/CIBWBRdD81b3T1v
         bNMVkoN1PUDeL6zhefVQkrAF0rC3e4w6P09ZRHtFgmXC4EWNhS2RUrc8InXTd7nGo7+p
         6Opdj9D+YQIThEmBQ37ULtgBo+GBxumTFb8INPle6a8f6ufBWlv7dWSqppOzxqlv1bJo
         k05zg6Xu28holQjcd+7LCSA3LoE45d7d2uptrvms1sHgmkE5TLG7CeHCb3Kdq62MiQ1r
         CWsZ0cjAq6E1sJgnf1MbiCT0XmUbc4OwAx+U6Ddip3leyh45Us7Fc5bLPTwFCuAmZzCQ
         VPfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fHveuojb8pdr5UjYLyjMijkdrQ5WsH8z/pcb83fF3qo=;
        fh=e6BSaW5m8WF7kYe+mIfj8OSEBxAwvfkC0vB1Fg2/7C8=;
        b=NucmvfHC4z1B6SeQQdKfg8og3Mnm4E5oFi6p8cFlNlVNSgs6IKjkbShslplKTA9Pr/
         /dawADfJFSmKjW696qJdn4WEZvmAKlaplpWhf3FBt03k0kzS+j0J1aEklYm2piwmQeUg
         8AZkur2VF716qcpsv8975pzkWTHXseCtUCOVyFPXqwFgs8cD11C3h5UuWG/kSEC4WcF8
         62XW+AtpXqxQDbGxOChLx/BpBIajiWr18ESQx7R4svHrmTOyHq6qkjD5B3VhbJ8A9nCZ
         lMISfbsWNgXnb5OBIcuTmL7Zmmf+2PbF6IaVnKSsYj7HbgOEckDn6upoueNc9l3rGydg
         7QZA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796750951; x=1797355751; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fHveuojb8pdr5UjYLyjMijkdrQ5WsH8z/pcb83fF3qo=;
        b=IwY47eeqJsNtWIigQtzpQAnDB5cqkAS5onY8ohj/uz97oddUXFIBSrDc+yl3LijY9c
         p7t44BDI5NatP42wGfByBovoPVdzkS0PEcnKuq1sMc2rat6lO0gxpG6iIod0f+vohtrW
         QcpMf/AIosFZX6PnkSjReBCDf3bmzSBn9fopik8EupojOoObsCzvrf475SrbpX1wkwKW
         Q9+n//6H2edEnBURqjBLXs34+F2fGqIMTxiR0aGH+UGkvYF02ieqftltL1A5D79EFK9J
         nZUQwJ/515spkzTv1Ux+jAPb7S6/P8YA9UAkX+nEBqUqUAQcZIRUGr4knfMDJXA8RbXT
         QETA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750951; x=1797355751;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fHveuojb8pdr5UjYLyjMijkdrQ5WsH8z/pcb83fF3qo=;
        b=l2HvUwkHNZJr9sw3WEf1kgZvKIYE+1/lo+72x6E2AtLfuy8dU2zFEBKLPl6Qheht8u
         C3Qx5A0Retcw6R1jBdBG9mk+0oDT2DP4vFr36+7aNkltohc/ve1RIA0BeRGqiKPCdG/L
         7IWCBzTTbr+TfRUsRcZYnVseQHftkXzPfe71JYj/bfVctSmnYFGSco+J9eAoiy3pVjre
         LY0UfoXW+NUGmcLqMxRiw5XKs6Wv8iG/+UBIybxWgSLOAm9x1e0bf1fFaVtu/Xzt2QoL
         12CjrGxahAXum7f++z2NSIBo9xZ/BNvuTiW/0wWc9K5j6BKrBlLwvjsjDSeZTo8dd1m9
         pPqw==
X-Forwarded-Encrypted: i=1; AL+hErF/kNcsKsQ6YSa5idpPQmGt9POSznXHyUDYih4K3a3jZ2b3JubY24Oarv1bYCMY7sZVhfGw@lists.linux.dev
X-Gm-Message-State: APuU4Z++H2tWF8avb3W7HNXMXMnskmPNaskZlAO4t8uzYDt9Uz6pgsnr
	tPt8USlYgzxSFG3Brpd/ixe54cwHDMbAh4pub8j/6XKq0Cw4SzQVo0qizIaErIBXwFEwOHkEoTN
	SdaveJri8iyTHEs5ePikJdScTXYaWoXDgygUSsXnv
X-Gm-Gg: AZFdTZex1DB4A7zjtQTaauxybQ+ynmFa/flXggM95U8eXNVcvd/Gw/ooI7jYFkut97O
	I4NBlJzAc8ajq+3o5WRSYkp/rsOmPtEbvFuKwuQ+eGigLo5z086bwtrU+1Qv7Txr4klN2zbzFJ5
	EAvRtxnuJIjnJULgkB1/IX3XCxt3VFTtjXRXdGnDhUk7q0kMbNvP2X/y5wfv0d5wUZFNHJQZz8Q
	HLaDi9PdlMh3DgZ18J+C/O5dE2yB5iFif9m5LN6Jw5uudkJT1fCbjrjGM3dQVq7tmOvwKb1Baq1
	5TtCp6hM2WveCcbYx76n+btlzFVsG33UrD8+dcda6turSgM4m3MxvIaXxmN5ZDiX/bJcvJ+zSdW
	82UaairLi4O7zZTATj/W9P9w6dYFuumNumSNKZsijmPovhOOya/K4BWvtMjsnn4pdX+OOgo7f9c
	D+wdOdH6FP/NB04iOM4mTFd1mGgH9q7hw/qZR0+RDoNAFB6QBh1u3kiNGK85wbdevTyPiYjpTvL
	190FH37xhL/X8FH3VSDmrUHEu1uMis=
X-Received: by 2002:a05:600c:4e55:b0:4b8:4af2:88b3 with SMTP id
 5b1f17b1804b1-4bc0ed3d200mr111185e9.22.1796750950412; Tue, 08 Dec 2026
 09:29:10 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
 <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
 <CAKwvOd=4jkM46z+=xG2g8XRjq+au3eUuyX-__2hvRsqBOK5bXw@mail.gmail.com> <axfPeEoRWCmwMRpN@gremlin>
In-Reply-To: <axfPeEoRWCmwMRpN@gremlin>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Tue, 8 Dec 2026 09:28:59 -0800
X-Gm-Features: Aa3M54qySu48ZnN6hYKKIrs8JogmOiKRpvSh8xyVrKBmnV71RVNY91YGRjHgMD8
Message-ID: <CAKwvOdnSdkdMS9+V3h8KVoe-9XeUWiuo2Kii6x_tPxu2Z+xJ0g@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/vma: fix mk_vma_flags() failing to constant-fold
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, linux-riscv@lists.infradead.org, 
	llvm@lists.linux.dev, Andrii Nakryiko <andrii.nakryiko@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 1:42=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> On Mon, Dec 07, 2026 at 01:42:18PM -0800, Nick Desaulniers wrote:
> > On Mon, Dec 7, 2026 at 12:14=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kern=
el.org> wrote:
> > > diff --git a/include/linux/mm.h b/include/linux/mm.h
> > > index 3826e51b1bc5..d0b304e69bc3 100644
> > > --- a/include/linux/mm.h
> > > +++ b/include/linux/mm.h
> > > @@ -39,6 +39,7 @@
> > >  #include <linux/iommu-debug-pagealloc.h>
> > >  #include <linux/kcsan-checks.h>
> > >  #include <linux/vmemmap-optimization.h>
> > > +#include <linux/unroll.h>
> > >
> > >  struct mempolicy;
> > >  struct anon_vma;
> > > @@ -1034,7 +1035,8 @@ static __always_inline void vma_flags_set_flag(=
vma_flags_t *flags,
> > >  {
> > >         unsigned long *bitmap =3D flags->__vma_flags;
> > >
> > > -       __set_bit((__force int)bit, bitmap);
> > > +       /* x86 arch___set_bit() is inline asm, preventing constant-fo=
lding. */
> >
> > ^ it's perhaps worth fixing that. We've had issues in the past where
> > kernel devs thought "I need to go fast, inline asm is the right tool!"
> > then pessimized constant folding at compile time (LOL).  We've had
> > fixes for that in the past (they usually involve __builtin_constant_p.
> > Something like
> >
> > void foo (int bar):
> >   if __builtin_constant_p(bar):
> >     // straightforward c code
> >   else:
> >     // inline asm
>
> This does fix that, and I don't think it's really worth adding additional
> complexity here just to optimise an unusual runtime edge case.

I'm talking about x86 arch___set_bit().  If there a further callers of
that, likely their constant folding is getting pessimized.

>
> What we actually care about is constant-folding, and using generic__set_b=
it()
> resolves the issue.
>
> --
> Cheers, Lorenzo



--=20
Thanks,
~Nick Desaulniers
