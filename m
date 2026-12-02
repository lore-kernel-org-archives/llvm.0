Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205471;
	b=mHZcvO9GjSmP1HxZtsm3UyIiDi4rp2Oik8tTrISVAvN86LcO6SeNeV3HRti4FKN3Yrwz
	 uEfNWAGWh6hu5JChqLaw7RbKEKXp1/LhG9l3f3ok9WF2tEePRGf2v16RbP1SBMRIP6vfL
	 2Wg6IS6iQxP+v5dmRTsM2Erpy21ZDv5XBjDHyKE25AG1sBS+ojKtAY4nK+Jg2rDFj6jvp
	 3fiMJpO001xH+ZuKENyNw6MqHg1ubDuGeUdkF4L2sWxlMPRhJBAnDvAlboF5ITQ7pF+mP
	 aMX59hBu/3A5ICHQPTaQgoRLZsAT40aEfgEtwKRK/+Zwga6WRyWbNt9CtiW3ydUhiRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6VGvhae/fl7pD/HYQcqE25t0PK/Fm/OSuGksc54BM4s=;
	b=Upw71pPAx5UIHi1ogxrvmbyMKt1K5MaO29EDu8zIriP8kG2N8u1QhyK28+z0TL5QpC7q
	 P0M0jLTUovVTK5htwRml0OKreRvg3JnYuEmpPIciZN6e6s5i4xrmJtjfGLYyGbiDoXvLn
	 fV/ObN4KHBpI+fmTaC464I/lvDdMdHEF6b9IdGfh9R/4sJwpoU9tab6Y3CcHk3GM/OvlV
	 2LWMs9uPUmM+wP2RF3XPGLjU/iyGf9KLKVaWnWc+DHHy5c6tH8CvZxXUjVs36gc+9KzHn
	 iDAAuYbKnsgYPLOdiBqDUABWU3UvaQFLmZF5VW0RARM/J2EqAe6uoiEME/fMAWtYMCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=La5iqjb3;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0028C606A325
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 09:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0028C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=La5iqjb3
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so8167334f8f.2
        for <llvm@lists.linux.dev>; Wed, 02 Dec 2026 01:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205469; x=1796810269; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6VGvhae/fl7pD/HYQcqE25t0PK/Fm/OSuGksc54BM4s=;
        b=La5iqjb3e+ALjaZmoNGuwwT49m/Bny+xHsXQ+7U/8nrMIuxBhoWDTj9cNQE+kKi1qC
         VBhDCNjROA89/XZqrUJAvbJ4GvL3R53EUr9T8vrKKQ8BPTBOuu5Qx+1ObwXF1Az7sLeO
         alssZY5oTNq4VgHEP7uIP8pW9ZVTftISebC34U3HZEtOopJH0BnL1Bt141HgWJOO5mgq
         iyuX8Riir/4LruXfSJjIqZ0xy4tUmtZQSYkRMKE/N+zAUh/5N7g9ELPlgIs/As13XeLQ
         aQfwzRCXZOMiyInUTREw7wkd6GzRHTSieUKs21H6W9rnJAS1wJDet2ecHZfqu3O1rWbV
         z6ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205469; x=1796810269;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6VGvhae/fl7pD/HYQcqE25t0PK/Fm/OSuGksc54BM4s=;
        b=kOCezZaKe/2tJq3vYznVs92siF8Gy2KSf/Y8R/4I4ObobEdqxh6ZBOBJxzmhCqLLo+
         L2yvMLKDMZkDjm9uCi8jEvF+JSeUQ4+PYe44Z3DJMCD1j6mto2ySpZ/C4klr69k4fB7V
         801G8P+fcGi4DSAq2uQKBWLhKbQ/y5xiMXBrL30qTffOBORIJ8QL9pTiRv0CXfTiuRwN
         bJoa8hjQ8/FcWm0Lr77vX+shKpMC4JA26a31SPBFke4YruRGQzHQiETmshCS+NZwqbd6
         /EOzveM7A80Vi4iZ9fozrVlJxDC11de/+fD0OAsaDoinWfypIelKuwPHRRVgrSr6VJtP
         ds9Q==
