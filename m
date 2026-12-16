Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436026;
	b=ORLbLTPvHmhSNB53mht3PnjPl6x/vwui01AvQ/n4KXPlYegqdnb9gm7IVJa4pAvugnUq
	 zaRZWtbfsyO2hVrGF4Tr+aVZNUNAgUsF9v/TlzJLNdgfnu33LjKem4swaV5gORfwiUY1+
	 TPg3ruGwh/lt9qyDIjCsoRNUGwB+JpfwjHdAAd3PSDvN8C+sNqPApUY2WBxiUzmoEwVNe
	 1gpw/kJlcCnw7/9v8ZiDcPsbyifPvJ/pIikzra60tnWEbPpFRzPiGXAImnryjO6RPkrL5
	 bw/cMld55SiImviAD32qGjJ8NdKTJJ3akNnH69RWOInUydo+YBymNpvTC0JpXSYqQdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436026;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tZw7ARyP+llD61HF+H4cgNBu8oNHHgKFyyKmTIIxLyE=;
	b=e9P35xOxgoL1Q/FQ4/6GJLgKEfAdSONQF965pF2i3NOulW8sarULWDalUPeGwMmNefUV
	 UHbN+QuZVITkCmoStCoRQzmmZfuqdRCTg4UOHSPkYPAI5kDC5+ozDN9P2G25Zr/3vCf2n
	 HsFo9cDewI3Ob9FjGT7TS/a/k58lpM6hKciYj7wdMV94N9NkH2X21H0AM0qVDC7+xNppi
	 hxs1Qgsiy0i0lTUVYutM6wxbFKhPWJQykLojNZhyodXSn05//Hi6RfcTbxSVQkWmSaGwG
	 d1gJ8zClGDd4w/pMcziVUAcKD3P6+PqupNuaaq2FTCHmbqE1Teva+rAoTEq0Xxj2nQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Qml7cexD;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CC7606A320
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 15:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CC7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Qml7cexD
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGC0R8r1949968;
	Wed, 16 Dec 2026 15:46:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=tZw7ARyP+llD61HF+H4cgNBu8oNHHg
	KFyyKmTIIxLyE=; b=Qml7cexDLVACvhaTTzjsUMIMg8x24FjKd0HvTitpTfUHxl
	ndEqeV/DrvDrVBqjjd9QyQY6ThcqNIa3v7TW9LvYxDhS7HZf4UzI9kpbudAXttD7
	UxgGq8vUjZwPVo2QNzcF7kZO0ee1LxRQCG32/iTVOiYH9PqbUwWgj8a3oG5GOtsq
	+N+9Mu8xDEclcPnANtnNJ+h6ECDeaeiR69L9QI3nE8u/gUXGwTbPBK2kPIiWsKaO
	d3XBpx/cOxDCWGtJTMDkW4fJDccV5B8Pp16sCHUZQVa1Oty2lgO7lYqMHoSUqEXX
	PAGzyhloKEXUzq/UYfNeMaxho0H2x072V7p1xkdg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyempjfd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 15:46:39 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBo10s4033247;
	Wed, 16 Dec 2026 15:46:38 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk725wa1p-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 15:46:38 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGFkaIJ28115648
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 15:46:36 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C119F5805B;
	Wed, 16 Dec 2026 15:46:36 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 191EF5805C;
	Wed, 16 Dec 2026 15:46:36 +0000 (GMT)
Received: from localhost (unknown [9.43.44.66])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 15:46:35 +0000 (GMT)
Date: Wed, 16 Dec 2026 21:16:34 +0530
From: "Nysal Jan K.A." <nysal@linux.ibm.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org,
        Jeevitha Palanisamy <jeevitha@linux.ibm.com>,
        Samir Mulani <samir@linux.ibm.com>, linux-mm@kvack.org,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
        "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
        Kevin Brodsky <kevin.brodsky@arm.com>,
        Usama Arif <usama.arif@linux.dev>, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev
Subject: Re: [PATCH v2 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <ayKmgwz0PDn4Bebs@li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
 <20261210134202.1595683-2-nysal@linux.ibm.com>
 <20261210160557.3ffb5001@pumpkin>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210160557.3ffb5001@pumpkin>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX/DYxoeS5tXbn
 v/CCtgAexsNY6HtU8oeGVgSO1KzGOd8IHBcDDTL/Yk5ktQ6+xfGQWHhTp1Gjhplk8r1T0gJ4Cgt
 NJnlSlAp2JAk1T+O4KcZrII0UZp8cb4=
X-Proofpoint-GUID: R6-pQ7abBNLlbPRHuntiMsc68JreoI-M
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b22b25f cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=l4t0AKNf7Uc3A7qyqhYA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: NNjYaTsqHSMMPhFgkFa6OG1em0PBzGuP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX/HOK/StcMhhZ
 iliQlOw15B1UgC3EyM+f/lpNxGDe+aeLZYVIuyKSiYkQKh4k/AVIDJGBSDmQb1NCVr40Dy50w5/
 vPdubATrpJZ5oanEM/d3TftBWcrrBVO1YjORwjd4OOX/FHwrGQhyDrGM0//uZ48V0CjXlT4Kj5a
 rUAjUqBS3LM64s3CO6C3yyKfgd/AZI8sSL4fnBj108mdQFSW1E0FxQ+fKBl7ff/K3mOWg36TwQO
 Fnuj0xGVM9cB12DOuXHw89iZtb5t64zjJGfNOOP1JCU9HjEjn2eLkz2o4gepUoh/c3ZiMLmq9aA
 frSkw/0q+MimlBxIrl7V582bGRg78wXqoXwVCa8mzvMBYzQ2p6mayVZC5GiK2pNo8pkv1nKJVAT
 3hfVHd3qpQgLyassuMo7nJs8xy5oVUnUaup7SgGJ8P85iC7wbAhx663htV3Gn1XdwlAwFEvYeQy
 M/Ad+Ytxd6Z8IzZ2PMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160061

On Thu, Dec 10, 2026 at 04:05:57PM +0000, David Laight wrote:
> On Thu, 10 Dec 2026 19:11:47 +0530
> "Nysal Jan K.A." <nysal@linux.ibm.com> wrote:
> 
> > +	/*							\
> > +	 * lqarx/stqcx. require a consecutive even/odd register \
> > +	 * pair for the operand, where the most and least	\
> > +	 * significant 64-bits are in the even and odd		\
> > +	 * registers respectively (Big-endian register layout). \
> > +	 * PTI mode attribute gets us a register pair that	\
> > +	 * meets these conditions.
> 
> That isn't really right. Maybe:
> 	 * lqarx/stqcx require an even/odd register pair with
> 	 * the least significant 64 bits in the odd register
> 	 * (on both BE and LE).
> 	 * So the hardware does the swap for you.
> 	 * Gcc's PTI mode allocates an even/odd pair but, on LE,
> 	 * with the low 64bits in the odd register.
> 	 * This is backwards (from the hardware point of view).
> 	 * Resolve by defining a union (that only ever exists
> 	 * as a pair of registers) that has the u64 fields swapped.
> 

Will add this description with some minor changes.

> >    The field names in the below	\
> > +	 * union refer to the register pair view, not memory	\
> > +	 * order.						\
> > +	 */							\
> > +	union {							\
> > +		u128 full __mode(PTI);				\
> > +		struct {					\
> > +			u64 high, low;				\
> > +		};						\
> > +	} tmp, ret;						\
> > +								\
> > +	__asm__ __volatile__ (					\
> > +	entry_mb						\
> > +"1:     lqarx   %[ret],0,%[ptr]\n"				\
> > +"       xor     %L[tmp],%L[ret],%[old]\n"			\
> > +"       xor     %[tmp],%[ret],%L[old]\n"			\
> > +"       or.     %[tmp],%[tmp],%L[tmp]\n"			\
> > +"       bne-    2f\n"						\
> > +"       mr      %L[tmp],%[new]\n"				\
> > +"       mr      %[tmp],%L[new]\n"				\
> 
> I think you'll get better code if the above are done in C.
> (The compiler should be able to pick the correct registers earlier.)
> So in the 'PTI' union definition add (say):
> 	new_pti = {.high = new >> 64, .low = new }
> 

Wouldn't that perhaps result in the register swap for new_pti happening
always? It might be better like you say if the compiler allocates the
appropriate register pair earlier, thus making the swap unnecessary.
I'll run a quick test to see if it works in practice.

> Then 'tmp' doesn't need to be 'pti', not even adjacent registers.
> Indeed reducing register pressure by using two cmp and two bne
> instead of tmp may be overall faster.
> I'm pretty sure you want the bne to be predicted not-taken.
> 

Not sure which might be a better choice. As a test I tried using
C11 atomic_compare_exchange_weak/strong() in a test program, both
GCC and Clang seem to prefer the xor, xor, or. sequence.

> > +"       stqcx.  %[tmp],0,%[ptr]\n"				\
> > +"       bne-    1b\n"						\
> > +	exit_mb							\
> > +"2:\n"								\
> > +	: [ret] "=&r" (ret.full),                               \
> > +	  [tmp] "=&r" (tmp.full), "+m" (*p)                     \
> > +	: [ptr] "r" (p),					\
> > +	  [old] "r" (old),					\
> > +	  [new] "r" (new)					\
> > +	: "cc", "memory");					\
> > +								\
> > +	union __u128_halves retval = {				\
> > +		.low  = ret.low,				\
> > +		.high = ret.high				\
> > +	};							\
> > +	return retval.full;					\
> 
> Just:
> 	return (u128)ret.high << 64 | ret.low;
> should work and may well generate better code.
> (It is certainly smaller in the source file.)
> I've had a feeling that 'hi << 64 | lo' can stay as two registers
> rather than being converted to a 'register pair'.
> In this case that might completely remove the register swap.
> 
> David
>

That does generate the same code. Thanks for the review.

--Nysal


> > +}
> > +
> > +__CMPXCHG128(, PPC_ATOMIC_ENTRY_BARRIER, PPC_ATOMIC_EXIT_BARRIER)
> > +__CMPXCHG128(_local, ,)
> > +
> > +#undef __CMPXCHG128
> > +
> > +#define system_has_cmpxchg128() 1
> > +
> > +#define arch_cmpxchg128(ptr, o, n)				\
> > +({								\
> > +	BUILD_BUG_ON(sizeof(*(ptr)) != 16);			\
> > +	__cmpxchg_u128((ptr), (o), (n));			\
> > +})
> > +
> > +#define arch_cmpxchg128_local(ptr, o, n)			\
> > +({								\
> > +	BUILD_BUG_ON(sizeof(*(ptr)) != 16);			\
> > +	__cmpxchg_u128_local((ptr), (o), (n));			\
> > +})
> > +#endif
> > +
> >  static __always_inline unsigned long
> >  __cmpxchg(volatile void *ptr, unsigned long old, unsigned long new,
> >  	  unsigned int size)
> > diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
> > index f0adbf7ecb7f..f9b5e22dba36 100644
> > --- a/arch/powerpc/platforms/Kconfig.cputype
> > +++ b/arch/powerpc/platforms/Kconfig.cputype
> > @@ -129,6 +129,7 @@ config POWERPC64_CPU
> >  	select ARCH_HAS_FAST_MULTIPLIER if CPU_LITTLE_ENDIAN
> >  	select PPC_64S_HASH_MMU
> >  	select PPC_HAS_LBARX_LHARX if CPU_LITTLE_ENDIAN
> > +	select PPC_HAS_LQARX if CPU_LITTLE_ENDIAN
> >  
> >  config POWERPC_CPU
> >  	bool "Generic 32 bits powerpc"
> > @@ -163,12 +164,14 @@ config POWER8_CPU
> >  	select ARCH_HAS_FAST_MULTIPLIER
> >  	select PPC_64S_HASH_MMU
> >  	select PPC_HAS_LBARX_LHARX
> > +	select PPC_HAS_LQARX
> >  
> >  config POWER9_CPU
> >  	bool "POWER9"
> >  	depends on PPC_BOOK3S_64
> >  	select ARCH_HAS_FAST_MULTIPLIER
> >  	select PPC_HAS_LBARX_LHARX
> > +	select PPC_HAS_LQARX
> >  
> >  config POWER10_CPU
> >  	bool "POWER10"
> > @@ -176,6 +179,7 @@ config POWER10_CPU
> >  	select ARCH_HAS_FAST_MULTIPLIER
> >  	select PPC_HAVE_PREFIXED_SUPPORT
> >  	select PPC_HAVE_PCREL_SUPPORT
> > +	select PPC_HAS_LQARX
> >  
> >  config E5500_CPU
> >  	bool "Freescale e5500"
> 
