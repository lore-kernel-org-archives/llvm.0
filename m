Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234801;
	b=sm5HUYch2Zs+RMUGDSDQgyjNbgxIav3RG01D9e2xlEXxbZgsG0kL8z61VlX8a59bSR5a
	 +TLkM9YtKDNoQe0AlyZQQYEGRnTa0YpWBeg+mCxYS+tO1Iy9uknZXMzxnwaek+PPWoJh3
	 5QESinqo4p4GdZlVJdW2p06yRn7EJazUyqQakIIH80qPpxiKo4YtUBygGSe8GlUEycWHe
	 VO+2TWFVNaVOYINSycN3YVSu/BsP/K0/NqpHkY2v/kdCSRkWNSLIAI2jd6WFlbP0WS1k+
	 pUpAMjwJ/K/QQUmsVvm0lwZrUDqNK/BVqcKf9qaeYw0YevP2blWLr/IZ4UYZ9NnhjJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234801;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NaNxcEZ93MT17gM948LSm1/8sdWJ3R8jRwovEwySjc8=;
	b=LWvEPjXILdua3L0PYZuGFHjjyjlTbTqjHGySlcA07Z2PzudxmuWn2H/8HU7XXxhPgsxN
	 9kgFDS8SmcuLJuZNyNSfS7AYFWfUHKHYFSrB7fPwZPH8McYwo2E0q93ZMgq9x9gctT9s8
	 JTVrCHC9d1yJcES3b4ZXo4MBCPSbAoOBXAqm5FLIfdOrEADuPU+xVSTq0d4mhf9DawOd1
	 CPePttnbTwfWdjAncLW2CfG94YLSFTuPP906vWCdcVQHrn5F7qbYqwW1+K5nqRg1sIinh
	 ikoyBey3RlzRHby1qSM5XfHFlQVfuCBpEw8RbGxALn6gauJQ7fi4tWfkZrwpbkjQ8PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GTQLbkOs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ugr3VbOp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C7B606A697
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 18:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8C7B606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GTQLbkOs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ugr3VbOp
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I5qVm1797988
	for <llvm@lists.linux.dev>; Wed, 2 Dec 2026 18:06:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NaNxcEZ93MT17gM948LSm1/8sdWJ3R8jRwovEwySjc8=; b=GTQLbkOsRO3dCsGD
	xuXuaOgyy3vk+EOsA3WmKkaY5teWXXXPGdCWwjWtDivLopEDhFk6RkoJHUia3mf8
	u2Tv/ub+s/qcsMG13CAzTsd/FSbnOzCM69e9fG07Pd0TxRIQVj3YwawH6frfe3CA
	7R45yyE9Qnwoh9O5fId1CmhlVILrD1Q4UCYy2GhVQDywDhUf/orHQm1nw8nsGx2h
	zHIC0DKUyVwgfEN/2tXDwNrLCtPi7pwqmUC8A2BfY2xRRdcHb0Mll/WDArT6cFgw
	JEPn+zMbLZwofHSlXMpgw84m4LAygGC3e9V2BMsWv11yCbk9kKulYI9nCmhvQBbE
	jQRXSw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj431py2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <llvm@lists.linux.dev>; Wed, 02 Dec 2026 18:06:39 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso19694245eec.0
        for <llvm@lists.linux.dev>; Wed, 02 Dec 2026 10:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796234799; x=1796839599; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NaNxcEZ93MT17gM948LSm1/8sdWJ3R8jRwovEwySjc8=;
        b=Ugr3VbOpgkjWx7QiMBvGz3B4NiuV8ldGnBhZf64K0ik/zvcrQ3OJFRFBnelkMYJxb7
         qKxmRF5ePzsSkA4vprtdTuXxsbl2oyFXyCLwM+jGobhaogAQh/jYoDtRdRi0BJFmPgDt
         Q5rAxgGee395qeai3CfS0eBWDoCjaCSGopmiLgAQZmKVPR58/Bakaj3qMzM7A0Tyvwcw
         hh3VIoBdoGA0boC5LwW3Gp6FqpvKoEGdh4uo5J+kkbK4PTekskBzV4HLDAAbTBma6gy7
         zBOq1m5Cl5YWzjcpqk2mQTXBdLgIdWMNNo7FBLV5xYEwUt9UWLaKfSca0L8zznO/Kuee
         okRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234799; x=1796839599;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NaNxcEZ93MT17gM948LSm1/8sdWJ3R8jRwovEwySjc8=;
        b=CfADRGmXi9hnxyxKrVF17eim659ppw53SYHdTjHahveOSHBEwUooOZWdwX4EidHdea
         w6Iradno3maiO3WFAaBMRWVLrK52djNlsLb1vh7MtrOTmL0F2aT948C3KpKqhTaAJHQP
         sQCq4FKZ5OEF0WuWqx89KjyvpRBNryWS80IKhrP19mxgXmfU1lpuYoSVm7PlRWNVr+Wc
         M9pWbE7k/3Fi/9OC+rVR5Yj8pCAO/LORZY+w0iqbMlDoQEJheBdL0H/7hWOEaxaYlZIx
         OTfd1FUFY6+Yy4v14weKojZHsVyl29f7Ng+ckatkwZ6XurPjk+RENoF7xY8VIW/Jbcjz
         z61A==
