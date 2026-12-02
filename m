Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241284;
	b=D/a631SNbNLfMoPyQSubzDlPPY2MYFb7tnGbqx/ZKBkJfAPkbpEqVLfMq+1L0srxltFw
	 /12r+5UxuUf11QKdNcMMe6tkDpem8g42QlJ/xU908zadJUkeaXiJ8sDWtEq/iHf7bZZTE
	 JxOnzQkPb3+7CQHr3PeANno5TyK/YV2q8q63+JdHDV6MWQ+UnmR9E1S3VUbZ7nyu3Vinq
	 gYuuR5Ap5doKEgsep9oTH/JRbJTpD2E+WagVTLeYHS3EBvDYK0ywzCv7634JM0gqLHH13
	 Al920UArw7vMIYQBvuZECJFe1btk+HbhNl4/vXiKf1ybMbusq2jrKJJkTSIZ4xD0koQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241284;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=u9dDl6dDfHkl3iDhRC+5eIlJ/PY99wEEVgtETV8XrdE=;
	b=vXfTl3DVzIZEBjdVDUwqyyzKQ+7F2H+42+tkJCgambbbECe40p6taSrdYRmwDMhfDwM4
	 P8zfsuuIRvfnjp+JLRxeErd7Ss/uNS6xS4BEBjyibbLy5pmW/7Al2sShOgUO0Ia1gUURd
	 7iYuMrzLjm1bq6H3NgfsDFl3FoSBz3nZsA/IF+ervdRzKhWgzTZnnWMAbDyndbrapCGkZ
	 VSt2bmXSfzTeYQw1q6aNTsyLmzOQlRrDHNnkSTHa8r4PAolS9P11t7aiA4T9u30mAfban
	 f7OeiGryWxlpcEliCP+ZbQmq+hKLsNYN1jC2N/HwFGXYIf/N/T0MrhE7JYzEI3PtvVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KgTLQcBU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WMxAdxJm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8528E606A32C
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 19:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8528E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KgTLQcBU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WMxAdxJm
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Iu6fU2317498
	for <llvm@lists.linux.dev>; Wed, 2 Dec 2026 19:54:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u9dDl6dDfHkl3iDhRC+5eIlJ/PY99wEEVgtETV8XrdE=; b=KgTLQcBU1MojGgQL
	Hc1BZjV4Y7AqskLbcSDsV8NW+UtN1HxSp2rvMaGIgvavK1FRUjI8FDiw5+mP/oNI
	kIKZYhUAavd0rwWrfOusSbg9vEV6YawUF5GtTaGj8d5MuMUd5Wq/f1XGTLWvjmwa
	VoqupZoOzXMMlK8oIOdOlQ49uDJAh1XII055A3eaRwjmDGO5S8n1tXVV5eXGUzJj
	Z5XJNB9mTdqAXvn/smJWRas/kGvq9iaoukf8MkUOGJqyxQXqJqDfVeaHAGQLGlV4
	MBqdXrDcJi/W7Kk2Qjm3UJ0PbP+koJ2/+MAyvKX7LuXgC+GfuS0dqwwdLEL9NYOv
	E/JAsg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr7148c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <llvm@lists.linux.dev>; Wed, 02 Dec 2026 19:54:42 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-139b62317d0so20825796c88.0
        for <llvm@lists.linux.dev>; Wed, 02 Dec 2026 11:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796241281; x=1796846081; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=u9dDl6dDfHkl3iDhRC+5eIlJ/PY99wEEVgtETV8XrdE=;
        b=WMxAdxJmj+oeGh3HrO8+om4+TjDtHreZPqvJd2DuiQpPjaNTqm+eKuIS80ozliJbcg
         OvWYEgMqFltw7/xHbzEfFA/aT+16ocDZvnFoCF0DDFfaGGbXIX5/1T7+X0UdUe7s4So0
         /FF9ThRFjNG9DAR8sSNlrzQYcFXLmijGtBunXS2pNgkBuOFd8uz99pt209t+QlOxN7RB
         nj1Ww3iQirUevVfXcO/tQmTq1RFxKGr18qz0jU6AgJo3Vu2k6y9/Uzb4QTmDxqYN/3Fx
         kxJaSmdBccbc7bMzc0r67Q7on7XrwBGIX6J+WgBZKidS+dP6Tn7vqPPjI4e5quioCd1g
         K/7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796241281; x=1796846081;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u9dDl6dDfHkl3iDhRC+5eIlJ/PY99wEEVgtETV8XrdE=;
        b=Q1slV41CCAeudU+63ivQKbi1mUzPk2S3sBktjKiv040bvlxmr8mbWBZ37/td92Vx46
         QnnIlCaaW88deWoPdCybGC8fA9WvS2x1zOW334dXR25njSC5osfYjYOwDOq+CYn9p6aW
         J6+duS85YZOSrx6yBuLsxaCU+TEyc7y5h5PjW7sOWS8PAUqTgUwu+MdZqdu4cj45tnLO
         +QPa+Rfzz2EffpwCJ2tcgj2uLBdHaK/AL7DV6z6QBW2moQZobtEZx8D8zQB9gwSkX4LB
         r/Li45kOJjczunBkBC8Waf9GgHSMp/tXBC7mhHZkE72faSHEI+FgcIWySDBdZQ+QQ540
         jeoQ==
