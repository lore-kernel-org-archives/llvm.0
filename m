Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037199;
	b=XzDXPWgJGA3LT2oSdEpo9VhtZWQyIg2Gpq6udJrrNbGFc5Sy/SN3517B3shRSKxo9yaD
	 DvSWhbwIsSs7BDHeYACL1sh1XDSz0viZb5Bk1yTa8M9F43ipRjxetJcRQxGy/Yjwbk+n+
	 ufE5+nucdbHQ8KW5Vs8f/Gm254dPQ7Bqgo/NYMEsAU/RdPhFRq2zr1/mgooJg7rKqithk
	 7fP3tuq6/vGRRjbRtqfeCKtMiSlA2xtqMJLu2V0t39RYTPfjbBfSxIn6H/9+pB1BxJHvg
	 XZzH4VzBstpUxnvS8QxqwTa2K+MrSCmd/hUOo71Mn1C8UjMvDECVFUG58/552l+Dg2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T0yxTAMnlAt1CWCiiSBCtKrFJ7pLJMNLkbu1KPQxrh4=;
	b=iuuml4tRs3aBf8bOYvoDurQy8pwxnHR37NDXL/1C4y2DRzllrIkxl0RxnxAzXhwDZNb4
	 XB183pSlgSWIWeFOwYkoqWOurCfNBu+ERVwPntWB4k+M/rVNS7zz1TgAekKJs1vD9GFTW
	 Ruw7CrbPwUXHjmqJDAcU8O6CrgPQdiyduWh5U46PpA4554/efLCn8Ts6niKaUo9pjkybn
	 jA0/QtuwYLpCiwDNU8i7yBdr+qYi+03TyLWknNJ/oIhetlSJ2Q2676TA/Ndr9LsWn61Nv
	 uB5zHFtsL2eShtgkUmtbK3jSk6Wa0iUMKOpmV740VjvbJmlQYcLtdJ4l/DODpEOlrWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gIHWKlHS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evASwmZe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77BF0606A31C
	for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 11:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77BF0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gIHWKlHS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evASwmZe
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3b2J1431330
	for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 11:13:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T0yxTAMnlAt1CWCiiSBCtKrFJ7pLJMNLkbu1KPQxrh4=; b=gIHWKlHSFc4DjnPA
	/Ya+yvD3E6++B/yrSWZuB273YlTiMGvkq/0RCp8jwEAfLrWQvnjFFOoIRjkUEqkl
	k51Djk6oQWKZBeE4xdcwrK2VPBZsxWycuauUj7AfInDKSqU4ScaP5Cwlqmv1u1+7
	cDcNdcN/dWW8cp8aCgz6XSq8oelYoSr/+7rwFyornjAKYsm1+WiQVKw8Zx19+yzy
	f9fZWtfnbLuyl3z7CqsfdV4TZkjyr47JLcyrpeZcAP8TEmjvTwl2aht+r/M7d0Gn
	yLjN7eHdlVoRW/zHGCL1B8Y1mF6Rmzf3/yAyjnoCfRyPtxuTB2CC2K5T/lLQSK4r
	Nud5DQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dr8mc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 11:13:18 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55c4997063aso28363111cf.2
        for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 03:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796037198; x=1796641998; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T0yxTAMnlAt1CWCiiSBCtKrFJ7pLJMNLkbu1KPQxrh4=;
        b=evASwmZea0DAmRrLKJ9Dv76J7nZYAJo4sQV7orcRKEVa39YaIgtBQpyYPTpV1PaVtO
         Az5bY2AIx+1t3cuJUMEsu31N3uHI8S6IqjG9ALWuhxr/0nW/w1GO3jw0jaFat1aOTpbd
         HRzovj4TKhCeX2c08aBB8b0aTsk2nFt1+UZy+fah4OsQBUwMvp3MNFnyqb1Q7NsGY7Ls
         4+3k+ro7Og6EgwpFRNTmDPJCAEH8WgWgLJ+GowPgo0bBco19RtNvBpd8tbIZd4elkzM9
         ZFKWazzl8XOAhLC68CRKkeGHfzLjD+Y2VsPspeenkUojFyBdno7+pvPLNwU7px/fykVD
         bG2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037198; x=1796641998;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T0yxTAMnlAt1CWCiiSBCtKrFJ7pLJMNLkbu1KPQxrh4=;
        b=UBRBbBcKaSGaCbspRey7qAT9UkJczJBrEdYuoimgaAv1pfxPFnxBvDaEI/bAB1qc5u
         2yo3sS0uMHznISyuufaNq1rBvh1sZufS2OBuwFN8Yw4ol1aORD3IR0IGew9dgD/o57dC
         HB/p0VCSd40jfEDUHW8PKooL7dETsjKpPkwmIGPYZJKTwHbuffIogl7DHYTi0pZpSQlB
         fBg+GhuPmpKaCfArsk6J19dexXkcsBi8nfddvfLwV1+YQFmGH7agnIWBUaUTMXqxbxyI
         oo9Zug2cjfoFQ9ks0lmbUyKfCbL/RWXongJdGx2bKamweZu63eOsyd4RgmHG4gYW7zfK
         Frqg==
