Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831453;
	b=IiY58G5FlvZ7tHwWkwraRMpyYN5NWRc8gQnlcTLyBbzwTgZ72CkatTnTz3B/gUJ4nLoZ
	 qEFPVNcFc4KcXqmyp4Tw61hqgnJ6jEFjPKqkHr7UnFG4wvldOokHTXA8xB1i7IeBlwy6B
	 AZJETuJm3U0lAe6tTOXOxLTm5K/CLtH4dNr+K6IBf3DQqLTx8c1QtWH0AnWGj1wFO1vQG
	 HLzIIeIPrRJ7m/0f7qSsZ6LCLlCuPiGYPkV0LJrmsCwmU56KUTZMuwawclEIG5H/SbK12
	 VgLiHxDnqw/dSdeUnXnKnTZtmISayI9BXb3exBVb5k6X5RLE/9FxKaS98YgkK/9eOeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uGxKWk24fAue+eMEgUM3DuRBCZb0OIkk3yX64KjgkgA=;
	b=LmU3WygVJKflGVc0Qjy+sB96pJzJB2mNiaz87RPJWO1WSUM9kLgMSVUAxAWo6QUb1o6o
	 uTcxPack4xRnAu8agHoX7/gw+f2TORd3mlqmaLCy0qONJGtdIJN5ePrnop7lfQe41Wy5O
	 SK7Te8vQyasRbDQVDW4rs+CEgTbVyuQX1hpR3u/hyQHYKWVPy6vML0RJ6N9NBV+M4rwWg
	 6RKtZKLWtzeR1M/TYtgUXkzMy7sxxnksK92cOYaMOAcUUtHcorHn8LNmWpJrS1ShBjWU7
	 6Ao0CEoGvvIXJRF2lfnTIKM6Q5aqY4m4o6jH2glAwHGCGasHqx5i1ICNm9BmmTJNR2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZAicxbLN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rqpiuicz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42815606A693
	for <llvm@lists.linux.dev>; Wed,  9 Dec 2026 15:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42815606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZAicxbLN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rqpiuicz
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASUwt3665877
	for <llvm@lists.linux.dev>; Wed, 9 Dec 2026 15:50:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uGxKWk24fAue+eMEgUM3DuRBCZb0OIkk3yX64KjgkgA=; b=ZAicxbLN8MnOWDS/
	QQoL33sxNtU3+hHfjaHfkbkLhbCvG3g7c+aJC1W7o1Lvz5I2nysPNTuaVl688XOM
	G9gqjcmzRW+aZdN6REURLhVzVZOCGRSq3K0CAcIvddCFp1GmPgYxTY4NVqIJgs40
	RTrXiFLmMJZUr1o3jemTdijBfbq6OSA7Y3r4HLhg9YTVL0S8Lr3AywmSOf768QJf
	SB4IBn89DBrP/1bHrmcb+55rvsQL2i3QxiHeEqD2+3PoE2KJVC1qvhP9ilBINkV9
	fC1VYrkyrZFPCHv7gNpsyn+vB1lp+tMJINIcrLvG2z5vJrNLbau3cvPO+SU/WcNI
	MKeE8g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9abhap-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <llvm@lists.linux.dev>; Wed, 09 Dec 2026 15:50:52 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5476f5bd009so2827111cf.3
        for <llvm@lists.linux.dev>; Wed, 09 Dec 2026 07:50:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831452; x=1797436252; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uGxKWk24fAue+eMEgUM3DuRBCZb0OIkk3yX64KjgkgA=;
        b=RqpiuiczbMj/6fw4Je7do4wrUuD1p4Kgz+fvOpBFBYu6bSrZgFoGdGIDBe8Jfvydcp
         75hZLZUR5+Lj3vwxKilJUFvpg+pLPnA4F6fLcrNjDgwqURgML/vhIwmc4mZArr3ueyqJ
         eVPJn5CHsHcDbsv4V38rWGoFOMWDdrMfmO9tRqV9/bOQfb7Ll1y9c6Y+vCCSBlWuzQ6M
         bp6+bRLU92wtaQ/e3EAPRoaoyIvHKwGlJrKictL4lumcswTlaBPaq32Wkd6B6nQym59Q
         sjOBeXVXc+tJYXrl8A/TCODEY2CHJ7SnF1IZ+RxwlUApaMTnNv3Wj+6wCZGVf3jREZP3
         xNJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831452; x=1797436252;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uGxKWk24fAue+eMEgUM3DuRBCZb0OIkk3yX64KjgkgA=;
        b=F+gRhmvF+jzxToSri8dELhrjCq9suetdbE3pZzb6m+1K7YH5X9jNDMEU2rXolinavt
         6qy7i/8ByYUo39JM+jl37bua5QfWc3Rti15/fU9bkMyHtZdLf/9FcCS668hcu9redPWS
         NTufCt7Jh8z+car6mRbm2irWXvpi1a7zrGLTQF1uvzQedfL+atkhxWj/9tt9LxY1PhKQ
         A6MWttbSuS9r67OT+I1B9+avVVgQlIZVkykCa/XgcorZ+6/QeYbs3kEIGwb1ipQ4IPKu
         sUAQ9JU+XhD4mqV1Ec10Nj3SLcrd81QqO4aR+ushM8JtcCwoSXH7x8dOcQRDVPXXbi1S
         4ANQ==
