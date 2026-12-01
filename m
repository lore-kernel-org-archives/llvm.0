Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132644;
	b=KcXh5fk3C8ayZXfFD0+bH+iLSIJg8srhGK5UJQKSw+WNJ0VdWfUz8ROw5JXq6Z/iJgIP
	 ZGoo2y1gc8uG7QfMfixDYwigzOHXIjXfJuyTvZUXFp4m6kUH49O/7PPXXAWYmgDusi7Gz
	 /ulonfAGeZHxTbNu4zTAxwsO4AM/vOJN+Hz958kLseJ6xbt5KbRLZQLngzeMaEC6J/bo8
	 IN2dYWzifAOL6kvoGBM3PpSu0CaB9NOBgxgZO+PFNnZzE1uDGkOWw8McR7xh/awIUtPIU
	 wjU9z0xTlv38HCxKsQgJ5i6yRwww2nCfZwhAk8PiIiwUdZqUyYLzfp3wVgF+sZJ0ExA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132644;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6GsR+ki/GBSAjlnsFnJGCFw4Xuua+c9pwggeyRgaXBM=;
	b=ZR2XAyl6ewl774PrmgWWwlyrUq33m3gJb+9bdRXPa2DqyFhfrSLBspdAuNj3Jx71CWOW
	 /Fooab9Wzmxxs30SJOAWitQzNkp1XCM0assG0irQU8FLPkeWLnVEy5p//+oL8g5mhplgy
	 ZDyd45vMOsM5o+H23+fEc2wvwAn4L8WXOfYgbX6WhxSLnLiS7Q6WKIFhBkknx0YMCOEuv
	 Q1xRkc+ZAEeUUowlLJFW5rCP7STfrZKGzXMlLEvXnO/4k0Nm0FZreucx+idrKHksZaE08
	 ALoKdZLfA2XjTZonDnU5+MygALK8XGzTNS4VKSQTtVsb84z9NPvCcivGpN9hhwx66lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KzhCRYGR;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445AE606A33B
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 13:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 445AE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KzhCRYGR
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D4eHd1876088;
	Tue, 1 Dec 2026 13:43:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=6GsR+k
	i/GBSAjlnsFnJGCFw4Xuua+c9pwggeyRgaXBM=; b=KzhCRYGRNS/KqFLf0VvUOr
	hOXJlz44rAXpZW2m+w+qwqf243bGyNjdXJtilLoBA1S/M73fP7GtvbKZuS4LULpA
	xgpsbnsiJo2uv+BtQMaxzqfqCKjvuKk3m0Zp9v6plEOHJC7fZ2DTUhm/IaCN2Kx9
	bKxu9tAVlkjd+Y0tsazu6+HRwWJlWzKqpIyjoBQW4NZsRrNsShp1NkG7wIyWfBHJ
	56iDP2/lOco5jfRljxZYRA7E8O6zz6wqLOQSCPke68DXFUa2N/0cNLhecCqNL881
	JJpQ9oq1CN3omhXiqJahYuImuOAyMQhp0ZW4M6rug9VqL6/1LxqKGSFtQjmFO3QA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pku497v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 13:43:41 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D4JRL879884;
	Tue, 1 Dec 2026 13:43:40 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j89nvhetj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 13:43:40 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com [10.20.54.100])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1DhYIk47841652
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 13:43:35 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A791120095;
	Tue,  1 Dec 2026 13:25:34 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4280220086;
	Tue,  1 Dec 2026 13:25:34 +0000 (GMT)
Received: from localhost (unknown [9.43.118.134])
	by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  1 Dec 2026 13:25:34 +0000 (GMT)
Date: Tue, 1 Dec 2026 18:55:33 +0530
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
        Yeoreum Yun <yeoreum.yun@arm.com>, SJ Park <sj@kernel.org>,
        "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
        Kevin Brodsky <kevin.brodsky@arm.com>,
        Usama Arif <usama.arif@linux.dev>, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev
Subject: Re: [PATCH 2/3] powerpc: Implement 128-bit cmpxchg fallback
Message-ID: <aw7Gz8tLvyDbUK2j@li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com>
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
 <20261125174035.1412724-3-nysal@linux.ibm.com>
 <20ce451a-6dbe-4b49-a553-7cceca56f94f@kernel.org>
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
In-Reply-To: <20ce451a-6dbe-4b49-a553-7cceca56f94f@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b0ecf0d cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=PByWAWtelPJXN9hsVrQA:9
 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NCBTYWx0ZWRfX1U+NDxSfaE9F
 DaMiFtnJUvvT9gKnl/gBhJbFnjsD+WrJcF4TLynA/xOqoN+aJtQDdHKJXpNnYXw46qykHJvb699
 f6tqJsRULSSvfgroB3cjmRLmnyJiLdYs8Uy+JoOviz2WQOnA7F/aYkL+EPYCDS+Kp4NeSDQqUw4
 EuIwt3wkLhpe9YdjJRtOTV74FJ0ibZ2Zu7XSul0mGpPfrxqqKcH0GA9OrD89zhlHAyHW8rsZVcA
 t7hmkLxgidHrzIdnbpvw/YaYXNDBhnAsvFMH+Ab9Va2gL5/S5TIXOmsXRRY6bneTA9aqMDh7ygS
 ucwV7/XnJiPVRHezYpqBBN/cxysA/IM99MlzIljLOkUwMLgsz3WKjNvJB1ZZsaRSFTdIC03bnfo
 F9Ej2gi9aR7N/0iINecwam1TSLzMcfW4opJx5XdWqLiy2Md1tVAQc9fWOOlXOYjJWMMQ6ydmN0i
 YdZZ4ogaBrTiXAI0Jtw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NCBTYWx0ZWRfX5M2FMSEW/0zX
 MCsxxFUsvNHqpbIBSkI55P7Vt9BjqNbMN5Ga0SxTIrLXNA39UGCp7wNTddyHcrLZP+ye7b62St7
 K1Ys8BUvxbp5Y0z6ZY8FrVYzI/shqHA=
X-Proofpoint-ORIG-GUID: cdQqh_rotwCkmOJosdYRwtE-LzYjaczN
X-Proofpoint-GUID: zJO-1iH5J2dE5BaM2J0Gry_iOOkI4vYB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010054

On Mon, Nov 30, 2026 at 07:55:06PM +0100, Christophe Leroy (CS GROUP) wrote:
> 
> 
> Le 25/11/2026 à 18:40, Nysal Jan K.A. a écrit :
> > +	union __u128_halves tmp, r, o = { .full = (old) },	\
> > +				    n = { .full = (new) };	\
> > +								\
> > +	__asm__ __volatile__ (					\
> > +	entry_mb						\
> > +"1:     lqarx   14,0,%[ptr]\n"					\
> > +"       xor     %[tl],15,%[ol]\n"				\
> > +"       xor     %[th],14,%[oh]\n"				\
> > +"       or.     %[th],%[th],%[tl]\n"				\
> > +"       bne-    2f\n"						\
> > +"       mr      17,%[nl]\n"					\
> > +"       mr      16,%[nh]\n"					\
> > +"       stqcx.  16,0,%[ptr]\n"					\
> > +"       bne-    1b\n"						\
> > +	exit_mb							\
> > +"2:     mr      %[rh],14\n"					\
> > +"       mr      %[rl],15\n"					\
> > +	: [rl] "=&r" (r.low), [rh] "=&r" (r.high),		\
> > +	  [tl] "=&r" (tmp.low), [th] "=&r" (tmp.high),		\
> > +	  "+m" (*p)						\
> > +	: [ptr] "r" (p),					\
> > +	  [ol] "r" (o.low), [oh] "r" (o.high),			\
> > +	  [nl] "r" (n.low), [nh] "r" (n.high)			\
> > +	: "r14", "r15", "r16", "r17", "cc", "memory");		\
> 
> Would probably be better to declare some local variable as asm("r14") and
> asm("r15") instead of using clobber, something like:
> 
>   register u64 pair_hi asm("r14");
>   register u64 pair_lo asm("r15");
> 

Makes sense, can add them in the output operands instead of clobber.

> Also, why using non-volatile registers, forcing GCC to save them and restore
> them ? Why not use r10/r11 instead which are volatile ?
> 

I'll make the switch.

> And do we really need r16/r17 at all ? Can't we reuse the same pair as lqarx
> ?
> 

Did you mean reuse tl/th or r14/r15 for stqcx.? tl/th might not be consecutive
even/odd pairs and r14/r15 contains the value from lqarx that we have to return.

--Nysal
> > +								\
> > +	return r.full;						\
> > +}
> > +#endif
> >   __CMPXCHG128(, PPC_ATOMIC_ENTRY_BARRIER, PPC_ATOMIC_EXIT_BARRIER)
> >   __CMPXCHG128(_local, ,)
> 