X-Forwarded-Encrypted: i=1; AL+hErFqYA0FyJbnLIq1CPklmtCP9njZpTaZMOHGiBt7kchx4HnnskrZqULdKDEY+vEYTjMHGh4b@lists.linux.dev
X-Gm-Message-State: APuU4Z+fqdqFtta8OO6TrDvwPmSMKdIGkunTngL8sKnpY82qGw4/8oL/
	DIVAm3MWLkrsWKUPmF6ltooWMAtvgFg7W7OZvW55wmVE3Y+V6lbMxGCvlUTXpwh71gAie/ZNhrQ
	5JWUYZXajiNxXmGbI0VBVvHcKS442RQjDTITXd7AnhoxYkulxAcHyOZ9e
X-Gm-Gg: AZFdTZfP9ESy7AtNYFOTo7nizSsiZcxJz+pRCBwYEdV8Ix8g8DVMO4mha4RFm90JhI+
	7oLYkNIzo3eWWMh1a4XaKI38205lNNAaHh7pw0LYD9jXEfmBheSpS97GOJKM/svanX1CuAHr8E3
	qyqdkUYzsolLiVTUbOtTrKncEqn3pe1Fne+06VjkJUZ/Vfxmx6YDXY1N0qVTza+RbtTZHUwskcZ
	ikiry5bnr/+Iagd0jh7fk5uiCdI69BphDhfSkvMY0RxbsXTrVH/Ywo5W3N+b+dOJ8v6z8AW8Cw9
	shSBy7TqhCWn8RFGyjEll3gmL7Q9La8A1wBAYXzw0HEusA8JuAoTD1NGMTpNlL+seAJrkjKQ2x+
	ldcmTIp+qhVmJoddXEROU8aT4CE9lzaf22n+F5Ttgp9NHJjFMOeu6C1M/bDSri3B7aplOlsg=
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5567798285a.0.1796037197623;
        Mon, 30 Nov 2026 03:13:17 -0800 (PST)
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5567791785a.0.1796037196973;
        Mon, 30 Nov 2026 03:13:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aec3c60sm1116015866b.50.2026.11.30.03.13.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:13:16 -0800 (PST)
Message-ID: <c3acd30f-8b9c-4145-aa27-6c65f02751f8@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:13:13 +0100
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
Subject: Re: [PATCH] drm/msm/a6xx: fix error unwind in a6xx_gmu_wrapper_init()
To: Elkin Cruz <elkin@google.com>, Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev, irogers@google.com
References: <20261120192446.2874087-1-elkin@google.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120192446.2874087-1-elkin@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: EUflBGs4nhS0X918SUGYEmns3YrylCeC
X-Proofpoint-GUID: EUflBGs4nhS0X918SUGYEmns3YrylCeC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX25GLYwxNTi8Z
 PyTsjGey5zooI0d322taBa9yZ3TUkuRMaepPMl14E+wKndsmBHSEZJc33h5hc2naBwWP1NFuRgC
 cvhXzII2q1d8t4PVn8y1Fe9CjJzKhhHYkW3kHfuoFRRDPCUt69UGuvzHLCUYbauglHEJX3YhwZd
 ZcKMoQzfnoKINEOGNReeOb7c2qitg+HJvZF/8auGHl7Km+5yb3GQl0NLacSCfS5dB+62AYESXLp
 62irNvmLOSZro4JFCIrKIwubeaXQTm+99iUZ/RsehpV+/sEFKhWqpq8IyE3lhIefd41jVzzLtA8
 k3D3+kGHstMRYywoTsrp1GZUdcwm0nMYFETejoW2+P4vB8aLBFHp3qtFmT6w+7EULpibxfkDUC6
 woLjHN8McfN/CUzo6OJajGfgZXyzGbm5fzzccu5o0V7CxtFYaxEBeFOXbCyOu1RhFHdJHXKjM5v
 Li9gC0E9a0MvZTUK1iA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX7dDEgHimwcVB
 jXMdmHEfrbLPt/Laio8d9O4J+E0suuLGl0Xa3h4rLQMDmBkkYQOa7nzjbHb2kH1a2WjRb/n4zwN
 gfTWiY31cV6HQrEHwTFZzdtbmEMRf+0=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d5a4e cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=WsYem2OSDvz5zNrDN4YA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300044

On 11/20/26 8:24 PM, Elkin Cruz wrote:
> a6xx_gmu_wrapper_init() has three error-unwind bugs when initialization
> fails before gmu->initialized = true:
> 1) When a6xx_gmu_get_mmio() returns an ERR_PTR, goto err_mmio passes
> the error pointer directly to iounmap(gmu->mmio). Jump to err_clk
> instead.
> 2) When dev_pm_domain_attach_by_name(gmu->dev, "gx") returns an ERR_PTR
> (such as -EPROBE_DEFER), goto err_mmio skips detach_cxpd, leaking the
> attached gmu->cxpd domain and its runtime PM device link. Jump to
> detach_cxpd instead.
> 3) err_clk: drops the gmu->dev reference without calling
> pm_runtime_disable(gmu->dev) to balance pm_runtime_enable(gmu->dev),
> causing an unbalanced pm_runtime_enable() warning on the surviving
> GMU platform device across -EPROBE_DEFER retries. Call
> pm_runtime_disable(gmu->dev) at err_clk: before put_device(gmu->dev).
> 
> Fixes: 5a903a44a984 ("drm/msm/a6xx: Introduce GMU wrapper support")
> Fixes: 15cc59ac954e ("drm/msm/a6xx: Add support for Adreno 612")
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