X-Forwarded-Encrypted: i=1; AL+hErHH/+UZGClC0aYTjbJUqXkd6p8NTclkWx+upxKgnxanJO3Ctl5yc98a8Bjzo148lSK28DvN@lists.linux.dev
X-Gm-Message-State: APuU4Z+K5eUzGOr+GcjprOiugGkOxxQ+HOQq7blLaxMhVe3Cb/efrjEg
	cHGY8p+Cmvxu0NN/Yia09MncMwu/sG49P+xSzlvyHy7Tk1ApL2/78J5zbnTyn1QjJGfbjrhkbYA
	dnhU54ovSnE2HwwXxrTvaBg5rNmQRZi+gZBFb1PtWBUOZU8upGVMFbXAJ
X-Gm-Gg: AZFdTZcNvYwJ6wLpn6MpV8+3o9VvjnOiwSUEoZvBQ/K5kBxutH65fTBP+pNfiZ849/0
	iX0AezdGxoza55cp1zs+dZEEVUAEhj6kPzKqcV1HJSYz1JsOCIzGqXziGsaRp1V8s+y9zLglRoj
	kYKHS+5c/Sgdas/SjSwctg8MGR8sgPjetJok469tZOjT3s782AOgcY0x+M+KDpMz8Z/AZJoW7tX
	wBRcdn5ug8+BIRcy6BEEANyjruNu6WoGwffG0HCENJhP9gAC5tWIgvxiqg5UwW42Gpu7OFqnWAy
	ckWBgT75xf+RQ2i/oG0aK0dFlD0mnUKFEMKKJqvjyesbrDH2THWVHWfNA/aG4lZRXDZiYBmvASd
	noQdS3Nrl2uIFIkVVZgE0TTO2u+RAJAa4gNFhEVDisD+aPLUV49AAZ3X+o08Lhx8doG7U3dzdff
	C4mZ1P6J96C3G2S2XnsyrGhigP+lE=
X-Received: by 2002:a05:701b:231a:b0:1b5:330f:6232 with SMTP id a92af1059eb24-1b55686d1a3mr35584481c88.12.1796234799056;
        Wed, 02 Dec 2026 10:06:39 -0800 (PST)
X-Received: by 2002:a05:701b:231a:b0:1b5:330f:6232 with SMTP id a92af1059eb24-1b55686d1a3mr35584428c88.12.1796234798292;
        Wed, 02 Dec 2026 10:06:38 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c1142sm91622516c88.2.2026.12.02.10.06.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:06:37 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>,
        Madhavan Ganesan <madhavan.ganesan@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, devicetree@vger.kernel.org,
        ath12k@lists.infradead.org, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev
In-Reply-To: <20261124-wifi8_qcn9575_bringup-v4-0-1f5b87ece6a3@oss.qualcomm.com>
References: <20261124-wifi8_qcn9575_bringup-v4-0-1f5b87ece6a3@oss.qualcomm.com>
Subject: Re: [PATCH ath-next v4 00/14] wifi: ath12k: add initial Wi-Fi 8
 support for QCN9575
