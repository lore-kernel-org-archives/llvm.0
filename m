Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163626;
	b=R3YqJwTqTgZxCGQXBTuXiXbczVaqKsNiwG1Kckm6ONXgPrxuNhzwiTpeHlv36MmrrGGn
	 ULuKcKc3eb7Q9inG6a7rXfFvDJ2iEYqQspFUGlnjZX/NUZSvi7ahi6Z8gzfpGipQV2pqW
	 BvdWMx5ospqQc++/hKXdX7bWcYGClzHY30NRK4fGcXbGLPeXhAAXtGhoqwWSTt4GpXOf2
	 +K1GLGfsEm30r/c7Qh2qIHCFggQNF3PphGNiRtEn1boTTSiig8+PGz+wdsiLWCi2GfVQu
	 1SLOmL0Mp2NYNipoSoeoqnESL8EooUgIOymQU3unWYffgtT0JpRpRkhOWzLCeorw0YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9f0FGRklgS+w051l5RwetNuRSzHyXgPGAaMPGVl5TOQ=;
	b=Z/h0xqvk30ZnVubCxJ2JUz3/572iFRZvMQIGDAIBrgxBmN2VefIsBu2oDIhxHkQzMOiN
	 HVnDloCG6YcwawY2NZ0K309WhMkExNalfkmi1MwqSCL9YT+azYJhB4Z6D0cSwyt6ATniS
	 xGUvqPdbL1o2fpETKZf141aDAfOFqZkzr10SFofWlRwxMCyHyP5OacXit2NX4hd7JOyup
	 rK6Dq+OHN1Z/y86kK6RrqHPr5NWgvF0penkZ7UsJaxBzW9JtYKximMZ1RnBSlLpqJ+ALx
	 n9t0pobquv3GRbYawhHjq5P8bOnYiX0Tci9q96JNSTOupzZOeOfpmYlfEcztxlFshyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GJGDz2/V";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951A8606A31A
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 22:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 951A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJGDz2/V
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso117971985e9.3
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 14:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796163624; x=1796768424; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9f0FGRklgS+w051l5RwetNuRSzHyXgPGAaMPGVl5TOQ=;
        b=GJGDz2/Vb3wPldoRs+LdKY45Oe8Z8rJawbKc2kMAPWx81mx+0v4j0Dlw4KBDDhYwal
         OC+CvIVDMXZxdioB4csY5PifgpCutV4GkfAgaAZRon+WK7ZDd2bX8mmfe5P9PiEH4KPh
         ZHZ54Tv0GAVe7HqJQeH+24S1Fy5VMiGr4xn8Q4H2nmYvYLIevqX89QwI99IABIc2h2WX
         rE4FtfMZAdou+xwoxY0/VTKwIIWhz2eAU0GdU5/JbEc1l5q87VejDannFgmFlevgpeeL
         CFDUPTHzXlzw/9wELkIBlL5RDpHuC2doQDRhk1tFzCFg96ns0axAMXVu87PLvYBlpBVl
         Z1pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163624; x=1796768424;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9f0FGRklgS+w051l5RwetNuRSzHyXgPGAaMPGVl5TOQ=;
        b=gU8EDnt1DaAPC+hiB5N60cKEdNsOTb0Os7uDeSx5pfQiiYAHMsSyGyVLRDHPoNVkEK
         bZRX+EnTTXLuGn4bdsc4qTLFp5Z89ouxd9ekVy56oaFKC3NGbSTilLdw535Dv03/lZJt
         FLOFys84ByafSs6ShAVGm1tkJp/bJVtbbvkXrY74vTx6xidaBZHSE26H7Htb4bL8x4Yf
         zhBzy69rZCfZjCxK5yQxuLHm124v9j6wi0Vgu0WALbTMHefAtEtXRP4xbVUDGYzX9ZkE
         PMmvDgduGRdJa8MR14yzgcFrRHVsZS+LcOfTVabbWaVp9tg0gphJdW6TiwDQiwnRdHUL
         v2Dg==
X-Forwarded-Encrypted: i=1; AL+hErGFhvaxzW50yo1hhHq9lyoTtcFJg3eZkcpaXpcI1XwhJztpUImI+4XqerwVYcysXLW/e1ro@lists.linux.dev
X-Gm-Message-State: APuU4Z8bbajkco5GHA/fWrVWE4UmWewSHV6e8fSQKu1lKayEBe+NboI+
	u2qDybKgjlm58WvMDYtyMAqXz0ovk49Lb4k08jHAWHBDGID21ErproN7
X-Gm-Gg: AZFdTZdgT5DTFg+AANkpvaHANW4VUhyCpgKMK9X2JPXIwNQq0Go3kplb3M0ue+hGM+E
	yyEvAXv36HuOOXVmH1KyH2Trfh1xA3z/m8iokG6DPwemTcZUC77/f0UvV2RB8Dmlpg+6U2DCPU1
	YV9o8YH8+Wub9NplFsECHe3WLecl7W/98q2hZg75qDzQi/IH3cSiU4qlJrEo61l5Gv87IrZrP9T
	oOE+Uv+14o/Fs9VnUoKRkNIo6ac3Zzn+1AfeGzvUwFS7pyobh2/QInfdG8Q+1WP5Y74cJEprDW9
	6AKMqTazWcKafGSA5TRdmMPIxNSOTfTZEjXOa3PRyXJ7hTmjMy8nSbloAKDfqzWliCjTL1VlHLK
	pMfwjumPvXDFKV+I5dhnuM+4ZJVhK4PA4B4t9FXC1DRpchrSFrvQ+Iw2p5ycG/hS6x9cIxeSAGP
	DlDcZz+kmbBfc9Q1m3pc3SSetGC/rCgF6qSlkQy1xNbTPVrfNNNXZpT3R9vYV7r9/n8Pfgl355m
	+eey4QA2b8PtK9Q9drf9/N186fyJBpfoYjH4AtH6GFNilkMQEQzTQoh9P7qzXFEtfRNH6Oa/snd
	diBxZFwg5hZsbksLkF6X9CmJ1Iz4MPBIqnLFJPkUKZi0OmBSn+ccR0Gh6IaQmFPF