X-Forwarded-Encrypted: i=1; AL+hErH0urY2E6Z9IREvgaGbcZj1VhSVylVKnUVh3KOPCeJjwq2bG0BRyx4hHgLniym9OsFOkLNv@lists.linux.dev
X-Gm-Message-State: APuU4Z9WUZtMuk5YmiSMN48tzWTiVA8LEvjDBs+5PlNsKzysAZqeIDQu
	AeyxLDcaTE/opF42TV/SpbGo2U6EuCMQsLr3C5cgW90gsS7is1jWSqA+
X-Gm-Gg: AZFdTZfxl5FBDHzEj255NxIm1IZJUE5wsyzlUmpCFy5rD2OQYLCLGdsK5amlPwB2nn/
	TbgCmDz6ckefl8GR/nGscAe+WmsyFvAICyvDxJeu3KBysj4OkjjS4+j10pbOgQTKM3zbVvD7k6u
	nFU5Isago5a3y1OVm6BPx77yDhRye4RcDl/2kQBJshOhC26DbUvfYXDwFSKAmo1WNpptpIy3fyt
	jtPwjKSqwSnj0iYEZh7dYyObKPnV7HR5pDJrg3NyRhs/di6xgiYDpg7LdSqh0VR+igHb3ry7cmz
	IoT2a79cbdvqgzbp1aTZAfV32CwG/6Ql2XSNAw9f8eOAXqgVYV6+0EqlFry2LZF4MsUD1EArgPm
	yyGo3+dHZcF99fWHPsk5tGBv1utHYbrLzb4ur2+nNQzXUttq8j3qBHpK9Fmgy3mlSxX/DGjsvN8
	3PDmBopNtFgkzZ1Hj7HvDrRv5PrxN35QhLBNijuWEITXVrCBt6gUcfD9lSLLenmvFUCM7ugcaFe
	uqM1zp75u60fG9YlMA7sWdbAZuDJfcPzDST8rsxkxgHOE/c2xChlEcZyG6+NqiMANmEKbrXtUZh
	qxpe1gbscwpaTg3aRO68sQNIeTpFxb9Ur3kaR1cE94Sv+RoDEZL92F6LY1BAJlFa
X-Received: by 2002:a05:6000:27c9:10b0:4af:7577:65b2 with SMTP id ffacd0b85a97d-4cb978d597cmr4161190f8f.52.1796205469299;
        Wed, 02 Dec 2026 01:57:49 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm74325985f8f.30.2026.12.02.01.57.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:57:48 -0800 (PST)
Date: Wed, 2 Dec 2026 09:57:47 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "Nysal Jan K.A." <nysal@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
 Jeevitha Palanisamy <jeevitha@linux.ibm.com>, Madhavan Srinivasan
 <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas
 Piggin <npiggin@gmail.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Nathan Chancellor
 <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill
 Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, Andrew
 Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)"
 <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, Andreas Larsson
 <andreas@gaisler.com>, Usama Arif <usama.arif@linux.dev>, Kevin Brodsky
 <kevin.brodsky@arm.com>, "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <20261202095747.0009eb79@pumpkin>
In-Reply-To: <82516881-5ffa-40f6-9d6a-549fcbb0ab00@kernel.org>
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
	<20261125174035.1412724-2-nysal@linux.ibm.com>
	<82516881-5ffa-40f6-9d6a-549fcbb0ab00@kernel.org>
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

On Mon, 30 Nov 2026 18:58:11 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Why a memory clobber ? Is it to get a barrier ? Otherwise I see no 
> direct hidden memory modification in the sequence.

I found something horrid during testing:
The compiler (gcc) will spill the value of a memory operand to stack.
So:
long f(long *p)
{
    register long x asm("r3");

    asm( "opcode %[x],%[p]" : [x] "=&r" (x) : [p] "m" (*p));
    return x;
}
compiles to:
f:
        ld 9,0(3)
        std 9,-16(1)
        ori 2,2,0
        opcode 3,-16(1)
        blr
That really isn't what was intended.
(I suspect it can also to the same for an output.)
The only way I can see to avoid that is to explicitly pass the address
in a register and use a memory clobber.

I wonder how much asm assumes a "m" operand references the
'obvious' memory area.

I'm not sure what the 'ori 2,2,0' is for.
I also tried casting the pointer to a struct with a 'char x[]'
member - that generated an ICE when it tried to copy it.
Using volatile makes no difference.

David

