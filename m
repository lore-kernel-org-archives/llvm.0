Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176408;
	b=r9Mw43gH6HixY7Wiu8p/xO8uKrpprCu2hSZYUF6VZDM4netewmiux23Mtp9BjnGZJVd+
	 6Pi8nyPlb5fMrN5dlXOUVz9RENBQ6JX5eBo9Hc5p2L+Z7nxdS9chwM+w2Yg3DA0vNUX4f
	 TYhgcXoBphxEigr7o3jZbv3DT8bJtP7rzpYJ/nj68kDH+W4Q4XZKOM5zoaVjSP+l/Kctw
	 hq/gPMgHexKCuIsdf8t5tEoCazTDTrgfsaOJKxbXTPGP+1rJho1f/uN/joYqLAwFsRZjQ
	 T10SNTXUeqy6m2nya0mbZAaslSLP0Vl5JJJ5y84L6rMvvnpVb0TDQt99RQWQykcIF9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176408;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YVJxS2NjS/sJQDpuA/OVXi7NtlZNmFYG8Rf+7Ovup3k=;
	b=A/N1Ejv3ebBOyEMxFvLNb0+DoSjrsh+x/nzpN0nzcOaOzBoEV9bPydhSv/wwd7Df9tsM
	 H722MN+WUIMeg3DOotQVO25m9b+FTAeCiZYzqL69NhGzfzdmsHUveFMbBWuXzBOsjYEkJ
	 I85tO+IVeH5rsHZiOlll+w2uAcwtIRggiQC014sLf1JVdVxh9WlAW1bc5Je5vsSgLdl6H
	 /mytNCITLkeKF3rU8y063kh7trhB61LRBGl8t/EEjiLLnXQBdhH80tzPXaJ9pZv8iL4uW
	 ts7E1p3H0QisP/9Yze+1FTf5ve4BEzpFc3Htk6DhogS4l4O7NEr3YvlpQZeokt/vIAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hT8dED6J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xc5TC+GJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3BC4606A32A
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 01:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3BC4606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hT8dED6J;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xc5TC+GJ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NV7u32856205
	for <llvm@lists.linux.dev>; Wed, 2 Dec 2026 01:53:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YVJxS2NjS/sJQDpuA/OVXi7NtlZNmFYG8Rf+7Ovup3k=; b=hT8dED6JjSWp9gdP
	N+VlX+5DrXYYqWSAZMDFaDNC7ms0tYW4Gxf5DuFUmnje14NCarLKUbAjgblRT0lt
	lz9koYRNy5v0SmTLpekt6CqjRwHkUVVFWGba/LXu49C1zGVDerR1xSI6u6HyKOyS
	WIixq36EEmTHfU71am8Ur0kQkECayIuj+H/p95xocHShVCL0fD3OVWpKgnQmqtuA
	iovzil0epndMcxebhcKhIiGP3xazgUG9tv/EQq9IVlspeRvX/tTASdCiV065lKt0
	Dn44S2tTc1vz9qI/dpapY3+i0HQlY7ReMYd0tRuq1rguxl3xCCgCqouDGFrcN0xO
	i2Rx7g==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9h4v8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <llvm@lists.linux.dev>; Wed, 02 Dec 2026 01:53:26 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b69b8c6dd5so12321460b3a.3
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 17:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796176406; x=1796781206; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YVJxS2NjS/sJQDpuA/OVXi7NtlZNmFYG8Rf+7Ovup3k=;
        b=Xc5TC+GJg3APZ3MWBMk1fF3fN3qseISM5kGk9nmrT1OZKcA0ngeupn40tt5dyTuhZ8
         nnYnMDxYGKnzje9j+LeSSM42YVzF/JLJvwoYWMJbX69LspPcrXYC+9sD3W8zUxY2Q1AR
         dgBJ3vSDP7iDk00tzKcYtz3pDEAqMp6mKbixDkByYveJWd7SQqliBl587d74mSqVMvaw
         qibLaePHMsKdsJ4cmgiBobu/GO4TavMB+97u6j3Vv3IVwMRGYwKue0N++MpU0NREswAE
         yVsVgTNYNQEDxj37NE6K+smTpKamtoHLNZccK8MmZFcvl92/D554En0khk/gQk+0u5iS
         92WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176406; x=1796781206;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YVJxS2NjS/sJQDpuA/OVXi7NtlZNmFYG8Rf+7Ovup3k=;
        b=AIlU4k5DEj/BBaKOdmimu1xTLgj85fUyz2WMOx7dTfE5OZbbTCTBjXGTT3YD79DYQO
         DmSY+wcbG8VfRfNTdQndPdUxq2GdiFfjlsKVChuals0hlNIHCCh6Esh2zMN6xXSLBXCQ
         a2hBgoRGQHc+o+sTp51RGVOwJuUoPEVg57fhI0qoN9OZmW2i7uo4s8ggvipYOvoIhyiQ
         M/fTrpCRF09/sgK5Le1PaOYAdakoCIsUyLAUnwx1x72C9RhsNMes5EA8rtZLjbF9KHl2
         Tq0vW7e6ucQBT6gNtsEvm9CW9IBqIVFv5bQ+A8fRuhmlsAYRKTOGg8+PQVMVXftAHaoE
         bgmw==
