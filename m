Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133162;
	b=qk50cajozD1AlitUr6nVDO+9b1vmALJ8PwwjHEaVg+KIso9HZj2ners4SlYaG3IkwhxT
	 BwitgJsMquXIxr5QYAfUOMm8l8BjjWxV2jHatPgH38c2BTCdJ9pZB1v0OFOXb4PO/KHy6
	 1rE9hD9rl+wcm52mFH64h8curnucUgyUtQW3XDijF8DaLQwRarXaS5Qp3LR4ZrHm0wGRq
	 50hsJQOr96hH57013TMU5zdUBuUgmxSZ0SXq0R5exDrATR8Nt3OebYWOOVCTU/c/58TWu
	 zyePpsrtuQED3j6VznO9fjr+1AVTPAMsfiT6h2gAMivNYtTPYePV83wX5NnOXYpdbPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9PEIYXj0AotTgYd0m6PAkU5uql6Rxgsuc4kPAZfSMWc=;
	b=UCJbn9OpLx/etysSjRbpW5LBZor3GqjZ2A3Huuc5TXqDOIM0GUAADCHYIdJZkgjOjYR7
	 YI1iyBye8ggJwudC6OYLquCpzgeYFEs/XP/nHhQ916tZMvitS+XS8bOEsEH0EpWfWW9W2
	 f6IEWdl6FkUERuDVDQqVQozp7zBagqWzx3Rp6xgJafWj6Hq4U6LXd+FEjVU3ZjR0aztQg
	 FDEf1SBo/5t9P121MZHGPRqdzm2QWSToVePBO9AqK9mYN7cnXhgF3YSS37pTQQtlfVqyS
	 BLEV0Sg9uvdThY4xF65fE/lN9563pWv4dd6W64oRXqbptJl+dE4PN03jW3jU5ywTAdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nvRDiwcn;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8BC3606A325
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 13:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8BC3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nvRDiwcn
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D5B4c248074;
	Tue, 1 Dec 2026 13:52:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=9PEIYXj0AotTgYd0m6PAkU5uql6Rxg
	suc4kPAZfSMWc=; b=nvRDiwcnhMjvTyc0ECEVNEaxs5S46bxsr/F6OcpD+zhUOW
	OGAgWvzVa2KtM6sNhu3wKS+f1pZejdky9IMIH6Q8W+NP1HCy3vPKdvvTm1SOtkaV
	p9rqkg/Nza6VYpwNt4zNOY4lsOxekTw26cxYT+ddqar6yIrIZ7Vxg1NueXfJjefd
	nniu2Gr3uW26kruuqvjC+vk8XT8Dtb7TVgqAgXepSJPMfScApx6aWT8XiAo4F0sT
	ZICpAJFkhmoNMefw4EpESD0u6YPkC34qpTQEwX6Huo3P8q2KuRpTntgT7Uk2w71J
	ovkKkwxo3iOSZ86V8xWpcRP/ggrW3b8M+0BOFZKg==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmt4wqe-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 13:52:13 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D4JTW879884;
	Tue, 1 Dec 2026 13:52:12 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j89nvhfux-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 13:52:12 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1Dq8WK48103884
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 13:52:08 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 065A820071;
	Tue,  1 Dec 2026 13:52:08 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 671E120069;
	Tue,  1 Dec 2026 13:52:07 +0000 (GMT)
