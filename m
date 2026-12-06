Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796519609;
	b=pXZ59917jBH3QPKOtVAqEHXYR7LwxMs40fnGtxKwbcC4jkQ8JyYmRmySoOXPjzdieB3k
	 qHgnW3IL6vsINn18yyHeTV6of/zvPKEtrTka68c/3OesBO4wtTNiwyeSoj2jc25MKmasZ
	 KvbrRG6zh2tsPOjqNjSf/BQrOMz8TU3oIbRYudPoZGsi5pTLv7JJ+fcVbC2klTtPmaLAx
	 N3poUpRJPmjLsMQOCezh0l6tx4B6LHxOyNJoyWWQFLllfXExUQIcmnW/u0vNYZS3ErJPN
	 uPuFm6Xhi2Enpp3YxmW1eOphuw1TREENPMGZdX9nUYa60or/I7LNSF86fpM3iQY3uFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796519609;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NUarZYo9g4rNwKu7d0glbt8+qtMarf32EzxdqGyRvsc=;
	b=riQlz2erkdghRoAV+BGWZmluhxYsEouEum+BimH9FP8MRcaDQth4wNChhCNlxsPWYwLR
	 YZc6X1Cp/K5WaFxcp0bwTVcN08dKnPcizxVTsRWd1dey54zM3l+PkE3sE1yh4TY1UzsOU
	 MOFAx7pkHzUIM6xgBX2q/Dva3MZ+z/LtaYGGVy00QelXCCKFR3kH8kZYAMkUFull4cx/v
	 tSFMyfgrXMFBidnHWKZy5nmDQyl4eBGPmp/CAabV8X1nKGbGsn+W1Iyg6kdRgqLBSHBL3
	 4rWnR26d+PbFv6KtHk7RqmDafo+evZT8FN+jo/ZZEkQPddOFjSDlex5XvLJt/qpcGeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B1LEYk1T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eqzYQPEZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89BF4606A322
	for <llvm@lists.linux.dev>; Sun,  6 Dec 2026 01:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89BF4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B1LEYk1T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eqzYQPEZ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5NawoQ3118540
	for <llvm@lists.linux.dev>; Sun, 6 Dec 2026 01:13:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NUarZYo9g4rNwKu7d0glbt8+qtMarf32EzxdqGyRvsc=; b=B1LEYk1TXlCdYfMS
	BoqRgM7n7zc9o6EJs/UWL2ha062WBB8pxoC9MONt5N1BmVuE3AnHfP5bc+67BpZo
	8TeGjO2knSN2fXL67csRRUNPRNMZ96c8Nnq3XGCWsKI94SbVqAcfypGWvcpUQNIy
	PZcn+UwTklrIisSTjKP/Th5XKWRqusw7IX7dTasfm2UvhImR2Skc4joqUpqBMw6a
	2ErwWAEvAaRnfyhna6mbP/eizkmICW0tYzKwJO5/0WIdMZoMIbl8sSu4U9aVyBnR
	h4579WlAm13IPNJjE3D0eMSb/0dQ4sCypxQ/rt1rCwZt3gakIb5sbDA0+i62SuH2
	t24E0g==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk52gwp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <llvm@lists.linux.dev>; Sun, 06 Dec 2026 01:13:28 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-6755fef4f96so3571957d50.0
        for <llvm@lists.linux.dev>; Sat, 05 Dec 2026 17:13:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796519608; x=1797124408; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NUarZYo9g4rNwKu7d0glbt8+qtMarf32EzxdqGyRvsc=;
        b=eqzYQPEZDZPIQfq0mWJyojdkxP/BBgb52MfS+obZV00q9WPScHEz+U1sdnrfdqV4S0
         DabwDYgAutnjfPRT7uNBKIYDGT1+LBwytbpk4yox3Go+lMW13mOmyTcYgAmj6FKqPbzA
         R0GqNVJM6Y+v4bSaRux5eDaz1WALZtVHb3Ici6/n4opoWVcjIdwTmvQPuVbBDAyDyR2L
         npgcZlD642AV77kSjubfo5RYb4w4yza5rn4rHqx02sdlxVVeo85MPanLE3kyJBoxLZ0s
         kNyopSwJP7+euJh8NyB1MQP/ytjbo4deW365nn+PguglViqp7utcbrmMqR7bCyTMlUSu
         B0Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519608; x=1797124408;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NUarZYo9g4rNwKu7d0glbt8+qtMarf32EzxdqGyRvsc=;
        b=0l5Leg6vEiTTsCaX8JnNDvgkUWI2f8B2PKLR9hNtib1DRPSICqYcsOUQ/shma9ME/R
         P2SOrOTrhnx9tYQtieUIn1icN9YSnxMFnJZ56UM4q063nvrJ/1PhZX/B9zS62S4e+RyX
         /5fdTfdGIQQ6Pul9v/9+rsxUHmMnAWvviMlbPhX1k6isosnhXy7qFl6TSOcF3CnmfjtK
         FJMNQkPd+4NGtoYSdmqw/E3ctu7m7I1HfMvLArX7+9PErEHvjysk/LckC9x4P52j4tB0
         51MAWpOqSnWkd98gNtNOOdE9bNKbQvt984oajD5KeSv6tLWK5OVWoOczVhXZnz9gysXG
         pmiw==