X-Received: by 2002:a05:600c:1548:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bb88800013mr813935605e9.6.1796163623793;
        Tue, 01 Dec 2026 14:20:23 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb97e5356sm384941995e9.4.2026.12.01.14.20.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:20:23 -0800 (PST)
Date: Tue, 1 Dec 2026 22:20:22 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Nysal Jan K.A." <nysal@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org, Jeevitha Palanisamy
 <jeevitha@linux.ibm.com>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)"
 <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Nathan
 Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>,
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)"
 <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, Andreas Larsson
 <andreas@gaisler.com>, Usama Arif <usama.arif@linux.dev>, Kevin Brodsky
 <kevin.brodsky@arm.com>, "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <20261201222022.166b43eb@pumpkin>
In-Reply-To: <20261201170926.39183e2a@pumpkin>
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
	<20261125174035.1412724-2-nysal@linux.ibm.com>
	<20261126112714.021a3e66@pumpkin>
	<aw7LJHdBGG1IOY5S@li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com>
	<20261201144804.6a0270d5@pumpkin>
	<20261201145831.7d897df2@pumpkin>
	<20261201170926.39183e2a@pumpkin>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 1 Dec 2026 17:09:26 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> On Tue, 1 Dec 2026 14:58:31 +0000
> David Laight <david.laight.linux@gmail.com> wrote:
> 
> > On Tue, 1 Dec 2026 14:48:04 +0000
> > David Laight <david.laight.linux@gmail.com> wrote:
> >   
> > > On Tue, 1 Dec 2026 19:22:06 +0530
> > > "Nysal Jan K.A." <nysal@linux.ibm.com> wrote:
> > >     
> > > > On Thu, Nov 26, 2026 at 11:27:14AM +0000, David Laight wrote:      
> > > > > On Wed, 25 Nov 2026 23:10:22 +0530
> > > > > "Nysal Jan K.A." <nysal@linux.ibm.com> wrote:
> > > > >         
> > > > > >  
> > > > > > +#ifdef CONFIG_HAVE_CMPXCHG_DOUBLE
> > > > > > +union __u128_halves {
> > > > > > +	u128 full __mode(PTI);
> > > > > > +	struct {
> > > > > > +		u64 low, high;        
> > > > > 
> > > > > There seems to be a mismatch between the register order that PTI
> > > > > assigns and the one that C uses.
> > > > > It might be less confusing to swap low and high in the above
> > > > > and only use 'full' (probably renamed) in the asm statement.
> > > > >         
> > > > 
> > > > I can swap high and low here to indicate that it maps to the big-endian
> > > > register layout if that makes it less confusing.      
> > > 
> > > But AFICT it doesn't (if I believe the AI from google for "ppc64le lq word order".
> > > The high bits (from EA + 8) end up in the even register and the low bits
> > > (from EA) in the odd register.    
> > 
> > But that doesn't match a test I just did on godbolt.
> > If the order is backwards then you do need to swap low and high
> > and only use 'full' (aka full_partially_be) for the asm constraint.  
> 
> I'm getting more confused. I don't have a cpu to test this on either.
> The above AI says you can do (reg + reg), but godbolt's gcc 16.2.0
> will only assemble (reg + const*16).
> See https://www.godbolt.org/z/KParbvPa7
> (and fiddle with what is assigned to [v])
> 
> I also found this comment in a patch to qemu:
> +    /* Note that the low part is always in RD+1, even in LE mode.  */
> +    lo = cpu_gpr[rd + 1];
> +    hi = cpu_gpr[rd];
> 
> So it might be that gcc is actually getting it wrong.
> Needs testing on a physical cpu.

Answering myself again...
It might 'just' be that the resister pair assignments that gcc uses
for __int128 are the opposite way around the those the cpu uses for
lq/stq instructions.
That means that you can't use lq/stq to read/write an __int128
from memory.
The asm code is all consistent L[x] accesses 'reg+1' to get the low
64 bits (ie the LE mode the cpu is inverting A3 as well as inverting
the lower address bits).
So I think you need something like:
	/* gcc assigns the registers in the opposite order to the hardware */
	union reg_pair {
		u128 reg_pair __mode(PTI);
		struct { u64 high, low; };
	};
and then only access high/low from C and reg_pair from the asm constraint.
(It might need a bigger comment...)

David

> 
> David
> 
> > 
> > David
> >   
> > > 
> > > I suspect (as in the other email I just sent) that when you do:
> > > 	u128 x;
> > > 
> > > 	asm(... : "=r" (x))
> > > you are getting the register that holds the low bits of 'x'.
> > > But you want the one containing the high bits so that you can use L[]
> > > to reference the low bits.
> > > The code might appear to work because on a function call the lower
> > > register contains the low bits; so, if the register isn't reused,
> > > L[x] will be the high bits.
> > > 
> > > You might be able to tell which registers gcc thinks are 'live'
> > > by adding one to the clobber list.
> > > You can't add one that is in use; so it should force an alternative
> > > register allocation.
> > > 
> > > David
> > > 
> > > 
> > >      
> >   
> 