X-Forwarded-Encrypted: i=1; AL+hErGD83vvBs41X6GGgQMiyGUcICE8sAORYtCfzuTJcXoru5VEEsk+Iq+ph7+wiHutd/nSIvlx@lists.linux.dev
X-Gm-Message-State: APuU4Z/yGvi3b6jfEZ+IHMigB9bxC4SII8nuVm7FY9gZrc6+6c4XRdQg
	LqN+MCuLfVV3YqBuSRiQUQ/D7c9gntPebmI//a0IXp3hqDkxL4ELM+YRnwnFbt8Vhf1IjdkgCvw
	Eu4SOAfPoR26JNSUcQqbwztwlLtREFymD82nttoL4tt4OU77jAAFzPcoR
X-Gm-Gg: AZFdTZfXeDHYWfw+ok2VKlMVUCSdg9xyUMvdeLfT/WuEGVUuMjpQqSNP3bfjkw5RUfJ
	xr2karnAWnlLQjvKOYBWcEsKErJjuPKoP/V1ncOdo17FH4+I88Pqlm+NHlJsgv6hwd7yxLSccPu
	HjYj0S3SETD7mV20J5XFvq2QO2lG7JhsG8kbUTU94/N7eYukiCwR6qbKpI7ZFUg5gdWJ2WSvOiY
	FuPFTRSwNkHM95q4qNmXfG+feTrVkYkLl3l8Xkmozzwo8W566UAzqpJaJQjv1SSM7wRrfPRMNDX
	O2ZDnA6BE7Kdid1BK0B4FI02xGhE3f1SsjhP5bX0p73pMU9UdRoDDZPp1rqBVmfs59a0jY3XjB1
	TxUFQ1OnVo6NgQRDTqbuNe7uoGNzYyL26T+oie6tUT/Pshb1zVl17SFQS09fDV9bi71OKIMfr4O
	iR6xz5u+ySEsL7KP2GbnNv1pD9+CI=
X-Received: by 2002:a05:701a:ccc8:20b0:196:e254:db24 with SMTP id a92af1059eb24-1b5568d32bdmr41046125c88.21.1796241280961;
        Wed, 02 Dec 2026 11:54:40 -0800 (PST)
X-Received: by 2002:a05:701a:ccc8:20b0:196:e254:db24 with SMTP id a92af1059eb24-1b5568d32bdmr41046067c88.21.1796241280113;
        Wed, 02 Dec 2026 11:54:40 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm150370677c88.14.2026.12.02.11.54.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:54:39 -0800 (PST)
Date: Wed, 2 Dec 2026 11:54:35 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>,
        Ard
 Biesheuvel <ardb@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Jonathan Corbet <corbet@lwn.net>,
        Ilias Apalodimas
 <ilias.apalodimas@linaro.org>,
        Justin Stitt <justinstitt@google.com>,
        linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
        linux-efi@vger.kernel.org, linux-riscv@lists.infradead.org,
        llvm@lists.linux.dev, Mark Rutland <mark.rutland@arm.com>,
        Bill Wendling
 <morbo@google.com>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers
 <ndesaulniers@google.com>,
        Palmer Dabbelt <palmer@dabbelt.com>, Paul
 Walmsley <pjw@kernel.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan
 <skhan@linuxfoundation.org>, Will Deacon <will@kernel.org>,
        linux-integrity@vger.kernel.org, patches@lists.linux.dev,
        Piotr
 =?ISO-8859-1?Q?Kr=F3l?= <piotr.krol@3mdeb.com>,
        Ross Philipson
 <ross.philipson@gmail.com>
