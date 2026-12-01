Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144970;
	b=Bx6gArEeght2czBwwxkGZBTQ9ID1/r07xJYPqv6FuXoPEt7nqkq/7Km8X+b3uqR4lIBx
	 Khi/xSn5Igm7uldN9p7EdYhU/9QImmp9yL/yvszmwD1VcNAHnrvBtTFiuZezEOiy1YN4B
	 DqsllP2nN8892DVdLjF2qolVH8WX/0FqvzlTSIrlcH1YTM3F3Xy4AfDb/kriefEeapNeF
	 /SvWeflNTa5m2/Z/5GjqE0QtWa1XcU76RPKPf5Yb2jF2Sb45PykYLOM1DgPOj7CKBx/qV
	 soYHv8XWbvJWNTVZ/icLW7yHHq9CPC/lDHS0ek3lwPKNVtcOWmguj9dVaeYHGp8khRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9vtKgl5Nw/cgbqHN0T2GSJVZxmYka9Xsw1DHvbjDeI4=;
	b=T3G9hK2K2zfOE3zR3sILGGbNpoXLf2bNUwGAqN3TZdv+16uxmDQ0vVLOgTkc4fzwLXjf
	 lsfc0stidH66Rbd4OJCMGb2kp/OG86VzOdCF1LrIKVyeOHDc9Qmd3wYAgdQU/vlLrU9uV
	 nwaBLS/CQ4VuyLttClQHNjcWKyXXccjcMFoFHbu9UdcOb22GyureunHRCn7ADZ0/poOku
	 kms2X7gbMuTFedolUVwF48xp6ZVZ1uGD6xyMNLsVzSNluq5imVxv6hD/3vezEmB/QPmiT
	 DUDnxLTqCbBG1J6dlVL4u1LS/0CjAaSJgFVO0bZWO/rXMmGZaAqpCObBLyERZ64QFDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NeJjX4tH;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A6C606A322
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 17:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0A6C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NeJjX4tH
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so116162075e9.3
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 09:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144968; x=1796749768; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9vtKgl5Nw/cgbqHN0T2GSJVZxmYka9Xsw1DHvbjDeI4=;
        b=NeJjX4tH5IWsu3N/yKExxkCRAL0bVHylbRtQbDVdPIzPbDc23ZCHJf7gNJntAOsY+c
         SRa4F1APlU2qKwjYVkpiSY9Q/a/VzqcTQxz7Q1IruIO+mfPWQ7RaaCbX3rkP7xAtJina
         QA2pcjfGQRJlKRRUfOfntLxh6RXGpc86+lY/jRyrhCYezcK3ySAQ+Dbp+f9pn5zQiN6p
         u6bGzDjPq75/p+d3FIl/7qNQhjX2xMFWozQlQbcf5qlk06U/Bh2ACPGQyirjnV151xNI
         zFrvlDNz0B5SEsgC2COTiT4GXhMSN26oEmjitEMRHok6klf7HT+6H6ZZ5+0vAd5cMQJ4
         lkbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144968; x=1796749768;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9vtKgl5Nw/cgbqHN0T2GSJVZxmYka9Xsw1DHvbjDeI4=;
        b=Atz5APvMvm4y12rjuJtRIeNSOKaR6bJyivZX/PB4eXIr6AZo+3pu8H5XZTDR0nnQw/
         zTB3L91qFNaKlXxw5yRygWAhyGQ2YmJ2sqHoLbJVCwg02x8oonsR0WkQr3OXcW3ZltD7
         WoGhlnFq8qHmOnBMvW6Cg72j+bfY/4UXhNIVkqayVLO+5+tufogEeEQcEeFlk/AioN29
         M99qhVsXylaDTTW90Jvx9UTJB0kMvExFBPP8+3SZjSt7oYclw3GZ1fx5gkjTkZro8WEQ
         OIEtY+rEgylnGbTJ6wMkdvyVbJ1ZOp76SSv9UuJtoSE2YkbTvL2QuXAiydAoYW+DYEqX
         Tysw==
X-Forwarded-Encrypted: i=1; AL+hErHkZD70ccuZLnfXxPu3LxDGLfOvIifPq9qQFK6vaARdeYxv7DKykcA9ouVklZ8zX0tyil5N@lists.linux.dev
X-Gm-Message-State: APuU4Z8RwPu6IKtK7kSwf1za7Ha5C+bzaAP4kp/0cB419REsRG6TBrvI
	psYSWH6vSO8SQoMuPxrhF16snJIdT31pRe3G4Dgko7ZsVFEogpbtXTTV