X-Forwarded-Encrypted: i=1; AL+hErFnNNmIaPjEzHXNdJkGu0nwhE49CklT9brQsw32E0EneCWlsf3wagBF6kfgkMJBu9S/zGgU@lists.linux.dev
X-Gm-Message-State: APuU4Z+vZMIEmj+AcPe/Di/jTFvCih9QlS3G0VxZTKJxzc5xD/yT6EJw
	k8NG1JbMyRZ0obfAvB/ZbAKUn8NMPY8Saq0QHZZX3FYCFYjBQQbVu/UyAJXaFmxG0M9VTguEmVs
	TPLTFEoerogSJ6w9ZIZVpkkf+Q5cMwW5Nyta1p3P3VLUz1KW957UTIsvF
X-Gm-Gg: AZFdTZdW/yK3moNpZ8DexScgN09So7oRSdhYSFAxIiNvzCUk7Xu99FFI5RR7IyUn6Oi
	y8vE8rIbQ4yYRfMvUwNxzcccQa1BqEIJ0mdVEPNNRdqJYdkgzGjaxvKnt7/dm+bKSnIY/37wLFf
	6k0y8GvqlkeZhdyWGz0JUTODyBfvTH0knHK8cQajAwn4IXdhc67AJzyTQss8CozYy6Sy9nDM7Pq
	2iGN50UGl3IRU96PL+U82itlD+iOBkM0q3OdPl3as9cqVX8CNIbYe+0XMgIfkc26jXWjeEOW1aI
	vbovfr0uZ3hCwh6rRIhVX802Uj4kNt4hFPn27uJYq4rG5kRHVYFL6I6h54YfW0gqLF+XvedgBgP
	fs47xY70MuCuCfUqbzwc1Sieui7lSCte14ukQ+MIf4PgYGDAk0iVakWC7fpGZ9IHu4oiLMVxErB
	xB4toN8jcreY5qmbLK+kt78jE5PaFVSDeODhz6MpSMtAM=
X-Received: by 2002:a05:6a21:493:b0:3db:4e0a:df51 with SMTP id adf61e73a8af0-4014b65da7dmr43466984637.22.1796176405650;
        Tue, 01 Dec 2026 17:53:25 -0800 (PST)
X-Received: by 2002:a05:6a21:493:b0:3db:4e0a:df51 with SMTP id adf61e73a8af0-4014b65da7dmr43466953637.22.1796176405006;
        Tue, 01 Dec 2026 17:53:25 -0800 (PST)