Message-Id: <179623479688.2196355.5785059664816529517.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:06:36 -0800
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MiBTYWx0ZWRfXxbJEqSOugWUv
 qfuzM/Id4887Qp8GmlMqTF9g3Ve/KOz0Ojtcf5G9mumxu/D2VFruDOFpOcwkYj7fqFPBqA+0ogI
 0FKoQl8/zTVxudk5MZ5HAC1oPOsfz6a8+tCFt8Q753PrHwageIWa9hXyVv8pom6n4/EQU1sobWB
 9zRkt1wd8W/1+illZqNqsQJ8VAExaVkXTkKOABKWimVpjR3fnOxHzd+77mnWlo8DdRrhPvuP4qx
 wQsgnaOsv7n6N3fG9Q1Brv6GkvDxQKwYz8+BczEybiBXDsKKDzug+qpn7yBB/hre9SIXDskiwWA
 0/qJwHRiLfWV5+Escx/lQ7CBidNrBvd8+NSwdp92Ui66CMwSExuIcE28/czvlMqv6lVUHSMl+aa
 yws3mR67CS3y2UWGHQ5mARMap4eMpRtiedqgqAzbVt2j91nIza16zN3HDccST4YuHpmrx8S4Suk
 /GnlQSlVecDiRpN93GQ==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b105e2f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=24usEwk8WXD-agOTBgoA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MiBTYWx0ZWRfX+8x6geF34iWZ
 xG+fcd+4ARAXbfvpxKnK2Te6EdAUC1kt/Zwy9ga7lNBbskF6q/1dZZrIIFxxdn+jSGOCBH/79/+
 +1cG3e6YrBgjlFjONX77no2+AcD91bw=
X-Proofpoint-GUID: 84bNsuBjgh-beVwQz4LQkqYZbbBS3vZ0
X-Proofpoint-ORIG-GUID: 84bNsuBjgh-beVwQz4LQkqYZbbBS3vZ0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020072


On Tue, 24 Nov 2026 22:13:26 +0530, Madhavan Ganesan wrote:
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
> [...]

Applied, thanks!

[01/14] wifi: ath12k: refactor PCI window selection to per-device layout
        commit: c74b39fc5c190c322d95f2251ed841572df053a6
[02/14] wifi: ath12k: add extended QMI WLAN cfg for CE and service pipes
        commit: 1902adeed945062badcc1bd39a56aa4480c6013c
[03/14] wifi: ath12k: add QMI support for extended firmware binary download
        commit: 1732fa1b573c8b05aedc9ec56623ce704db75858
[04/14] wifi: ath12k: add Wi-Fi 8 directory and base module scaffolding
        commit: 7a2db53894bea29d5c8a2c8a32c2991f09b00580
[05/14] wifi: ath12k: add initial Wi-Fi 8 hw params and init helper for QCN9575
        commit: 20a83ebc841a82d1645994d1f1b677f7f05286c3
[06/14] wifi: ath12k: add Wi-Fi 8 HAL register table and hal init hook for QCN9575
        commit: e157d5bf8c7dd070a617e4f33e01350e449df223
[07/14] wifi: ath12k: add Wi-Fi 8 HAL ops and descriptor definitions for QCN9575
        commit: 860bb9669097f57372602d0b8f307c9a9053deae
[08/14] wifi: ath12k: add unified firmware image support for QCN9575
        commit: f50d15facd13abc16a52d1e865c43775300d5eef
[09/14] wifi: ath12k: add Wi-Fi 8 MHI config for QCN9575
        commit: 45f6f5cfb29e47ea12518f8fd891c0e8e77f2325
[10/14] wifi: ath12k: add Wi-Fi 8 CE config and service pipe map for QCN9575
        commit: 87c7880df6aa816ed4b9790b715e631a349cdd68
[11/14] wifi: ath12k: add Wi-Fi 8 WMI init for QCN9575
        commit: 4c4748620a79a45bfa5462db5d822f70314d8864
[12/14] wifi: ath12k: add Wi-Fi 8 hw ops for QCN9575
        commit: 16576c97120cf5dc47885bf9eaab8c7b0bbf3077
[13/14] wifi: ath12k: add and hook Wi-Fi 8 mac80211 ops skeleton for QCN9575
        commit: 7942026ff3d15137ee55363dccb3661fe87d2375
[14/14] wifi: ath12k: add Wi-Fi 8 PCI driver scaffolding for QCN9575
        commit: 68963d5cbe90d8d8a1d96b298ac86774267fa89c

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