Received: from localhost (unknown [9.43.118.134])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  1 Dec 2026 13:52:07 +0000 (GMT)
Date: Tue, 1 Dec 2026 19:22:06 +0530
From: "Nysal Jan K.A." <nysal@linux.ibm.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org,
        Jeevitha Palanisamy <jeevitha@linux.ibm.com>,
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
        "David Hildenbrand (Arm)" <david@kernel.org>,
        Ryan Roberts <ryan.roberts@arm.com>,
        Andreas Larsson <andreas@gaisler.com>,
        Usama Arif <usama.arif@linux.dev>,
        Kevin Brodsky <kevin.brodsky@arm.com>,
        "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
        linux-kernel@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <aw7LJHdBGG1IOY5S@li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com>
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
 <20261125174035.1412724-2-nysal@linux.ibm.com>
 <20261126112714.021a3e66@pumpkin>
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
In-Reply-To: <20261126112714.021a3e66@pumpkin>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: ZeCta9S-pdDJl3R9OkbNFOGxd2AQ7EGW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NCBTYWx0ZWRfX6O1yIwAsfg8w
 2lMfM96gMdrg8GMqoYP1GXkoEMNHx1ZdHhsHq9aTywnbllnPBc41zZiN02gs19JFARVBPXJLsgR
 0F72CzOpRAKM9VYj7mTVAU5lKrbeP9ZIPEcyYlyC9Rw5dXonHVVCf1L/iKQmHW1hx5GeMLI35/1
 TdadCIDVedoCJGym8jbEoPwxL6tYyfCLPtXvxHW/QNj2ILS70wRznaO/hysrLGAIKaIdj0/RQ5r
 cKi5LakGJ3oMUJQY0MGVyuPu8t9mYiVMeDHHKzYOQqtDceA1jdtANEHj22T0xiWmZaMoql51y/q
 rK8rm/JESxI4SNEakZxyRhnxGhUOnd+NWfg5wFTamcvHxoUnfQv0mLNwofhjgPBxs8GEWO2sBXU
 NQJYVfqEyJwnIarscqZuZwZKNWdTAsE9bSxq8u7s/mzGCJa7qPSWGJmNa4O9qA+SndsnW4s0UnI
 qcmcb1IGNRsAQQcLlNg==
X-Proofpoint-GUID: ctO5sEg3gwFTheP-QbSty2uwWS4PeuU2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NCBTYWx0ZWRfX8f6tD0IMoIIY
 ATFGqsYbTn1+dv2R0U54CoA2g5/Jf5RRxMQn5lu/ZvUa8SN3DLRy1cXKqLso2GRMmd59MCHtbrY
 cpgNKBrj9hG1H1As8DABhMAJPne82eo=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b0ed10e cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=lbGONi-W_SEad9FIDd8A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010054

On Thu, Nov 26, 2026 at 11:27:14AM +0000, David Laight wrote:
> On Wed, 25 Nov 2026 23:10:22 +0530
> "Nysal Jan K.A." <nysal@linux.ibm.com> wrote:
> 
> >  
> > +#ifdef CONFIG_HAVE_CMPXCHG_DOUBLE
> > +union __u128_halves {
> > +	u128 full __mode(PTI);
> > +	struct {
> > +		u64 low, high;
> 
> There seems to be a mismatch between the register order that PTI
> assigns and the one that C uses.
> It might be less confusing to swap low and high in the above
> and only use 'full' (probably renamed) in the asm statement.
> 

I can swap high and low here to indicate that it maps to the big-endian
register layout if that makes it less confusing.

> > +	};
> > +};
> > +
> > +#define __CMPXCHG128(name, entry_mb, exit_mb)			\
> > +static __always_inline u128					\
> > +__cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
> > +{								\
> > +	union __u128_halves tmp, r, o = { .full = (old) };	\
> 
> You don't need 'o' in a register pair, it might be better
> to just have two u64 for the two halves.
>

I'll make this change in v2.

> > +								\
> > +	__asm__ __volatile__ (					\
> > +	entry_mb						\
> > +"1:     lqarx   %[r],0,%[ptr]\n"				\
> > +"       xor     %L[t],%L[r],%[ol]\n"				\
> > +"       xor     %[t],%[r],%[oh]\n"				\
> > +"       or.     %[t],%[t],%L[t]\n"				\
> > +"       bne-    2f\n"						\
> > +"       mr      %L[t],%[n]\n"					\
> > +"       mr      %[t],%L[n]\n"					\
> > +"       stqcx.  %[t],0,%[ptr]\n"				\
> > +"       bne-    1b\n"						\
> > +	exit_mb							\
> > +"2:     mr      %[t],%[r]\n"					\
> > +"       mr      %[r],%L[r]\n"					\
> > +"       mr      %L[r],%[t]\n"					\
> 
> If you leave this exchange to the C code it will likely get
> optimised away.
> 

I tried it out on godbolt and it does indeed look better.

> The same is true for the fallback code in the next patch
> where you can use asm("r14") and asm("r15) for the two halves
> of 'r' and then combine them with arithmetic for the return.
>

Makes sense.

> This would all be more readable with slightly longer variable names.
> 
> I'm sure the above and the fallback code could be made similar
> enough to avoid the duplication.
> 

There were some differences between both paths, I'll see if this is possible.
Thanks for the review.

--Nysal