Subject: Re: [PATCH v3 09/11] arm64: drtm: Call UNPROTECT_MEMORY
Message-ID: <20261202115435.0000430c@oss.qualcomm.com>
In-Reply-To: <9-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
	<9-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3OSBTYWx0ZWRfX6u0rcZPsC21s
 ydwwrxHjwSmMxGXLNAyyEuJg96fHyVvEIc93/VgkUromgJz+MIHfs7cRlN8LGbRfKtwTvGMIztj
 TLYC2kRoV8wYzUbHONRvvcu+LTgkX5M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3OSBTYWx0ZWRfX5A0zKAElO/vC
 yLJJ+arcT6oPrlblCxeTOlnajdjiP0ZmEZaOIzK/KtEUSCGZYg2pSmhtiKXoGK6RWkH5SUe0y97
 4FJJYazia7v1ipzBKJcotUZ943N87XWXwR9WzJJ3uDbYdgLEuURfL9WN1f8d3QT72A3O6vUVsij
 B7D48nEDOSyhxlWBF+U+izprhXix7SYLLu/LauOmDN/qa44jIsp2yyjlhNqf5GjPQDGZgNbyUCu
 +VyuaKo6DI/zHRQJkXLI8ZWj32oRBzdXjVWmC/AeV2Ef+AtvIkC97f7tDHWApk6z5Bsgpt19HP6
 7HEgYH/2cHcueLig20yNvwirqBjh1fWp7tXcQvW4A1MEb6VyCM49UzsRTDonpxmAEnmGmVgHL4z
 X7EqjWBwBwa2ibQOeflsTwgA2SQbO+LI+erQqs5HZcPBDlf+4vqRRs5N0qoGB0o5n6m3IbOpoqc
 vq4WItMc2Nfspom+iqw==
X-Proofpoint-ORIG-GUID: NY5K8b1uNCm8HOX_ZmmozrooSmwKxTI6
X-Proofpoint-GUID: NY5K8b1uNCm8HOX_ZmmozrooSmwKxTI6
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b107782 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=Ikd4Dj_1AAAA:8 a=EUspDBNiAAAA:8 a=mMb7A8rjthaqvPkL_QoA:9 a=CjuIK1q_8ugA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020079

On Fri, 20 Nov 2026 13:52:02 -0400
Jason Gunthorpe <jgg@nvidia.com> wrote:

> The stub always requests ARM_DRTM_LAUNCH_DMA_COMPLETE. On a system
> with an SMMU the COMPLETE option is sanely implemented using the SMMU
> global abort register. DMA_COMPLETE should be mostly a no-op. It
> seems to be designed for the region protection mode that Linux does
> not use.
> 
> However, the FW can still do something interesting under it and we
> should call it. Choose late_initcall as we know the SMMU drivers are
> loaded by then. If some platform does actually block DMA beyond the
> SMMU, then this would result in a noisy failure of built-in driver
> DMA, not a silent security gap.
> 
> The platforms I'm aware of are OK with this placement, and it is a
> reasonable place to start.
> 
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>

I didn't comment on 4-8. Whilst they look fine to me, they sit out of
my normal playground so I don't feel tagging would be appropriate.

Given the essay below on when this works and when it doesn't this seems
as good as it can be for now.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> ---
>  drivers/firmware/drtm/arm64.c | 39 +++++++++++++++++++++++++++++++++++
>  1 file changed, 39 insertions(+)
> 
> diff --git a/drivers/firmware/drtm/arm64.c b/drivers/firmware/drtm/arm64.c
> index bf736ceb7f0368..07783d55275fd0 100644
> --- a/drivers/firmware/drtm/arm64.c
> +++ b/drivers/firmware/drtm/arm64.c
> @@ -3,8 +3,47 @@
>   *
>   * Support functions for ARM DEN 0113 "DRTM Architecture for Arm"
>   */
> +#include <linux/bug.h>
>  #include <linux/efi.h>
> +#include <linux/init.h>
> +#include <linux/printk.h>
>  
>  #include <asm/drtm.h>
>  
>  struct arm64_drtm_handoff drtm_handoff __efi_data_handoff;
> +
> +static int __init arm64_drtm_unprotect_memory(void)
> +{
> +	s64 status;
> +
> +	if (!drtm_handoff.drtm_enabled)
> +		return 0;
> +
> +	/*
> +	 * Currently Linux can only fully support a DRTM implementation that
> +	 * relies only on the SMMU. This should be called directly after
> +	 * attaching a driver to every SMMU but before binding any drivers that
> +	 * want to use devices attached to the SMMU. Our boot flow does not have
> +	 * a way to do that, so for now call it here.
> +	 *
> +	 * For SMMU based implementations their UNPROTECT_MEMORY is probably a
> +	 * NOP since touching the SMMU here is forbidden by spec, but they may
> +	 * still do something interesting so be sure to still call it.
> +	 *
> +	 * The stub excludes the most likely case of non-SMMU by only using
> +	 * ARM_DRTM_DMA_PROTECTION_COMPLETE, which is defined as:
> +	 *    Complete DMA protection is hardware-based enforcement at the SMMU
> +	 *    that blocks all DMA from Non- secure devices."
> +	 *
> +	 * For now if people have such systems they cannot include built-in
> +	 * drivers for any DMA devices, those have to be modules to be ordered
> +	 * after this.
> +	 */
> +	status = arm_drtm_unprotect_memory();
> +	WARN(status != ARM_DRTM_SUCCESS,
> +	     "DRTM: failed to unprotect memory (x0=%lld)", status);
> +	if (status == ARM_DRTM_SUCCESS)
> +		pr_info("DRTM: launch completed\n");
> +	return 0;
> +}
> +late_initcall_sync(arm64_drtm_unprotect_memory);