Received: from [10.133.33.61] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c8707792e8sm21236618b3a.7.2026.12.01.17.53.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 17:53:24 -0800 (PST)
Message-ID: <833718a6-b964-45a2-9e69-acf98bd24de6@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 09:53:19 +0800
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next v4 00/14] wifi: ath12k: add initial Wi-Fi 8
 support for QCN9575
To: Madhavan Ganesan <madhavan.ganesan@oss.qualcomm.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Jeff Johnson <jjohnson@kernel.org>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling
 <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>
Cc: linux-wireless@vger.kernel.org, devicetree@vger.kernel.org,
        ath12k@lists.infradead.org, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev
References: <20261124-wifi8_qcn9575_bringup-v4-0-1f5b87ece6a3@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261124-wifi8_qcn9575_bringup-v4-0-1f5b87ece6a3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: -BxaRAYhHvRDUEticX-z9hieLG4ER_CX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAwNyBTYWx0ZWRfX1STJ1Atigkaw
 dMe463pvvFJU0necEUHnjI2DaNKNyxU1For20XXYMjvCbOnij742XJPf7QjYDzteT2UKGYG7fnF
 0daxzBizxAZOxDMvPMyFJFt5Iopn1Q8=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0f7a16 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=stkexhm8AAAA:8 a=VwQbUJbxAAAA:8
 a=1XWaLZrsAAAA:8 a=JfrnYn6hAAAA:8 a=BwtDmdOm_RcmM6cCN5sA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=FO4_E8m0qiDe52t0p3_H:22 a=pIW3pCRaVxJDc-hWtpF8:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-ORIG-GUID: -BxaRAYhHvRDUEticX-z9hieLG4ER_CX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAwNyBTYWx0ZWRfXy/ckzD9NZSk5
 iqAEJ3SiANMrjZJu91WkRq8CbNUkNU8hjbWDuTsUN7p4gQ21CTNadXQNB4rxqByTU61mp8zFZrS
 JcpBAiUAj5p+Ie1LNCB7akkhwAA6tzIADRQablVz4VWP9VXOckgjNkV9L0VCni3owZpHmy4EgZm
 TMAA1IxtHqayFlJaOiobSyM9aKM3cKllCJujkswJMumnXCtNp/pPz9tcqSJDVfvK1qmPcnwpYGM
 7JujCXZ0A32wP0FB7UUgX5688GLPCNohG8zi2RIiYbglEzQPEawk3jLs+BynyfAHR3eONg6qNCA
 WI3V92knGBSR7FpJ5EAxAoYGmk/ZsiJRN6RvQQyUlUX+kkjCwzY7vT2MP41tOL0/BnAjULmf897
 BIl0bj7mmgmpM77rAOzNqRV/tHlMjTjPQ5ZA7XlA6AODsRvypuzmZVsOHJn0zrWbnAwqk2qcsjk
 69V3LgPZ5pD+8RSdIow==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1011 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020007



