Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129597;
	b=jkmlk0dwnyMvDRiGNdsPB9LTonv9szS/KaEZ0iChd+BB0G/PAanXqixiDcEwZenS3qhC
	 CM8rZyTN8cNXIul83CCzB+iizwkVjYXqiBxz5Pysr818IHoYhltLMy6NnyYm1JmVM8MwN
	 o1YdtZyZHf3V2GZHUl6sdrcNatBgMXtRd4iaahMioW4mJC50nEljRnQfCTVqWR34XG/V5
	 15Yoc+QxAxyImJLgcoNL7mj8Yd5nj0oInw5+L5E+OR4Rgo49KIE5PbYSdoyomd8WnTODU
	 TBolqbtFT5J+D9K5U9Z5jczDV8y8h57VAEn75k1sj//D16ikXwm9nq2xMpeCma6QmPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129597;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VeS8bog9zQ/ztg7Y1FcH5O5t9pEADbHDAhTnGZaFAvc=;
	b=LrDe3mXbHSlpx96IVgvXSpd4unU8Aq7YDF2A8eykWWpOBHyduSeDkyGkJDXS7tAZgN7f
	 Duht9QVOijOGrflWGRiqHA0d4lMJ+UNR2SaarzuQNV1IgSi9myNzCHy5VZSO0jTLZ3IzF
	 iuAqrLGRlFIsrLdpuAirtL8p2xVWfLzU/rpu1y3SETO/FyoYaOg/tcyj49jOcPYw1M1H7
	 SRow5UGR9nJufPfn5LOIFNW3WRkdb7KWca426KM7FJxTrxI4499mLMju/88W7r2AJQLtT
	 YS/txHIueK2Zz7Xt5x2g5wG4v6IKdTQr0xfTQvT0zI28FmCbE1VFwp3fNFzay6PlkCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KnmaMS5r;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B26606A31A
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 12:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KnmaMS5r
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AYthp4142835;
	Tue, 1 Dec 2026 12:52:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=VeS8bo
	g9zQ/ztg7Y1FcH5O5t9pEADbHDAhTnGZaFAvc=; b=KnmaMS5r2f3/mxtlCAdp+z
	9nOsupjwtrT67DJrjZiaZKd/SUwF8q1nqGwuLLZYhyChse9Jqo6LmgjxdHr2Xqf3
	XRuZcXHvu+6YohvFFRuKtyqUpJDyVw2LnXrWZDK49swawyd1b7w6q51rh8lp58gT
	FNYw/cRGbA2HT97x/Ab+i4pD0G7pwk4cV1As0KG2sGvu3uhTVQ+W0Hx8BI8/egUD
	HE6g5W+gtVybYe4ohNJoHzqzl4vEMjAEseE7HVOk7EfTy4g8m5U/eBCboUyJyHnC
	YmSqgxfpn4KfFqQJ3SgErf1PKrlryTbA2iWjZ6dJOyIUr2Yf/3RV12b8ipAqI5rw
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmt4nng-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 12:52:41 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AYKvs2844713;
	Tue, 1 Dec 2026 12:52:40 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j9u5frpta-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 12:52:40 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1CqZpi36897198
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 12:52:35 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F21212005A;
	Tue,  1 Dec 2026 12:52:34 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 723F02004B;
	Tue,  1 Dec 2026 12:52:34 +0000 (GMT)
