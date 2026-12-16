Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439012;
	b=UkddCJYMUnZrVonFXcjZZw4Pj4vwcJQv+UfGx/Sg9B7yHg5H47ygAdKVv1+2Ya9856op
	 J2w7eZb01Bmmo3ASSijiRKln4mIjhBAEKZAqYAnbcme04S7FxhItw669PYHzDMwCnB/VG
	 yxQUI39/UAdrOCy5n7PT81N2LbXTaN9kLP6NfbboKUzzH0ngpvFrM+pgPu+TpTp0ob0gx
	 lmIRd7zB0QrZMIDsogv4NGtj+3Tw2cESGNVFzaao4byUcPvKNJRM8YuiNsnU+/O7SLq2W
	 LaVrm19av3fPpiFPQATSQLTsnfaqKe48MPj4JMyJcksKjYFZqNCvF5OjONCOCL7z81A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439012;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=21ZPKvh/3JUErghN0SaEmduldx0dZU0FV2RwHskGsI0=;
	b=x+lA4HEIuGVNPUd5DcmWWh0NzrFf92Y4WYm2jsxar4lyJKJCNhuwRHQIeSlPZco6BhI0
	 GYuska/jNlUD15O13W8XEEZbZx+oB9BziQWbYf85YUHE0f6IC4mQcmRN+kCDxQfdTpQ/x
	 7h2am3Azg5WJ7ntRTMzuv6ZIu2aR6MUk+oU9ntHqZUd9Q4zK3KE5nPtEPvMyPhfjC/vDO
	 Z9LaJxmXshsANMUqTFgHAnt6/OIAgImGFvE1XdvUa2flw4Rz8NU4JErf9ZeObXvu+QtIa
	 JE6URdja5eAPkJO4PyfFTmu9rfD00NFca5wpU87w4CH5MTSOwFqEFpf2N4oDV3rhHUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=spFTBqNu;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3787606A320
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 16:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3787606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=spFTBqNu
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGG0K624107607;
	Wed, 16 Dec 2026 16:36:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=21ZPKvh/3JUErghN0SaEmduldx0dZU
	0FV2RwHskGsI0=; b=spFTBqNuD0FHGs1/Vdcu2mjaKQbbUofm3bk6Ui5QZzQth8
	QRJGgFfCHoXq1dlO9qtNWicT41/RH3MVJ7vnAnMmTYL8LTtQDYA5GNCkg3+H2DpL
	SZ28Mlfr4yvBCYcx67kJVZ+k0yd4/STNLMXTEDKADTRulsMAS4c4G4An832ZxY3W
	iGEoqscsw1Bscq6rG6W+udgtddl8YsbPVTSGHRcZPVtANF31hU1TNQ6Xw2Z8newj
	M3YfNoKuqHdaBwFCYMhdCnnp0Emxm1gnkbZyvip1u6nhdWFu3/aNqISu1d5qpQgF
	zyvY0wcqNdS17GtBxhypQY0LlJNUgmWDU3LdFDxA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwequc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:36:32 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFnOsQ1210191;
	Wed, 16 Dec 2026 16:36:31 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h72ux-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:36:31 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGGaT0I852652
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 16:36:29 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A77055805A;
	Wed, 16 Dec 2026 16:36:29 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 35FE358052;
	Wed, 16 Dec 2026 16:36:26 +0000 (GMT)
Received: from tuxmaker (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Wed, 16 Dec 2026 16:36:26 +0000 (GMT)
Date: Wed, 16 Dec 2026 17:36:21 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        Baoquan He <baoquan.he@linux.dev>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>, Yao Zi <me@ziyao.cc>,
        Han Gao <gaohan@iscas.ac.cn>, Han Gao <rabenda.cn@gmail.com>,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev, kexec@lists.infradead.org,
        linux-s390@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Mikhail Zaslonko <zaslonko@linux.ibm.com>
Subject: Re: (subset) [PATCH 0/5] riscv: kexec: fix kexec_file with
 CMA-backed segments
Message-ID: <20261216163621.768103A4e-agordeev@linux.ibm.com>
References: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
 <179630992111.2072530.6357324258898333104.b4-ty@b4>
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
In-Reply-To: <179630992111.2072530.6357324258898333104.b4-ty@b4>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b22be10 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=HJszuL_BHw2C4GnpqwkA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: taeaJW1b4IMF-_INn_AKvMbefLZMWDwQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfXwhl3fJ1cTODW
 6+GU3k+/A3QZll/9BI37oDLluLmX/N+Iq0hNhrVQ9icZTjpmSm5iMvi9D6JdOr4ZiBW4qqPaEGv
 UGBP+r6JhSHpHbhbxlXtt9VbaD6UaWM=
X-Proofpoint-GUID: YGDeORb8YITtXD9UiscGAbSm4SrYCyCV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfXwIxd+5oafxnV
 jUYoY1WlCx8LREaFf+lo8JgbtQrWuRb8aSXI8TPmZ8xxIcIiRryr44D2GsQrc3KPV78SSLPCC4j
 OolwRc9KyrOaj63lFei1ajta8bBOsDtrn2QeXk1tf63Vg5Zpp5pl8GxHiC+3bDQ6QxfP2nYeXeZ
 wlmR9mb7WWFbH+ikaPuSES4dOfzH8mgVeEuR0l9QW8EPelneNwY1z3gRZ+5ia2Nj44XTY7ppeBs
 kxNXlA6V5xMNTpbozffm8jr86tdbzqjoLUlQ0opLBtEOtpG+2SdIIgtA3yBFtUYxKjVP4F4R63H
 Z1IVV24s/OT8VPkxif8eeClhO+OUVd5Td0VUbWTi3l68Pg5G76GCXsgXr73vgaIibkdp/+RNMz5
 t1hNmPDz4lXt//4cwinLNgM6zKzMAvRbDFRkJmFpuoEP4fu5382vQFduSztgNiuLfm6jQnPwsg2
 UW/x/+AeoxwQPLbKc4g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1011
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160065

On Thu, Dec 03, 2026 at 04:59:53PM +0200, Mike Rapoport wrote:
> From: Mike Rapoport (Microsoft) <rppt@kernel.org>
> 
> On Fri, 23 Oct 2026 15:33:13 +0800, Han Gao wrote:
> > I ran into these while doing kexec_file reboots in a loop on a Zhihe
> > A210 board. Things mostly worked, but every few rounds the next kernel
> > would hang or purgatory would spin, depending on where the segments and
> > the DTB happened to land. Most of it goes back to segments now being
> > allocated from CMA, which exposed a few assumptions that no longer hold.
> > They are separate bugs, so each one gets its own patch.
> > 
> > [...]
> 
> I'm taking kexec fixes via the kexec tree, they are relevant for !riscv too.
> 
> Applied to kexec-7.5 branch of liveupdate/linux.git tree, thanks!

Hi Mike,

kexec-7.5 branch is the base for s390 crashkernel CMA support series in
linux-next: 7f25ee99d571 ("Documentation: kdump: Add s390 to crashkernel CMA")

So far it looks like the branch is going to make it to 7.4, but in
case you want to rebase or drop it, could you please let us know?

Thanks!

> [3/5] kexec_file: Honor the segment alignment for CMA allocations
>       commit: 36a58e95fd36c4cf6b052210df5c7c20cb045b8f
> [4/5] kexec_core: Clear the unused part of CMA segments
>       commit: f37797b0fc77d9813bf935495bd5d9c025f54b9f
> 
> tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
> branch: kexec-7.5
> 
> --
> Sincerely yours,
> Mike.
