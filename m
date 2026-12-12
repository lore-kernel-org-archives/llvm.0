Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117472;
	b=bfx3DUFiHMPokiXobYSFYHiOeEqbNHANU2G6nqG1a0I4tDnEXsGyN4qPiF5JltL6tBsJ
	 /5u9N2fvO62738MqBiX3yJacjeHQDukREJXcP5HAWuydMyrjt5sV/7tRl8k5SI9nu5lVh
	 113XSR5ANJ9qbqhOJQvjzckAj2Wy4hKfq+JwLWiv/JVP7jSmm1fXDIBMDMCxPNZerZzZy
	 iuyHuTLL2Nev5xvoBc1dcTJm4krZx75e5wnGD9aLQbUhPs7vv31nF4lJpzxTKqyxPQrvZ
	 1vOo5OBTU383IjUHjAEHQUbV6S7J6SsVuhAnCZ9b+lH5yZq9V43X4hWwc/a474MJfRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117472;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=81UWIyHdzoJB30+UJN/cr4UQ3QE8xa2k0M7+772/kRk=;
	b=LZssY0Jsh+pVJTbxXlXlL7wMZqr0NW3bW9sZCS9DNzAjED9FADN1GB6NSW7X+OeTQ/kx
	 C2xdXs412zisIMCHkRkLDeUDXYiOURSwT9DFcxZzOzfXo2jUwklbBFFGu0XzGkGzj+6f+
	 vAkly/j6XOMy9kjBBl1y7bmwXAjOojKPL51L+9qLlBjw3My4P9Kw9Trq3/y8ud92WBCRG
	 gDmgDIlymKLnG3Ptr55Vvalt1liy6SjJo2Ef5b4VbnAYZxgNUn7jz7s3vPqgAD3gNztp6
	 iWAiQpKPE3qY/68mWHWbKORba28POXgeTpEM623E8buXJ2F8QB1v9hss1mSesmq/5zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DPL5Jyme;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EWr447C0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19015606A329
	for <llvm@lists.linux.dev>; Sat, 12 Dec 2026 23:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19015606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DPL5Jyme;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EWr447C0
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbPaK1650791
	for <llvm@lists.linux.dev>; Sat, 12 Dec 2026 23:17:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	81UWIyHdzoJB30+UJN/cr4UQ3QE8xa2k0M7+772/kRk=; b=DPL5Jyme1Fn4LCk6
	dG6QvV+aYd0hFAqRw9lE9PXDKX4CYVn0A7HrmLigVxCgfxEL5Ug2+5YOGvHmrZpM
	3Pn5oXXbWhLa2k51rxX3xZEkPA16VK7AYiYXw+UDF3xN66qhE2YW5Prys1Yks/sq
	uC7ceK8SGh0WuGlXwr3UwoBVxRhFKUPNtpi6pW0r3yiSMuly5mDRdqWAaUvZGuzP
	WcQ7kSai8nobmEMSh9ENnar4n8YRJw1A5wbSGToiIOUjHiGNI9wdwFaJCH085G6N
	vElTZ/r2+zwtCKKTZH34/Z5ebkTChhLp9jRx2pKEjWmSTQU09cVnfgr6Fa9YRYFv
	jRKu8Q==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk61kjs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <llvm@lists.linux.dev>; Sat, 12 Dec 2026 23:17:50 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536778a8137so38105741cf.2
        for <llvm@lists.linux.dev>; Sat, 12 Dec 2026 15:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117470; x=1797722270; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=81UWIyHdzoJB30+UJN/cr4UQ3QE8xa2k0M7+772/kRk=;
        b=EWr447C0V4F2MmWNx9fv6XDFPV48ovvK1paajj+LDmrQ2YNrdsmqISOW7BZIgSwKZ9
         HKESlq2+/gQDCvQuQWVk2YYM1XOs/rMnGlpM1vRKP5ThqTt9Ek3O0XehvzVkrpW3xfia
         8U1PHLsDEaEavnbrc7MJNseE7HkZw5N1Kgm+HSMdcWl8NArUHDRU1dft/zazl9E2H5Kr
         iUCAtKgEOdggwTYSwX+Akit3HMIuxA0D/m18G1gECNZZtcIXBaiRe0EZK1a8Z27imxys
         p6GkX2Cd6m/ZQ5a9WrUcG2gGCercd5M7hYRHCk68kQoFJUEpOMfT9SEeAyMXKMUDbccP
         xlSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117470; x=1797722270;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=81UWIyHdzoJB30+UJN/cr4UQ3QE8xa2k0M7+772/kRk=;
        b=E34ESvUMvr2GEE0pHRZ1B6v0DlGYsK3TaQjL5Y+JGVfyIHMhjsOmzIWt60RuIVtHh0
         cxI6r8T+xnfPsBxcTsQq09KYqpDfZTkjLGrXYmK3zBemxAFPxXTu79mEaluqSyjKXUhr
         WL9SAdE9wbq7+jeRbGtf4/kk+f3KwkaxgNXipLHbeOIRDEP4KTmLx1axYDMkJxQbolnv
         BDG6KYszKKoo2/OhyhT0293udaHzOC0K3EyW2hTLgvg7meSnE+K4q2H66Zrd4jaWH+hu
         y33XtAoIkgHNWYEWiNaReTr1qCw5kjXSy+uuS49EDi979maTCIw7/OiARWG/NYE+NfkS
         3Hnw==