Received: from localhost (unknown [9.43.118.134])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  1 Dec 2026 12:52:34 +0000 (GMT)
Date: Tue, 1 Dec 2026 18:22:33 +0530
From: "Nysal Jan K.A." <nysal@linux.ibm.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        linuxppc-dev@lists.ozlabs.org
Cc: David Laight <david.laight.linux@gmail.com>,
        Jeevitha Palanisamy <jeevitha@linux.ibm.com>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        "David Hildenbrand (Arm)" <david@kernel.org>,
        Ryan Roberts <ryan.roberts@arm.com>,
        Andreas Larsson <andreas@gaisler.com>,
        Usama Arif <usama.arif@linux.dev>,
        Kevin Brodsky <kevin.brodsky@arm.com>,
        "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
        linux-kernel@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <aw6-J9gtWTeRN-JS@li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com>
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
 <20261125174035.1412724-2-nysal@linux.ibm.com>
 <82516881-5ffa-40f6-9d6a-549fcbb0ab00@kernel.org>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <82516881-5ffa-40f6-9d6a-549fcbb0ab00@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: mjD31H6_MIKi3Dtuw2hPXAsPeajD3I4W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX1LQc77Sf2GsJ
 VHScUrOY6/Fcrs0U1RDIWTME84TD8tSH0ajgwZh3oH2onNpKOhNGAvVW8DDi5kqPrMBBpt5fxcT
 /eVPfxQy1psFyMlskUqQYRe4JVVf7+lemr7D7li97EocX4WlInAe6jHwttjNS+I/PPU1W2B2kxu
 md08vmvgbKJUmKdpcDQXbeHm4ocGMvIXJU1dhvBZ3EDthZToZXd9O03drwZgIFBb2C8XnE7uCOy
 b26dFZP+vHdGy6D/mdP0/VyjjMe+aNMMaEjUXiNsbpAABgJFZVYBRIzKrTw3t2a9LlpOVquFeEq
 nrgVj9iXMxq98wv7uKFz9Xx8UPTYG0iAl9MMFOiZm36Kko6SSNbvh9y3eoUpc30Zd9WU+xgBo9E
 AvoTuPoNyz0JCX1rbz2b74pFx7rrmDloXVdV+E0PsS8PJG2278GF43lcr8lN15/AALNM8dZSdQt
 3sXPx6fHgSgKVRKtvQw==
X-Proofpoint-GUID: i46h1cWbF4vwYVX204IMEjc0i-xeoQCV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX8MwSCXKcuvXq
 uPHxnk4TvouaH5k8QxayTpXTl24CQsOv9hlk2djaEElMFnaq1ntNhBidXCg8ZZXpKxT/b7oLiHJ
 Y3GSNX4cEzUe2LljWOsQxuRt18cdbqA=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b0ec31a cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=Exs42Pll3bSOegm_MG8A:9
 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

On Mon, Nov 30, 2026 at 06:58:11PM +0100, Christophe Leroy (CS GROUP) wrote:
> 
> 
> Le 25/11/2026 à 18:40, Nysal Jan K.A. a écrit :
> > +	exit_mb							\
> > +"2:     mr      %[t],%[r]\n"					\
> > +"       mr      %[r],%L[r]\n"					\
> > +"       mr      %L[r],%[t]\n"					\
> > +	: [r] "=&r" (r.full),					\
> > +	  [t] "=&r" (tmp.full), "+m" (*p)			\
> > +	: [ptr] "r" (p),					\
> > +	  [ol] "r" (o.low), [oh] "r" (o.high),			\
> > +	  [n] "r" (new)						\
> > +	: "cc", "memory");					\
> 
> Why a memory clobber ? Is it to get a barrier ? Otherwise I see no direct
> hidden memory modification in the sequence.
> 

Yes, to act like a compiler barrier. I see a similar clobber for other
cmpxchg implementations in this header file, so took the conservative path.

> 
> You get much better code if you leave the last three 'mr' to the compiler,
> something like the following IIUC:
> 
> diff --git a/arch/powerpc/include/asm/cmpxchg.h
> b/arch/powerpc/include/asm/cmpxchg.h
> index efd7261a4a53..1770d48a11b9 100644
> --- a/arch/powerpc/include/asm/cmpxchg.h
> +++ b/arch/powerpc/include/asm/cmpxchg.h
> @@ -651,9 +651,7 @@ __cmpxchg_u128##name(volatile u128 *p, u128 old, u128
> new)	\
>  "       stqcx.  %[t],0,%[ptr]\n"				\
>  "       bne-    1b\n"						\
>  	exit_mb							\
> -"2:     mr      %[t],%[r]\n"					\
> -"       mr      %[r],%L[r]\n"					\
> -"       mr      %L[r],%[t]\n"					\
> +"2:\n"								\
>  	: [r] "=&r" (r.full),					\
>  	  [t] "=&r" (tmp.full), "+m" (*p)			\
>  	: [ptr] "r" (p),					\
> @@ -661,6 +659,10 @@ __cmpxchg_u128##name(volatile u128 *p, u128 old, u128
> new)	\
>  	  [n] "r" (new)						\
>  	: "cc", "memory");					\
>  								\
> +	tmp.low = r.low;					\
> +	r.low = r.high;						\
> +	r.high = tmp.low;					\
> +								\
>  	return r.full;						\
>  }
>  #else
> 
> 

I have something close to this in v2 that I'm working on. David suggested
something similar as well (to use arithmetic, I assume a shift left + or
operation to merge the low and high 64-bits). I'll test both and see what
works better. The swap in C does indeed produce better code when I did a quick
check on godbolt. I'll do something similar for the fallback path as well.

--Nysal