X-Forwarded-Encrypted: i=1; AL+hErGWQIFlFRhLXx+Gh32SZUZl+qUN34qm5oyq9HlurkLVf0nP4VCvLRRYBH5hKuF+SkngYdf0@lists.linux.dev
X-Gm-Message-State: AB4q+uGcm/6AWZTJYGPV9P7tHonIJoxHKmDkdP1/Pwi2lc42bvlW1yHz
	5j/vXmDk+6x5oQ35RkfJUTBJcqVDi/jj6XJtFT0pplHn5HHy5X9Xuyx5DVNcgIfzpoJ6C5bA3Ko
	iCtADX5lChHycNwPVEwPKSDb/jxyqaOunOyVFtdqdhgPJdapr9IFmXGnN
X-Gm-Gg: AZFdTZcZldymXqzyuxEPy00hNi9LcP/CCqBbXpSGVj7IshEin2A/UXqR9AZSbGLXP5F
	ZrNsRlyZDy5Nc/dc1RSm8BZuu8Txes+orMzJthZSwcRt1uYWPwOv0NYvqCPHhnOk2OyU+ZarnvV
	eeN1jjFseVe3IiHEElQMPdP2P0jNk25jWwdcQ5Q5++RReHi27oPU/zJb7aJmGl/GNaQ/yDq7fEq
	OYoZfEuWHDuGUU5MYr6dVwkFsF3YBCVPNCV1sXB9/Y8dTJI1wWUbn3Uqzem0Rt3KSCI4KlcBMhS
	ckaY7PHLHTEvgPdduitBUKFyBcJ1vpfjimdhUAZyhVbtuh9U0ZBRAxdfFhv/nwMnPB+KxjGNU4C
	GKFRQds3bw6M4umhhmXN7eM+lna2bgjWs77N9bUfcxplqXFRui9pUz9nJd6Dj95uBpFYwEQ==
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr40990901cf.1.1796831451460;
        Wed, 09 Dec 2026 07:50:51 -0800 (PST)
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr40990381cf.1.1796831450914;
        Wed, 09 Dec 2026 07:50:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7c25sm90932866b.33.2026.12.09.07.50.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 07:50:50 -0800 (PST)
Message-ID: <f6e937f7-89f6-42c3-917b-eea5bf989936@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 16:50:47 +0100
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
Subject: Re: [PATCH] soc: qcom: llcc-qcom: reset global drv_data on IRQ lookup
 failure
To: Elkin Cruz <elkin@google.com>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        llvm@lists.linux.dev, irogers@google.com, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <20261208234604.1914264-1-elkin@google.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208234604.1914264-1-elkin@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b1978dc cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=kGLJNCJRpUMKqb5lr-sA:9
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: 7wse1jnz-Mko9EsgDwcuYVQTr4dZAcWL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfXxqv5Ox6reyMN
 Lb8teXmy2i6eOr4U6ScDOoSjBhIdEIXGtRNXpTa7bhTcMJFmwSse0PMPFGPCBAZXChFWPorEjIh
 hdHMFsD6FUXNre8W/Z5P44bQdFQH3zA8Msg8Oy+++00Ra9IdZ0HJgBHpQfyc0gZl7sLv4hNqqaT
 DK6V5QnXG2Ng/eVUzbBQhE/O3YzspbIqJDtfZqMw3sIcclfUS6ZAx0EI6r7+p8w7yF3POnWia53
 ioik9HARj87PzCxr/5vu0tvl6nzuMHXywcWrxMuSIWPkRD5mgpnM8fygFvYVRSBXSdnMgJw5WqT
 jJDliFdfcjWIu5rZ+1esBN8xu7uGKKaEuG4PSsQ3Lw7Nk8kV75v4Sv07saXH3lwwr3q5jL+/m2J
 GPZdFn2nQ5ry9usNDrZ975SASMk6xg==