X-Forwarded-Encrypted: i=1; AL+hErHniJUyGfq9pWr4LW8nE2O5Ho3jM0qs2u/+qNnUf7pXSwDo4FbN/i/FbjsdtjENfFl99YyH@lists.linux.dev
X-Gm-Message-State: APuU4Z9jqTSzwjN0DckMo6hREZX12tSBy+diDZHtQlfYXJWl2RAO8DgA
	CkEdQ2/5BvwB/EwpIQbMsRk048Q+jrCjpVI1DOhucJecZ8rOXs1mc54N/v51ofKkU5+D3PbXFFN
	W3VKnN8qe8jvxVAD1lJsUCCh+pLDYsDz5YcLDjsBPRgxr/qYNFm1glvHR
X-Gm-Gg: AZFdTZeNaAoNWFcRb12OIRoFIx24UxLQ5mvgIEgP1mL0V3i40HYUm6+hC/FM0zd47Sx
	j28oiJtVkd7ZE79MDOrLBT116UMgHHUHkO+4zZ4NhdM93Fw1w3bFK9fyrhKlJXFtaQfB8is7GfH
	KPk/7ZN9WLwMSbzDiuBYQus9MUx32Ara58RyJyXe+m2zFhk6C+Eqdz9DYjIob7BpqG05y5P8MMJ
	BKtG+WVGCKa3bdjqBwkhO2uZCDRq25dy32yoOXvxxHkfOlMVnAaifsbgzuH/eIg3XOg7uNfCeBk
	r6mgdHiKeqDOnMAgD2Tz3YY9z38e+d7Rx/9+puCdfk4Mdylhb7vneFlBNT9kMgdBOpou9G5QyLy
	lEJ8JLS8VaXLDRyzteuQltjFcXBabyljSL805QqJp3Jt2d8O/v9bWki3IBmgn5bhz3OzTdJa8re
	Q+fDQ3uoKctny1RFs8XMOT5swL3DPRYGZ71W3U1WavQ/4cO63ECFOVBJdVjjsXCw==
X-Received: by 2002:ac8:5fc9:0:b0:55d:2d38:b08 with SMTP id d75a77b69052e-55eab59aaadmr36938191cf.29.1797117470340;
        Sat, 12 Dec 2026 15:17:50 -0800 (PST)
X-Received: by 2002:ac8:5fc9:0:b0:55d:2d38:b08 with SMTP id d75a77b69052e-55eab59aaadmr36937891cf.29.1797117469896;
        Sat, 12 Dec 2026 15:17:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:48 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>, Ian Rogers <irogers@google.com>
Cc: Guodong Xu <guodong.xu@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>
Subject: Re: [PATCH v2] drm/msm/dp: Return MODE_ERROR in dp_display and drop dead eDP check
Date: Sun, 13 Dec 2026 01:17:30 +0200
Message-ID: <179711279311.3092400.3395876463746444886.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201174206.1431879-1-irogers@google.com>
References: <20261201174206.1431879-1-irogers@google.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXz5v8yQ0D7PEL
 OYfsMxvbd7OWLsqPh2W9EUjzmJCbzR/RfDy6h64I+H9GB7dIL8j6p+cFIdgXi46fGilc1+sEvlS
 m2cXB/5/pwX4FMhqBm9XPBBje1PRbwozVyiLS9imfHjWiUHtn2AANXChDfRjrNhN+0qtCb4U2GZ
 NvAKi1YFvx6zX/93FWXQ/C9XpXnlt3Z0U2jGdAP4PiGDSJNOQmzvHFniS2ntCsgcPHIMv+eJOvm
 qJ/4uSO/UCtZAtMGfzJgj+EYd+P8OcZmP4oa00YOUiWCNAZ9z8nDzrhObh34hUsvCtY2Sl6gDhC
 AceppTIKobItfSpXwR1t753Te59mgkXf4s+OqyO55oRCNnTaMnnR8oa5wbRDBLZWTcx8EGL9fU9
 DfzoPlo/Miwoi+6ZJxYxJ6yJmZ8TaBtsrRLWGcFV82s5/TxATMu/54fFFqvrmct8TdQ4icF3gzj
 qJGNtcr7phfw2e1qfgg==
X-Proofpoint-GUID: dmHv_ltRi3VEsoJrFUZle1hdfalyaDCz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXyGF61iq4pfHH
 gCWUyBUtdVWZIhxA6ffKDFRUvCIx0TP+5oZy1p/CmCkwDeHxMhfJA+H/eqUU9b+5fvL9wXT282P
 tVpNhU+6bwyVNVl3jTtN0gYBz6VaGEY=
X-Proofpoint-ORIG-GUID: dmHv_ltRi3VEsoJrFUZle1hdfalyaDCz
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1dd61e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=e5mUnYsNAAAA:8
 a=5VMRfbxfa0H7OFmhf6oA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120092

On Tue, 01 Dec 2026 09:42:06 -0800, Ian Rogers wrote:
> msm_dp_display_mode_valid() and msm_edp_bridge_mode_valid() return
> enum drm_mode_status, yet both returned -EINVAL (-22) on an invalid
> parameter check for !dp || !mode_pclk_khz || !dp->connector.
> 
> Today neither check can trigger because drm_mode_validate_basic()
> rejects mode->clock == 0 before bridge .mode_valid() runs, and dp and
> dp->connector are initialized before mode validation. Keep the guard in
> the shared msm_dp_display_mode_valid() helper but return MODE_ERROR
> instead of -EINVAL, and drop the unreachable check from the static
> msm_edp_bridge_mode_valid() callback.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dp: Return MODE_ERROR in dp_display and drop dead eDP check
      https://gitlab.freedesktop.org/lumag/msm/-/commit/6535de6c31bc

Best regards,
-- 
With best wishes
Dmitry