X-Forwarded-Encrypted: i=1; AL+hErEtiYPG8tP9U8tIb4HAXjf4zYA0NnSrkRvq9n6sa6YHm0mjMh/oEOPwR/0WqBo9D4opVjQZ@lists.linux.dev
X-Gm-Message-State: AB4q+uHTix8DzU5XqmB2L7hPWCIevQdZaKeEeVetUuIoI9Ys5MX49bCg
	V7cMf0oBIYsJ5SiOF4TJRP9xIL9mbWo0iJ4s+ZR0Ccgi8VioFEWVwk/ygsBocRKt5fu3IUWOrHi
	Ju6iaWh+mSrh2YBQc6bgngy1Kdg9Rg+OwX2QNiBjnBDSxeDrh1NLqFyz/
X-Gm-Gg: AZFdTZfMHYFeD15ZyZkyXDFCQLOvRJC8m068U5b1Mui4eEX2SxPrCsJrzHf/8Ed9JWh
	5+JwzpGo2I1HFF4gzuz8T8m/s/DfOxrU+cuOvzFrOY5/JDd3gc8V94dS2HYVDKTxcaGN6DO7EHv
	lVmJxPIc74GEa4S6vpwcuhdbbdVA2hnLoeGwTOohnlvnfY5ZD9dD2MCkpfwFBw3z2VJdtMpC+qI
	YSiG+GHS6jAB1V0kDKrlUd6zQ0KNyaAvzm8itA4MDOBd9wHK5QiKjIRLfObSPapHrVJ0DZT1I0w
	NT/JTjeAW7tpz1o/uvzpvEfGCaFL9OrjMoW/w4s7sFI0H+JjwaOnSbfZRuoEkFQfds5xDj62R3C
	piPgK7Y3NcjnmJMme4hGohk9+82yjvMojmWniyXVN/J6OQOYg+9GTC636FRC1LReE/AHfZSASsD
	SY42wdaMgZtg==
X-Received: by 2002:a05:690e:a44:b0:67c:6d5c:1a1 with SMTP id 956f58d0204a3-67f6ec641a0mr2354643d50.22.1796519607418;
        Sat, 05 Dec 2026 17:13:27 -0800 (PST)
X-Received: by 2002:a05:690e:a44:b0:67c:6d5c:1a1 with SMTP id 956f58d0204a3-67f6ec641a0mr2354639d50.22.1796519606846;
        Sat, 05 Dec 2026 17:13:26 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd0779asm2672253d50.13.2026.12.05.17.13.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:13:26 -0800 (PST)
Date: Sat, 05 Dec 2026 20:13:22 -0500
Message-ID: <03d3e9a6b433be6efdc0ed8841c03574.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Ian Rogers <irogers@google.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>
Subject: Re: [PATCH v2] drm/msm/dp: Return MODE_ERROR in dp_display and drop
 dead eDP check
In-Reply-To: <20261201174206.1431879-1-irogers@google.com>
References: <20261201174206.1431879-1-irogers@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAwNCBTYWx0ZWRfX9X3NXR5semQj
 7L6wNm6G51glrTpngk1Ds4a9+gdz9Co8Mz6OBxhnRz5Fq3wqQEIqkTnck7VYlISY07QIBuujZeQ
 sam9LQxkOq8MXPzfk1CYOA0PjoE8Pgk=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b14b6b8 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=LJKu8t2rbkKdDDFMqM8A:9 a=QEXdDO2ut3YA:10
 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-GUID: EFlfqURQX9nl74vI9mRy_PA3vSmPc8lz
X-Proofpoint-ORIG-GUID: EFlfqURQX9nl74vI9mRy_PA3vSmPc8lz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAwNCBTYWx0ZWRfX4dCJ0trs4tGK
 3wbbPZHqjCqbbhwd9vWzKs78qN7dq1/8xqBXXYHDMIxzpRdgd2S+hoczfCITzpGWxZREV1i5WY3
 RdAp51J3GnxFuc4hds1Xexi1IkHGga6Vn7kabLUHNS8d/AjUAdcSi2hjHBr0Q0VHocVT18rnwx3
 /U1wnfed1mfUVCjEOn2ke9apH4pcatRvs6dc+nAd07JhOyfjDN74HoLVwdk+PNP6LRS34tNQ7jo
 3/wkjThWJ99rpgvx/YW+gl9Tzv7xY0x9xyqPWakl7dmT/gPmeCrz0/qHQcNJMFvLFQWwbQSMCgT
 BA4rJBcckbEMC++Xi7snfl2xi8TZjlUnD2jlMxE+Zbd+r2c0zisfFw3WxTrZLiD6hPeSS8yPzdE
 wrhs7ZddorUTTP/5fporx5MUSObL5nx8U8GEcyLgXxQPiOLJjmoCPQnPuWvqlJPfCiHWkuIos4Q
 ThwarlCG3NnSli61J3Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060004

Hi Ian,

On Tue, 1 Dec 2026 09:42:06 -0800, Ian Rogers wrote:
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
> Found with Clang's -Wassign-enum on an x86_64 allyesconfig build; Gemini
> helped analyze the callers and prepare the patch and commit message.
> Compile-tested on dp_display.o and dp_drm.o with LLVM=1 W=1 (-Werror)
> and -Wassign-enum; not runtime-tested because Qualcomm Snapdragon
> DP/eDP hardware is not available.
>
> Signed-off-by: Ian Rogers <irogers@google.com>

Reviewed-by: Guodong Xu <guodong.xu@oss.qualcomm.com>

Guodong
