Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117940;
	b=OXdalVwJn4/ZDPAy4qAzoHaFIbS04H4Mp1dY+v1mSoEkfhtX9hlVciCqRz43M9g7GJ5t
	 KnTYBn4lwSbffK5Bd0z5Iq+8wZa1djcymOyAF2Oov3+K9iX+MEf9rZA6mWLgb9mu1YzRc
	 KD1QOxpVaZ3M4iVRpPCN2etA1xTaZ6ZR8MUBlhud+cVWxI8qiFOGhRer5N0O9eDashQu+
	 yhjCWW6RrlDT8yprj1uDKwFLu1BbkzFg2B5/o19fZtbFMhUvXOn0hvphpjIDIEzaWp5an
	 6vdxji+Wu/6HmTKLTgTms4iDruqhLYbj0tGt1P5Ny3fKCyvsQXEo2aWyehmxa+jZHrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117940;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=L9qiBmnVnlPW06DAUtaEs6AwWIsN0gCEFBBi4FvjRa8=;
	b=QgYurRBCA54CrbeyZ+mhthZpTxNq87X/QU03UcNJyR3rdv28g+0qkRQEd6aVLJv14RaK
	 kLUfwlv9p0IruX/47+lMcSH96nunYcSX4Wxfo9JK1P8rknKsboKP2jMl+99oKwYFPh1fG
	 RnrxfcJ5/Ef9XiUV/jLCJ8ewnyonpQOckmv22S9u2dP/Crn39fCiqTD0whd6YF7MH/pxE
	 q6kH5LQkRVTMCbX/sXmELPKeI681X+dju2aemkbmZKLIuFd/D79v/2XpsFPGJMQxXkn1p
	 e2g1y+LMWaFgQyaIdwn3jEUkvRQSfmZmpKMMbDpdRhm2aHf7Xj1/NJWjHyd/kAXq25w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IFCNNNtG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g0GhiD51;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F76606A325
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 09:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F76606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IFCNNNtG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g0GhiD51
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B157KC93936041
	for <llvm@lists.linux.dev>; Tue, 1 Dec 2026 09:38:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L9qiBmnVnlPW06DAUtaEs6AwWIsN0gCEFBBi4FvjRa8=; b=IFCNNNtG3jbm462Y
	94lLX9ttJ6T2Qh6hP1ZZAEomJKDq02DNUdks1a02YFZ1YfDINnyC91343zdro3I/
	ZHJAnskkT2WaSQS0fLEmcDC2d+CfhC0D4gEawNSgnu8IzEXQG6zSpmiwad9cT4vl
	9lVkxAOsIwRLAuw/PN3mL1Q9BZ4SG32bK8/6IvKAH2AW9L3x2JWy+DpMncBbD0C6
	4SQ2IW+U6g5nh5XjXEhFHtbynlNJVSbmIqkLafp+TdC+mK19A2fjzpzCC2brRQH1
	5DBs6mQF0awqoYcdAFLIxE2fdKb8TXQ/QPn/P4ghT1Gp9ubkfTd83qoJiyvZ5JMq
	Io1GjA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth13f0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 09:38:58 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5476f5bd009so37244251cf.3
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 01:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117938; x=1796722738; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L9qiBmnVnlPW06DAUtaEs6AwWIsN0gCEFBBi4FvjRa8=;
        b=g0GhiD51aOYJILCthq8VtSKU2fA3bNTTYT5Rb2Xak9bXsa1O/UFP0vMRTuGh+1EaCh
         imSqmCd5MnZWC0A73dD165/INxCUhXmJVwHBUgn3SCHOtF11ngkCZXTctVUFDxmY0guP
         hBjsBgHo+vzNbeI5GXemU5GeAs4hVQJR4pg0M/A3TsohvLEK5lrpRpwhsAjfDVr7c9CV
         Z4ShX0zIocI+miZo5loGftjCnyrqaVk8jNaj5ZWIPJKkRalxxDAS5I1jVaiHsmbCJeJH
         7HrUFcZ16M9QuF3AZNKo83vmFUMkIkLjaPK9P3AcFUBZ6zS6waFGaq/ceTTgsxD6ksku
         iPPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117938; x=1796722738;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L9qiBmnVnlPW06DAUtaEs6AwWIsN0gCEFBBi4FvjRa8=;
        b=wJu9hta/HXq9gKWgte/I/dLrmrkYM59FvFKvXKrcI4BHfxrcQktdV7JjulQkA49CpE
         L4NRZ+lStU8jss+adTSujIh+LdxNzjS+PKXlRlDJKSr/r/EjnpQDQF4932Sz2/d39ZwC
         bMKaqC7JakyJ27hblRqdt/xb8hU5pGGHDQHQ5SspwPc+jsjJ9i1cjqe64oq1PR8Q5zkf
         ATVsm0o4bobdqxOu1gfHfmknGKSUZdyT0yuhbuhr7ibw+1mZff3CrrYe2tsR2ruiUhGu
         Pla6jHj8mHFITc+2DahfGlqT99frECiWDCOfCDtBPfYdUovoFSXnfVz6d8jBpkBp69NI
         MXPw==