X-Gm-Gg: AZFdTZfo+xMwx/OfOMZ4gkeW39ySPczS3NrDg5r4RHTozPMXw8M7B5Z50Za58xzkyfQ
	KFsejP1a9pwdg2kwOG9gECWhuR4xW+2efSgnQVjxHl98xDM5a+/kwp5B0kU7L6D0UXUVYTugUjF
	qOtEKzOU50+Zcn3rv+SJDH3IqKm+7W2zFiuCYBJDAF39soEP+MNPlPExSIyitiKaXCfOfWy4zWc
	F8jeCyakfHoAb1oWJLDVmLB1mmXS2alfUCNG9aXqP41l82DC5rO1jX4EEIdkn9kKuad/fgq5U0v
	MitR9HtUWWv0XZijiG2SRU0bomIKG8QPMTWaPSuhAz+Hq7TUvVQEUA7rxsGSmU88mFOBJx1wdtu
	kD8QzKiM8GnlSWaVhZyWyg005+f8csAeNG0codltG+2VDgvJLH4tdjl1XmvFZlCZy8tFWDoj6vM
	p+LV8EQ45WVnH8GC52KnQxYvhGe6o1LVmyk8aQDmQLXE7mCL0tP5/RjCGFk73mDIbraxcdJxfXa
	ea4Jxd7z9x07rCh+hj+kv8ozwzCc63REV0MogFGWR9R+C60WGLM7+hM8p7GMeEAex7n2QJUZ6PY
	OsM5iZcG9tKE71UDESxNR+c9zWCthfsTUdHBe23IRnHe18lrsEU+0YXvcr3rHOiz
X-Received: by 2002:a05:600c:4e4c:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bb88938d2dmr703765285e9.32.1796144968034;
        Tue, 01 Dec 2026 09:09:28 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a68048esm75755120f8f.29.2026.12.01.09.09.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:09:27 -0800 (PST)
Date: Tue, 1 Dec 2026 17:09:26 +0000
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
Message-ID: <20261201170926.39183e2a@pumpkin>
In-Reply-To: <20261201145831.7d897df2@pumpkin>
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
	<20261125174035.1412724-2-nysal@linux.ibm.com>
	<20261126112714.021a3e66@pumpkin>
	<aw7LJHdBGG1IOY5S@li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com>
	<20261201144804.6a0270d5@pumpkin>
	<20261201145831.7d897df2@pumpkin>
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

On Tue, 1 Dec 2026 14:58:31 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> On Tue, 1 Dec 2026 14:48:04 +0000
> David Laight <david.laight.linux@gmail.com> wrote:
> 
> > On Tue, 1 Dec 2026 19:22:06 +0530
> > "Nysal Jan K.A." <nysal@linux.ibm.com> wrote:
> >   
> > > On Thu, Nov 26, 2026 at 11:27:14AM +0000, David Laight wrote:    
> > > > On Wed, 25 Nov 2026 23:10:22 +0530
> > > > "Nysal Jan K.A." <nysal@linux.ibm.com> wrote:
> > > >       
> > > > >  
> > > > > +#ifdef CONFIG_HAVE_CMPXCHG_DOUBLE
> > > > > +union __u128_halves {
> > > > > +	u128 full __mode(PTI);
> > > > > +	struct {
> > > > > +		u64 low, high;      
> > > > 
> > > > There seems to be a mismatch between the register order that PTI
> > > > assigns and the one that C uses.
> > > > It might be less confusing to swap low and high in the above
> > > > and only use 'full' (probably renamed) in the asm statement.
> > > >       
> > > 
> > > I can swap high and low here to indicate that it maps to the big-endian
> > > register layout if that makes it less confusing.    
> > 
> > But AFICT it doesn't (if I believe the AI from google for "ppc64le lq word order".
> > The high bits (from EA + 8) end up in the even register and the low bits
> > (from EA) in the odd register.  
> 
> But that doesn't match a test I just did on godbolt.
> If the order is backwards then you do need to swap low and high
> and only use 'full' (aka full_partially_be) for the asm constraint.

I'm getting more confused. I don't have a cpu to test this on either.
The above AI says you can do (reg + reg), but godbolt's gcc 16.2.0
will only assemble (reg + const*16).
See https://www.godbolt.org/z/KParbvPa7
(and fiddle with what is assigned to [v])

I also found this comment in a patch to qemu:
+    /* Note that the low part is always in RD+1, even in LE mode.  */
+    lo = cpu_gpr[rd + 1];
+    hi = cpu_gpr[rd];

So it might be that gcc is actually getting it wrong.
Needs testing on a physical cpu.

David

> 
> David
> 
> > 
> > I suspect (as in the other email I just sent) that when you do:
> > 	u128 x;
> > 
> > 	asm(... : "=r" (x))
> > you are getting the register that holds the low bits of 'x'.
> > But you want the one containing the high bits so that you can use L[]
> > to reference the low bits.
> > The code might appear to work because on a function call the lower
> > register contains the low bits; so, if the register isn't reused,
> > L[x] will be the high bits.
> > 
> > You might be able to tell which registers gcc thinks are 'live'
> > by adding one to the clobber list.
> > You can't add one that is in use; so it should force an alternative
> > register allocation.
> > 
> > David
> > 
> > 
> >    
> 

