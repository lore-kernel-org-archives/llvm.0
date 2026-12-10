Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910257;
	b=JvQinrytAcdNIu7lYTliDQ9UE6WMOzUOltIdZ3bgFuFxRjPaaKzU9Ht+VJ2DEl3aewlT
	 C7nvKmYcd9v/kVOjTmBikwRNoWF2CgmkfLIPN3NqyJ9IVZVeO6xntAUgnshrUlxyT7BDV
	 2O7E9WTmR16NfGLmd4BYkLtigj+S4+kXzZvJM2uPTaz3L0I4z3N07kY3e7uUqgsK53zDp
	 Sev3YdcQULmBmFDJhrCcSLbm6u6uxLbxpnHG4D3UoRQ/Y+QTiUFDMSTmKDaqfOamoJoSE
	 vzb+xxn9sM+scmOQU9jxRweE7hhjg3LZueqRLW1PR2TFgq/e5Ox+iRrbY3F/HhJ/CSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=B7NFduOiaEfdaHmPWc5GotFpSmKKX5/daxKfbWyjKKU=;
	b=1J3LZTD2pXI1YcEsnGefiodFIkYjpaFUuz4N5Yl7qKtHJrv8PZWHo5EAZt4QWLo/ibOu
	 Hk9eqwXoB4N49sDM9Wfbbzouailpw1X1aHhOda/twPHNE4dWrmRvJPYpHY/6QgtQ9PdUc
	 AO9mG75LRr+a5yuCncS2vb9H5+HWA2jR7+ZbkbsDLccEAWuHWiz/qfPxR+OijGnK7OSzD
	 QsM5pFuKDa1VrtF+eBbsAAdccO7Fh2IGJQu5HbE7zIsHLrwNVsgqsqII9FhwrKQmuZDzp
	 MY54ve32d6otNmTS/1JZVMm04Gvcyll8yK/gcLnpj0n1HHMYlw4+PcMSU+8FsJ/x9Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=g7vj9FUx;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E6BB606A330
	for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 13:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E6BB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=g7vj9FUx
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADYW6N3495317;
	Thu, 10 Dec 2026 13:44:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=B7NFduOiaEfdaHmPW
	c5GotFpSmKKX5/daxKfbWyjKKU=; b=g7vj9FUxEY6PCx620dVT4h0n42GvZBeSG
	fLBsaHgnsAbYLUwztz2dt5NHcjNyyZD72wa81wCg2mgfesRr+UPTOUgtcryBBEfO
	G8gIrbEow0ADM2SW4H9EIWOmeC9PmYyPnSQMUq1ozVSLMwJXTsFlr/tjFxuEx+Uf
	dg3S9pzeyKcYIr6hZb1GUjGhQOsb/MQY51OxhPCKTRwFwB7W0fIfjFR7PXIoVXjv
	Gziytde41kQHmCIVXmPEFRfGugCG5ehsNRSbU9vDoIEiRKjmsZZ7rES4mu7suUxT
	4op8qCIFV2Q0daKzPWoKTUn2eeyYcMIilaf/DVwq2MzAlynnPhf9w==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78unek3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:44:01 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABvsRJ1803881;
	Thu, 10 Dec 2026 13:44:01 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6se24-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:44:01 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BADh5iZ31064602
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 13:43:06 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 10D1858063;
	Thu, 10 Dec 2026 13:43:59 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 710F858058;
	Thu, 10 Dec 2026 13:43:50 +0000 (GMT)
Received: from li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com.com (unknown [9.43.84.74])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 13:43:50 +0000 (GMT)
From: "Nysal Jan K.A." <nysal@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Jeevitha Palanisamy <jeevitha@linux.ibm.com>,
        David Laight <david.laight.linux@gmail.com>,
        Samir Mulani <samir@linux.ibm.com>, linux-mm@kvack.org,
        "Nysal Jan K.A." <nysal@linux.ibm.com>,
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
        Kevin Brodsky <kevin.brodsky@arm.com>, SJ Park <sj@kernel.org>,
        "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
        Usama Arif <usama.arif@linux.dev>, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev
Subject: [PATCH v2 3/3] powerpc: Enable lbarx/lharx for Power10
Date: Thu, 10 Dec 2026 19:11:49 +0530
Message-ID: <20261210134202.1595683-4-nysal@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134202.1595683-1-nysal@linux.ibm.com>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX9A2jXDh8UkiJ
 kwEeICb6XkBGX2c61HQDIwbiLUfa3U4Zz7aR3zoPE/K3+Tl7R05t9vweJcZ1qFujl99DWxgaunv
 zKBTuigWts/PfwR2uYkGroOmi4kEOgNs00AaKiEQ3huphJi35UdIQgObqthvP78DjYs9JtWm5jt
 j9gghm/PLQTJfPWASD4x9xLtRDDERZlV4xPzdM/j7ButqrV+ZBCh4UxIX3Dgw2tonexuqqfKCld
 +8p6F/dEA7kSXvvnSVutytrUh6xfSWS0QSKDCLlmrGio/h3U1fCW2Ra0+JJM6EDR1qlC7GhIiHw
 mWsI73/qyzN3BjvXw0v9N+9lY72GNhaFb9/0a3spS0VHj0iQKFlyggNn7lVyr/GgdMD2K/e1oCa
 jaaYmn++31CIW76Ko5UcyqvUGqXeEIrTzT1nfc+mPP8YOSEHx+iQNZUfXtNlmuZtRZKEIZsMQdG
 tCSXQxI53ojXeOWHcrg==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1aaca2 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=Evex6xRZPpu2fT-j4YAA:9
X-Proofpoint-GUID: wd9pczMeuf-nTI-LQFU0Yx1ahecIutwK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX9Yx2HBODEtr4
 tha6N0xrYILW9yq3c1TnxtGaaLlTFTntMOJGNeW7HeCk1Qx9ADGw9Kex6Ogr6XlByttA61SXgkx
 S0pya7n5WGNNha5qpNZeaK5eYhFc6mo=
X-Proofpoint-ORIG-GUID: rvwexTzwcqUHQND6s-7OlTnZF-C6IBSP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1011
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100053

Byte (lbarx/stbcx.) and half word (lharx/sthcx.) atomic instructions
were introduced in Power ISA 2.06 and are implemented on POWER7 and
later CPUs. Select PPC_HAS_LBARX_LHARX for Power10 as well.

Fixes: 4b2a9315f20d ("powerpc/64s: POWER10 CPU Kconfig build option")
Signed-off-by: Nysal Jan K.A. <nysal@linux.ibm.com>
---
 arch/powerpc/platforms/Kconfig.cputype | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
index f9b5e22dba36..a99264ccb2e0 100644
--- a/arch/powerpc/platforms/Kconfig.cputype
+++ b/arch/powerpc/platforms/Kconfig.cputype
@@ -179,6 +179,7 @@ config POWER10_CPU
 	select ARCH_HAS_FAST_MULTIPLIER
 	select PPC_HAVE_PREFIXED_SUPPORT
 	select PPC_HAVE_PCREL_SUPPORT
+	select PPC_HAS_LBARX_LHARX
 	select PPC_HAS_LQARX
 
 config E5500_CPU
-- 
2.52.0