X-Forwarded-Encrypted: i=1; AL+hErEI3p42ZHljmf+lQD8da+KnfC6hiCeBiQA8JuutHOSlDLv25WnFrVYWHI2c8V/FxMALxvxV@lists.linux.dev
X-Gm-Message-State: APuU4Z+XMiycxutWK1+2GGLd0HLDrgGdHxj19y23dMbIMnWadrCYSF0B
	GyZZM8c1UHZsmLnoW4V1wqk/RiJW86dzv5FNi9/uYoXEoeWdOFJoAsxK3MVaR54YfOxqfzH3XYq
	01c+AqZu+Afs5Xp3KrgH+HqW606KLCBjW9QszX9EiJtTYBGjSS6j7CMv2
X-Gm-Gg: AZFdTZdopiztUi1X+6yTi2zJQMg2VXk2CkDxfNxoLamTOXPEARF9LeQOCV1HVeFl6GH
	dqUI95QpvE6UcvTUaLZQCyvFZwR4ppZUod5w7rfOqsVVorThnxa23n9zFag5mKorsiln4v4Uvo3
	3+sG77Iib/FTC1G++XmeUlAMaYyxUED1QXWR7cWCyjAnMIHvFvWa1ohdaFn28/l239V2KbluCEG
	VlP1uHgbutgWR5oobm5wvz/krRi5xWcupWfUU+91dbA8yrb7hhZvuvRndEykdpZDm2K5r3QKNCu
	Pn+M+OFmblKpOcbjLV/xIMOIUmx6tIiE8SgFoohaw/RJgRqGwHXGe6VZYDCkjhrwfPbYF1iud+M
	ighGhm0FitbsPuKCc0itAHZoqiczCe7Kd6eGwEYLuLHaqS+o+ZP2R6iZBWokjf7vKIU74Og==
X-Received: by 2002:a05:6214:4343:b0:921:7a0b:8c4c with SMTP id 6a1803df08f44-9217b19b4afmr530157246d6.1.1796117937869;
        Tue, 01 Dec 2026 01:38:57 -0800 (PST)
X-Received: by 2002:a05:6214:4343:b0:921:7a0b:8c4c with SMTP id 6a1803df08f44-9217b19b4afmr530156756d6.1.1796117937340;
        Tue, 01 Dec 2026 01:38:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae6663esm1248381966b.21.2026.12.01.01.38.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:38:56 -0800 (PST)
Message-ID: <f25c1024-8076-4254-ab52-52bc44fc5572@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:38:54 +0100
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
Subject: Re: [PATCH 06/10] phy: qcom: ipq4019-usb: Set .owner = THIS_MODULE
To: Ian Rogers <irogers@google.com>, Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org,
        llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
        Robert Marko <robert.marko@sartura.hr>,
        Luka Perkov
 <luka.perkov@sartura.hr>, John Crispin <john@phrozen.org>,
        linux-arm-msm@vger.kernel.org
References: <20261130225428.99361-1-irogers@google.com>
 <20261130225428.99361-7-irogers@google.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130225428.99361-7-irogers@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: uGTA1iuPKPKlrD4wgY5u_oXsvCp0qQDv
X-Proofpoint-GUID: uGTA1iuPKPKlrD4wgY5u_oXsvCp0qQDv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX9CNEUolWK88q
 xLMWUbUQLy4RORkegbGlYGSsePPQ1QC4FOs5OjZU46Haw3tv0BuzlhwuWWoymSVGVzGxcG5lk35
 ewcfckvjYjtfKYgS1NrKHklwmapoKdc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX4qPWmxtY+LUm
 2L0Jtr8ymrS9xQUspGuWySUjMBHXndAKKNym0iYHM2K+G37on37yAIG1Q39jFO+JSxWRvTk+u76
 iLDLRh7NqomiKoLaan/9aucROblM3ITaS02DI+mCK9E9hJEtVlQT/is8DenRTbiLi9qZuInHtTH
 3KngINWv7AFthr77DJbnmu37sGP07VGjAGTiJZeY8lZYghY7q3zKZFSxIO2AJjKgIoWNqc7pfxm
 mE9rUZCDEsSJRoGIlIsQkzfFwlJunnj5YPZ4qOBTnkAkg6/7+n2N922lc+1n4wexzhjYHDi2vjn
 y1Con1CO2S1AB+F2Q9MnmeqxUr3QDkUSWIrrOtCZFHV1QmH/l+LNrFq7Wr4gRQvea66xpWrYaMF
 xKN4E09ryOFs5z533s5G+MQsK2Pzd30rx/j9p1gBBNUxmqSUY/9xw5qIoJmtiiBx1i5AOSFKtUF
 YeynuxYLio5e/uD6+3w==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0e95b2 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=DnhyaORGNxVxiDeDvUIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010038

On 11/30/26 11:54 PM, Ian Rogers wrote:
> phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
> the PHY provider module while the PHY is in use, and of_phy_put() calls
> module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
> phy_create() cannot populate ops->owner at runtime, and
> try_module_get(NULL) returns true without incrementing the module
> reference count.
> 
> Set .owner = THIS_MODULE in ipq4019_usb_ss_phy_ops and
> ipq4019_usb_hs_phy_ops, found with Clang's
> require_explicit_initialization attribute.
> 
> Fixes: 3c9d8f6c03a2 ("phy: add driver for Qualcomm IPQ40xx USB PHY")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