X-Proofpoint-GUID: 7wse1jnz-Mko9EsgDwcuYVQTr4dZAcWL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX+6Kjbb6JLAUM
 pLjCjGeafqJ2Htt8OrDT5U79mnwn2Ht0DKzxp3gMSReJpH3V+iveYQkpmEDyjrNUPinjLJg3VxG
 mVCEleHjd8AQOFILbKLPxNs/K/sdHHA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 adultscore=0 suspectscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612090058

On 12/9/26 12:46 AM, Elkin Cruz wrote:
> In qcom_llcc_probe(), if platform_get_irq_optional() fails with an error
> other than -ENXIO (for example -EPROBE_DEFER), probe returns directly
> instead of jumping to the err label. Because devres frees the allocated
> llcc_drv_data on probe failure, the global drv_data pointer is left
> dangling at freed memory: subsequent llcc_slice_getd() calls hit a
> use-after-free, and deferred probe retries fail immediately with -EBUSY
> at the if (!IS_ERR(drv_data)) guard.
> 
> Additionally, resetting drv_data unconditionally to ERR_PTR(-ENODEV) at
> the err label turns a deferred probe into a permanent -ENODEV error for
> concurrent consumers calling llcc_slice_getd() before probe retries.
> 
> Jump to err on platform_get_irq_optional() failure and restore drv_data
> to ERR_PTR(-EPROBE_DEFER) when ret == -EPROBE_DEFER.
> 
> Fixes: c708b7141c6a ("soc: qcom: llcc-qcom: Handle errors from optional IRQ lookup")
> Fixes: 72d1cd033154 ("qcom: soc: llcc-slice: Clear the global drv_data pointer on error")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
> 
> I am trying out new Clang static analysis checks for kernel bug
> classes, and they flagged this code as possibly buggy. The findings
> were triaged/fixed and commit descriptions were drafted with help of AI,
> then checked against linux-next (not runtime-tested on hardware).
> 
> Thanks,
> Elkin
> 
>  drivers/soc/qcom/llcc-qcom.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/soc/qcom/llcc-qcom.c b/drivers/soc/qcom/llcc-qcom.c
> index d0d83a317adf..74ff016e9cd0 100644
> --- a/drivers/soc/qcom/llcc-qcom.c
> +++ b/drivers/soc/qcom/llcc-qcom.c
> @@ -5877,9 +5877,11 @@ static int qcom_llcc_probe(struct platform_device *pdev)
>  	}
>  
>  	drv_data->ecc_irq = platform_get_irq_optional(pdev, 0);
> -	if (drv_data->ecc_irq < 0 && drv_data->ecc_irq != -ENXIO)
> -		return dev_err_probe(&pdev->dev, drv_data->ecc_irq,
> -				     "failed to get IRQ resource\n");
> +	if (drv_data->ecc_irq < 0 && drv_data->ecc_irq != -ENXIO) {
> +		ret = dev_err_probe(&pdev->dev, drv_data->ecc_irq,
> +				    "failed to get IRQ resource\n");
> +		goto err;
> +	}
>  
>  	drv_data->edac_reg_offset = cfg->edac_reg_offset;
>  	drv_data->ecc_irq_configured = cfg->irq_configured;
> @@ -5909,7 +5911,7 @@ static int qcom_llcc_probe(struct platform_device *pdev)
>  
>  	return 0;
>  err:
> -	drv_data = ERR_PTR(-ENODEV);
> +	drv_data = ERR_PTR(ret == -EPROBE_DEFER ? -EPROBE_DEFER : -ENODEV);

nit:

foo ? foo : bar

can be written as

foo ?: bar

otherwise

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