On 11/25/2026 12:43 AM, Madhavan Ganesan wrote:
> QCN9575 is a Wi-Fi 8 (802.11bn) PCIe target that represents a new
> hardware family distinct from the existing Wi-Fi 7 devices (QCN9274,
> IPQ5424). It supports 2.4 GHz, 5 GHz, and 6 GHz bands across upto two
> radios.
> 
> This series adds the initial bring-up scaffolding needed to register
> QCN9575 with the ath12k driver. No protocol-level 802.11bn features are
> enabled yet; the goal is to establish a functional base with the new
> ATH12K_DEVICE_FAMILY_WIFI8 family tag and a dedicated wifi8/ subdirectory
> that follow-up series can build on.
> 
> Patch 1 moves the PCI window register constants from pci.c into
> per-device structures, so Wi-Fi 7 and Wi-Fi 8 can each define
> independent window layouts instead of sharing one fixed set of
> constants.
> 
> Patches 2 and 3 extend the shared QMI layer: a larger WLAN config
> message to describe the CE and service pipe count QCN9575 requires,
> and support for downloading an extended firmware binary.
> 
> Patches 4 through 12 introduce the wifi8/ subdirectory with its own
> Makefile, followed by the hardware scaffolding: hw_params, HAL
> register table, HAL ops and descriptors, unified firmware image
> support, MHI channel/event config, CE and service pipe map, WMI
> resource config, and hw ops.
> 
> The final two patches integrate QCN9575 into the driver: a mac80211
> ops skeleton is added and hooked in, and the series closes with the
> Wi-Fi 8 PCI driver scaffolding. QCN9575's device ID is intentionally
> left out of the PCI id table in this series, so the module builds and
> links cleanly but no physical device can match and probe; the id
> table entry lands in the follow-up CP/DP series once the device is
> actually functional.
> 
> Each patch compiles and links cleanly on its own; where follow-up
> patches fill in callbacks, stubs are used to keep the tree
> bisect-safe.
> 
> This series has been boot-validated on internal firmware version
> WLAN.WBO.1.0-01410-QCAHKSWPL_SILICONZ-1 together with the remaining
> Wi-Fi 8 enablement patches (CP, DP setup, MAC datapath) that complete
> device bring-up; those patches will be posted as a follow-up series.
> 
> In addition, each ath12k driver patch contains Tested-on: tags for
> existing platforms where it was verified that there are no
> regressions.
> 
> ---
> Changes in v4:
> - Dropped patch "dt-bindings: net: wireless: add ath12k wifi device
>   QCN9575" per Krzysztof's review comment.
> - Link to v3: https://patch.msgid.link/20261118-wifi8_qcn9575_bringup-v3-0-9875d2a3953f@oss.qualcomm.com
> 
> Changes in v3:
> - Replaced u32_replace_bits() with a plain AND/OR in "refactor PCI window selection to per-device layout" to fix a build failure.
> - Link to v2: https://patch.msgid.link/20261118-wifi8_qcn9575_bringup-v2-0-d81a3046290e@oss.qualcomm.com
> 
> Changes in v2:
> - Addressed sashiko's review comments in patch "refactor PCI window selection to per-device layout"
> - Link to v1: https://patch.msgid.link/20261112-wifi8_qcn9575_bringup-v1-0-3f30fbc2bb69@oss.qualcomm.com
> 
> To: Johannes Berg <johannes@sipsolutions.net>
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Jeff Johnson <jjohnson@kernel.org>
> To: Nathan Chancellor <nathan@kernel.org>
> To: Nick Desaulniers <ndesaulniers@google.com>
> To: Bill Wendling <morbo@google.com>
> To: Justin Stitt <justinstitt@google.com>
> Cc: linux-wireless@vger.kernel.org
> Cc: devicetree@vger.kernel.org
> Cc: ath12k@lists.infradead.org
> Cc: linux-kernel@vger.kernel.org
> Cc: llvm@lists.linux.dev
>  
> ---
> Madhavan Ganesan (14):
>       wifi: ath12k: refactor PCI window selection to per-device layout
>       wifi: ath12k: add extended QMI WLAN cfg for CE and service pipes
>       wifi: ath12k: add QMI support for extended firmware binary download
>       wifi: ath12k: add Wi-Fi 8 directory and base module scaffolding
>       wifi: ath12k: add initial Wi-Fi 8 hw params and init helper for QCN9575
>       wifi: ath12k: add Wi-Fi 8 HAL register table and hal init hook for QCN9575
>       wifi: ath12k: add Wi-Fi 8 HAL ops and descriptor definitions for QCN9575
>       wifi: ath12k: add unified firmware image support for QCN9575
>       wifi: ath12k: add Wi-Fi 8 MHI config for QCN9575
>       wifi: ath12k: add Wi-Fi 8 CE config and service pipe map for QCN9575
>       wifi: ath12k: add Wi-Fi 8 WMI init for QCN9575
>       wifi: ath12k: add Wi-Fi 8 hw ops for QCN9575
>       wifi: ath12k: add and hook Wi-Fi 8 mac80211 ops skeleton for QCN9575
>       wifi: ath12k: add Wi-Fi 8 PCI driver scaffolding for QCN9575
>  
>  drivers/net/wireless/ath/ath12k/Makefile           |   1 +
>  drivers/net/wireless/ath/ath12k/ahb.h              |   6 +
>  drivers/net/wireless/ath/ath12k/core.h             |   4 +
>  drivers/net/wireless/ath/ath12k/fw.c               |   8 +
>  drivers/net/wireless/ath/ath12k/fw.h               |   1 +
>  drivers/net/wireless/ath/ath12k/hal.h              |  10 +
>  drivers/net/wireless/ath/ath12k/htc.c              |  18 +-
>  drivers/net/wireless/ath/ath12k/htc.h              |   8 +
>  drivers/net/wireless/ath/ath12k/hw.h               |   5 +
>  drivers/net/wireless/ath/ath12k/mhi.c              |   4 +-
>  drivers/net/wireless/ath/ath12k/pci.c              |  46 +-
>  drivers/net/wireless/ath/ath12k/pci.h              |  11 +-
>  drivers/net/wireless/ath/ath12k/pcic.c             |  27 +-
>  drivers/net/wireless/ath/ath12k/qmi.c              | 484 ++++++++++++++++++++-
>  drivers/net/wireless/ath/ath12k/qmi.h              |  73 +++-
>  drivers/net/wireless/ath/ath12k/wifi7/ahb.c        |   6 +
>  drivers/net/wireless/ath/ath12k/wifi7/hal.h        |   9 -
>  drivers/net/wireless/ath/ath12k/wifi7/hw.c         |  14 +
>  drivers/net/wireless/ath/ath12k/wifi7/pci.c        |   4 +
>  drivers/net/wireless/ath/ath12k/wifi7/pci.h        |   8 +
>  drivers/net/wireless/ath/ath12k/wifi8/Makefile     |  10 +
>  drivers/net/wireless/ath/ath12k/wifi8/ce.c         | 404 +++++++++++++++++
>  drivers/net/wireless/ath/ath12k/wifi8/ce.h         |  13 +
>  drivers/net/wireless/ath/ath12k/wifi8/core.c       |  31 ++
>  drivers/net/wireless/ath/ath12k/wifi8/hal.c        | 434 ++++++++++++++++++
>  drivers/net/wireless/ath/ath12k/wifi8/hal.h        | 171 ++++++++
>  drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h   |  88 ++++
>  .../net/wireless/ath/ath12k/wifi8/hal_qcn9575.c    | 124 ++++++
>  .../net/wireless/ath/ath12k/wifi8/hal_qcn9575.h    |  15 +
>  drivers/net/wireless/ath/ath12k/wifi8/hw.c         | 250 +++++++++++
>  drivers/net/wireless/ath/ath12k/wifi8/hw.h         |  14 +
>  drivers/net/wireless/ath/ath12k/wifi8/mhi.c        |  70 +++
>  drivers/net/wireless/ath/ath12k/wifi8/mhi.h        |  10 +
>  drivers/net/wireless/ath/ath12k/wifi8/pci.c        | 105 +++++
>  drivers/net/wireless/ath/ath12k/wifi8/pci.h        |  11 +
>  drivers/net/wireless/ath/ath12k/wifi8/wmi.c        |  57 +++
>  drivers/net/wireless/ath/ath12k/wifi8/wmi.h        |  13 +
>  37 files changed, 2510 insertions(+), 57 deletions(-)
> ---
> base-commit: 03b7c601b6e314115015a57061f5b377afe13190
> change-id: 20261112-wifi8_qcn9575_bringup-a76e76a1361e
> 
> 

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

