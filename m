Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706263;
	b=XqVYYGi6nB4CB3YU2/CsZiUOSTM/q2izx4QFwCgZsz0r0LlKXjZmT9kr7KnZF92KxFoT
	 RCRni70ua7KK4ETLQ7WoZSEnpmBOKtaFteFyq7ESjkCaC6Oh8lMYaRzfGGk+sUncjgVk8
	 F4MVFet0KeuruxnM+vvFHQ92HLXV3ru30UGHul19yyjHQ5spnq3Zh6fNGdHFckCHklOcb
	 Lx57/qCyUzcmhTVzJxtz2MPgfXcH1fDcdoECtgPYtASxDj5A43mQIjuNdum6uGweP/qB9
	 EJ1gWHWeMFtQsddJT7cesDu0RW7Lbe7NX4QglH6s2a3a9u2/F/Mmih15a7ELUgKsvSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706263;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PC24piEiJThzVb0oZ63PWm+iP8EE2H0Ycfbr/J13m+w=;
	b=tOhGT7QkHcnB5g1DPQxGmkZfhLsEAD6wErB6bQjKQNDeHvemUeYMLdnTJpS3ADJ50H/L
	 jkwRHbfaSJ5pL4/hGNOs8zLlrLFnCYPh8QDuBo/EwI42oJaTXB3MCSsTKx9aY2Dly/35x
	 8xGEbki2LW86krcjlBe/ILN6CELO8fT7In5m+yRswykXAjGlmX3ac00+Tp2FbY3DEblcy
	 UxZxW1WLnqXSCtIJMz/gg5tVZD6biCmxd0s0eMRjpBn3gTP7V2V09FtFyByyDErZfGtB/
	 1kFnwjpuqgMI+tq+75NwMjOsta+jDw7EPC5oHvBQ11ME9hsIdWN4f5y4EWXUJRuh82g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Z6d7nN/E";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MOq32dt6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC95D606A31F
	for <llvm@lists.linux.dev>; Thu, 31 Dec 2026 08:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC95D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z6d7nN/E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MOq32dt6
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5u68D1117826
	for <llvm@lists.linux.dev>; Thu, 31 Dec 2026 08:37:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PC24piEiJThzVb0oZ63PWm+iP8EE2H0Ycfbr/J13m+w=; b=Z6d7nN/EvnH2AwJ6
	PlRwenKKlhFDqH66NSE6Em+YO4Cb8uS4hX1WqQBAViOvAJlRaMK47lGhIKr9hrYS
	UuBJPU1T8xi/9wt910qBl+XpmPzypSg4CjxrBfBR+kf+lMGpDmO3ReYdLn8Rw2Kv
	P92nIPa4pxymZqtOjorSrX2N2R1PqBnTCzly7QFHv58840q0Dbec3FaJJpOoSMQr
	wfZVRYFCYtYsnTm+24vsQqDL13GZt7MLaastK3zR3vkJ808PF5ztJuUAJHZQ/R+y
	ZCcG9P+dGfkwpjsGDyDNLMb+EgvHZn/RCFr9cwXu2BQYGdoj03rpAFzEqfICDxtL
	VUL/Cw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m3ab5y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <llvm@lists.linux.dev>; Thu, 31 Dec 2026 08:37:41 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9534bc86563so1033678785a.1
        for <llvm@lists.linux.dev>; Thu, 31 Dec 2026 00:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798706261; x=1799311061; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PC24piEiJThzVb0oZ63PWm+iP8EE2H0Ycfbr/J13m+w=;
        b=MOq32dt6OaO6t2nylJkN+ob9p6TWVi4fqcFu4hcIW0ZdtDa9w6C+9R0b5b0sF0xuXz
         +XPpaE7N3FMJT2SIj6zvI6pSNJMLpSSjr6SOY/qpnM8bHBqXnF3nIULThosPyX+Gg1BY
         T4fPM1cTX7NQtvRANuxdZIkUOszfacfZexjlePlXlDOHfYFGOQU4AV/76t2+f9Y8atzg
         sQWuvuwGqHczlezQAohJ08W8yVAA6kdCe/mtenD/5rWKdvA1l/Jodhnd41qdCRx07CKZ
         AoG94XBmrKdrpdqOUTs7Fwfv6qKaS2hRMoyuidxxQbMiQoloEzin455vInCy8Aw+2i3v
         3A2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706261; x=1799311061;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PC24piEiJThzVb0oZ63PWm+iP8EE2H0Ycfbr/J13m+w=;
        b=of+KMEE36apgV8dKUkmZNuMib1VFEXhP/bZzpVMQQ0zka+N/mhD1PzRBZVjHe9760B
         KqWB8ghzq3GrhksWb14fgvzTjjXARCD3y12+xDD0RgFyGbtTEhdZmGact86fCnGxDxIz
         ms1tilSJOaYcdTiJt8So9wDCAmfEOGMUJ5w34mOsNOyWJ+/G45pU8z54jxY1Mc/Bgj7R
         uTXZ9/BZldn+ion2/yjAjS5/1fBBvoZpcC8s++0isKSGgILIOTu0ABUyRLpr3T6F82fG
         KzDlGJ1pwkHfo5M+4VIUnei33BS4SB9W9ejewb2BFm4mOIVuDhdRnB1HYQvYFrH48D43
         58Yw==
X-Forwarded-Encrypted: i=1; AL+hErGmbj8ye68IWbbfoBre/V/yq5H5OVI9Y81MdUDF59pWmoAcLjMegA21eoyE+9Udc35q/hdR@lists.linux.dev
X-Gm-Message-State: AB4q+uGCI9bVHKYe5nKM8THr8RjMvUByzzMWNPbA8Rm6zqUjHwd5VSdi
	wpQtiQKbFdL0LKzcykAAC3Hw2p1OszDJWotmImlPqcZcDDjAF8UspZyduldfPrGlBwuk7f/ExSU
	39idgfqGu4B9lXIg4MR4/CNEcYTD1TTU5yiyXKYH931+rlnZpz+JHcvg6
X-Gm-Gg: AZFdTZefBZpNWH+MJAiEhxGXWxuMyjq93shRzlXwYD7dyObFz+3WBEAUhUA3F604BEk
	FZAhCrF4LQK2fwr6C83vTNYAc4/caRfIBcOCRExeeqOpq3jc7Z3Gg3VE2POdgjga5rp9eXUTd9u
	e/o8UMEAAWQcJnFsUh+NCUxCEBpjFEeQrDg/PxrGfLCkJSZfpjV7OxEpAvcJBrR8xoqZl7YprQS
	4bUB42sVx+RRJAHL+xkJ0jitTJeDoQshaYFg8X47GDexfpuMD8uehxnfHAwEeMdt7z/Xv9GZg51
	/Kf2fBcH2a38bcv+HppkaxYBrbZhmxg/Lvd7n+TTdf5X0GSkVaAxMN0kidGfuCcaHjQT5aClXvw
	wccfqpWwnTKpXS2So1etci0XGA2khOh2bZpYuJiP+XvXORqEzlQh5AJjjDRdLIgnAVVyWdS4pwe
	gioAsgjVpWbQ==
X-Received: by 2002:a05:620a:6786:b0:94c:b159:dd2b with SMTP id af79cd13be357-9562d467ec8mr3566130985a.78.1798706260727;
        Thu, 31 Dec 2026 00:37:40 -0800 (PST)
X-Received: by 2002:a05:620a:6786:b0:94c:b159:dd2b with SMTP id af79cd13be357-9562d467ec8mr3566128785a.78.1798706260141;
        Thu, 31 Dec 2026 00:37:40 -0800 (PST)
Received: from [192.168.1.110] ([178.197.218.7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm743233625e9.1.2026.12.31.00.37.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 00:37:39 -0800 (PST)
Message-ID: <ec2508ae-16a4-4459-be31-5980652d6a0e@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 09:37:36 +0100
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
Subject: Re: [PATCH] usb: misc: onboard_usb_dev: Avoid duplicated
 onboard_dev_match array
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Matthias Kaehlcke <mka@chromium.org>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling
 <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>, linux-usb@vger.kernel.org,
        llvm@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261230185032.700903-2-krzysztof.kozlowski@oss.qualcomm.com>
 <2026123150-suffocate-ignition-e14d@gregkh>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
Autocrypt: addr=krzysztof.kozlowski@oss.qualcomm.com; keydata=
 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
 E294gXKdOCyNrWtFDg==
In-Reply-To: <2026123150-suffocate-ignition-e14d@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b361455 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=uyPgTw0bjBTS2cVxpiNm5w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=zwU4p6JhrHj_doAI2aAA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzNCBTYWx0ZWRfX3T4R3StYN+TO
 A990iKRb6mJeUMWbsSq+FFyGuAQw7+dFCaBABKTxn1cbDRDYj+DqTiFfa1UG5W66RlCk49WtMkB
 AJvwf8yVJu8tnhwXZHv+plvvU6Nev1A=
X-Proofpoint-ORIG-GUID: aBMwXlUekhOvYOyJmn1Od2kMsrdiysLc
X-Proofpoint-GUID: aBMwXlUekhOvYOyJmn1Od2kMsrdiysLc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzNCBTYWx0ZWRfX+N0rULXWDH56
 S4k4JjpV3y9aZ1R8GKhLqTek1fobVhzWkEUgOBS/lFMSZiSPVuOjyZSlshLsyehrleAG0NfwK1w
 hVFy2VSqO3k2FAa35MpUMvBlIRKILmsxcIu64YHqS2vi59MIfSNqVpR8hZ/ohS+9yKJrL+AdZUC
 LYl4w2OaFXSO2BDx9bgx/jgYZ7PabbD9zqn6E8saAZs4O/BFniH2OuEcYTHYAmVuh2hnfqUOAPD
 CkH/Z6SPA2tfVWUTsWrLVpayutvjvaA6ChmEN6U7+Qk35v4TBWRflNxTf2bEMklgvCjQW8XGgbh
 HHJ0Drq/uiWkFMAi6p73wSOXOXGO4U2UryEuCzdc9sLzqOwnmdeZtULq0QYys+JFkoCMIGImrbY
 q8ACJ02BMnTkxhHdL5Cno2rVBinYCvJWBHGw9yHYG6JE2wXwEFEMI6RiPwIfCkcEYxZt8ZYh74w
 7UhF1ZJS53JgS2t5zYw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310034

On 31/12/2026 08:48, Greg Kroah-Hartman wrote:
> On Wed, Dec 30, 2026 at 07:50:33PM +0100, Krzysztof Kozlowski wrote:
>> The array 'onboard_dev_match' of 'struct of_device_id' is defined in a
>> header included by two different units: onboard_usb_dev.c and
>> onboard_usb_dev_pdevs.c, which means data is duplicated both on disk and
>> memory.  The onboard_usb_dev.c needs compatibles and their match data,
>> but onboard_usb_dev_pdevs.c uses only the compatibles, thus the match
>> data is wasted memory.
>>
>> Avoid duplication of match data by:
>> 1. Moving the match data ('struct onboard_dev_pdata') and
>>    'onboard_dev_match' array ('struct of_device_id') onboard_usb_dev.c.
>>
>> 2. Defining in the shared header a helper macro ONBOARD_DEV_LIST() which
>>    will construct the contents of 'of_device_id' array with all the
>>    compatibles.
>>
>> 3. Keeping only array of compatibles, so only strings, in the
>>    onboard_usb_dev_pdevs.c using that macro.
>>
>> Usage of macro allows to keep the actual compatible only in one place
>> (the header), although it means that the header references match data
>> from the onboard_usb_dev.c.
>>
>> Entire exercise reduce the sizes (built with LLVM, arm64):
>>  - onboard_usb_dev.o: no change
>>  - onboard_usb_dev_pdevs.o (which goes to usbcore): 24.5 -> 11.3 kB
>>    (where .rodata: 17101 -> 3168 bytes; .data 3008 -> 3712 bytes)
>>
>> The replacement of_match_node()->of_device_compatible_match() in
>> onboard_usb_dev_pdevs.c is almost complementary: both iterate under
>> raw_spin_lock and the first calls __of_device_is_compatible() anyway.
>>
>> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>>
>> ---
>>
>> Both checkpatch warnings are expected:
>> 1. "ERROR: Macros with complex values should be enclosed in parentheses"
>>    Macro should not be called in complex cases, because it is supposed
>>    to be part of array definition. do-while won't work, either.
>>
>> 2. "WARNING: Argument '_data' is not used in function-like macro"
>>    Argument must be provided because macro takes two, although only
>>    first driver uses it.
>> ---
>>  drivers/usb/misc/onboard_usb_dev.c       | 171 ++++++++++++++
>>  drivers/usb/misc/onboard_usb_dev.h       | 272 +++++------------------
>>  drivers/usb/misc/onboard_usb_dev_pdevs.c |   9 +-
>>  3 files changed, 235 insertions(+), 217 deletions(-)
>>
>> diff --git a/drivers/usb/misc/onboard_usb_dev.c b/drivers/usb/misc/onboard_usb_dev.c
>> index c39b9c7de78d..1f92ff90a4ea 100644
>> --- a/drivers/usb/misc/onboard_usb_dev.c
>> +++ b/drivers/usb/misc/onboard_usb_dev.c
>> @@ -30,6 +30,170 @@
>>  
>>  #include "onboard_usb_dev.h"
>>  
>> +#define MAX_SUPPLIES 6
>> +
>> +struct onboard_dev_pdata {
>> +	unsigned long reset_us;		/* reset pulse width in us */
>> +	unsigned long power_on_delay_us; /* power on delay in us */
>> +	unsigned int num_supplies;	/* number of supplies */
>> +	const char * const supply_names[MAX_SUPPLIES];
>> +	bool is_hub;
>> +};
>> +
>> +static const struct onboard_dev_pdata microchip_usb424_data = {
>> +	.reset_us = 1,
>> +	.num_supplies = 1,
>> +	.supply_names = { "vdd" },
>> +	.is_hub = true,
>> +};
>> +
>> +static const struct onboard_dev_pdata microchip_usb2514_data = {
>> +	.reset_us = 1,
>> +	.num_supplies = 2,
>> +	.supply_names = { "vdd", "vdda" },
>> +	.is_hub = true,
>> +};
>> +
>> +static const struct onboard_dev_pdata microchip_usb4604_data = {
>> +	.reset_us = 3000,
>> +	.num_supplies = 1,
>> +	.supply_names = { "vdd" },
>> +	.is_hub = true,
>> +};
>> +
>> +static const struct onboard_dev_pdata microchip_usb5744_data = {
>> +	.reset_us = 0,
>> +	.power_on_delay_us = 10000,
>> +	.num_supplies = 2,
>> +	.supply_names = { "vdd", "vdd2" },
>> +	.is_hub = true,
>> +};
>> +
>> +static const struct onboard_dev_pdata parade_ps5511_data = {
>> +	.reset_us = 500,
>> +	.num_supplies = 2,
>> +	.supply_names = { "vddd11", "vdd33"},
>> +	.is_hub = true,
>> +};
>> +
>> +static const struct onboard_dev_pdata realtek_rts5411_data = {
>> +	.reset_us = 0,
>> +	.num_supplies = 1,
>> +	.supply_names = { "vdd" },
>> +	.is_hub = true,
>> +};
>> +
>> +static const struct onboard_dev_pdata realtek_rtl8188etv_data = {
>> +	.reset_us = 0,
>> +	.num_supplies = 1,
>> +	.supply_names = { "vdd" },
>> +	.is_hub = false,
>> +};
>> +
>> +static const struct onboard_dev_pdata asix_ax88179_data = {
>> +	.reset_us = 1000,
>> +	.num_supplies = 1,
>> +	.supply_names = { "vdd" },
>> +	.is_hub = false,
>> +};
>> +
>> +static const struct onboard_dev_pdata prolific_pl2775_data = {
>> +	.reset_us = 1000,
>> +	.num_supplies = 1,
>> +	.supply_names = { "vdd" },
>> +	.is_hub = false,
>> +};
>> +
>> +static const struct onboard_dev_pdata ti_tusb8020b_data = {
>> +	.reset_us = 3000,
>> +	.num_supplies = 1,
>> +	.supply_names = { "vdd" },
>> +	.is_hub = true,
>> +};
>> +
>> +static const struct onboard_dev_pdata usbest_hidtouch_data = {
>> +	.reset_us = 1000,
>> +	.power_on_delay_us = 100000,
>> +	.num_supplies = 1,
>> +	.supply_names = { "vdd" },
>> +	.is_hub = false,
>> +};
>> +
>> +static const struct onboard_dev_pdata bison_intcamera_data = {
>> +	.reset_us = 1000,
>> +	.num_supplies = 1,
>> +	.supply_names = { "vdd" },
>> +	.is_hub = false,
>> +};
>> +
>> +static const struct onboard_dev_pdata corechips_sl6341_data = {
>> +	.reset_us = 10000,
>> +	.num_supplies = 2,
>> +	.supply_names = { "vdd1v1", "vdd3v3" },
>> +	.is_hub = true,
>> +};
>> +
>> +static const struct onboard_dev_pdata cypress_hx3_data = {
>> +	.reset_us = 10000,
>> +	.num_supplies = 2,
>> +	.supply_names = { "vdd", "vdd2" },
>> +	.is_hub = true,
>> +};
>> +
>> +static const struct onboard_dev_pdata genesys_gl850g_data = {
>> +	.reset_us = 3,
>> +	.num_supplies = 1,
>> +	.supply_names = { "vdd" },
>> +	.is_hub = true,
>> +};
>> +
>> +static const struct onboard_dev_pdata genesys_gl852g_data = {
>> +	.reset_us = 50,
>> +	.num_supplies = 1,
>> +	.supply_names = { "vdd" },
>> +	.is_hub = true,
>> +};
>> +
>> +static const struct onboard_dev_pdata genesys_gl3590_data = {
>> +	.reset_us = 50,
>> +	.num_supplies = 2,
>> +	.supply_names = { "vdd", "vdd12" },
>> +	.is_hub = true,
>> +};
>> +
>> +static const struct onboard_dev_pdata usb_a_conn_data = {
>> +	.num_supplies = 1,
>> +	.supply_names = { "vbus" },
>> +};
>> +
>> +static const struct onboard_dev_pdata vialab_vl817_data = {
>> +	.reset_us = 10,
>> +	.num_supplies = 1,
>> +	.supply_names = { "vdd" },
>> +	.is_hub = true,
>> +};
>> +
>> +static const struct onboard_dev_pdata wch_ch334_data = {
>> +	.reset_us = 14000,
>> +	.num_supplies = 2,
>> +	.supply_names = { "vdd33", "v5" },
>> +	.is_hub = true,
>> +};
>> +
>> +static const struct onboard_dev_pdata xmos_xvf3500_data = {
>> +	.reset_us = 1,
>> +	.num_supplies = 2,
>> +	.supply_names = { "vdd", "vddio" },
>> +	.is_hub = false,
>> +};
>> +
>> +static const struct onboard_dev_pdata rockchip_rk1808_data = {
>> +	.reset_us = 25000,
>> +	.num_supplies = 6,
>> +	.supply_names = { "vdd", "vddlog", "vddcpu", "vdd0v8", "vcc1v8", "vccio" },
>> +	.is_hub = false,
>> +};
>> +
>>  /* USB5744 register offset and mask */
>>  #define USB5744_CMD_ATTACH			0xAA
>>  #define USB5744_CMD_ATTACH_LSB			0x56
>> @@ -557,6 +721,13 @@ static void onboard_dev_remove(struct platform_device *pdev)
>>  	onboard_dev_power_off(onboard_dev);
>>  }
>>  
>> +#define ONBOARD_DEV_OF_MATCH(_compat, _data)	\
>> +	{ .compatible = _compat, .data = &_data, },
>> +
>> +static const struct of_device_id onboard_dev_match[] = {
>> +	ONBOARD_DEV_LIST(ONBOARD_DEV_OF_MATCH)
>> +	{}
>> +};
>>  MODULE_DEVICE_TABLE(of, onboard_dev_match);
>>  
>>  static const struct dev_pm_ops __maybe_unused onboard_dev_pm_ops = {
>> diff --git a/drivers/usb/misc/onboard_usb_dev.h b/drivers/usb/misc/onboard_usb_dev.h
>> index ab99bf28649e..797213fa1ab0 100644
>> --- a/drivers/usb/misc/onboard_usb_dev.h
>> +++ b/drivers/usb/misc/onboard_usb_dev.h
>> @@ -6,221 +6,61 @@
>>  #ifndef _USB_MISC_ONBOARD_USB_DEV_H
>>  #define _USB_MISC_ONBOARD_USB_DEV_H
>>  
>> -#define MAX_SUPPLIES 6
>> -
>> -struct onboard_dev_pdata {
>> -	unsigned long reset_us;		/* reset pulse width in us */
>> -	unsigned long power_on_delay_us; /* power on delay in us */
>> -	unsigned int num_supplies;	/* number of supplies */
>> -	const char * const supply_names[MAX_SUPPLIES];
>> -	bool is_hub;
>> -};
>> -
>> -static const struct onboard_dev_pdata microchip_usb424_data = {
>> -	.reset_us = 1,
>> -	.num_supplies = 1,
>> -	.supply_names = { "vdd" },
>> -	.is_hub = true,
>> -};
>> -
>> -static const struct onboard_dev_pdata microchip_usb2514_data = {
>> -	.reset_us = 1,
>> -	.num_supplies = 2,
>> -	.supply_names = { "vdd", "vdda" },
>> -	.is_hub = true,
>> -};
>> -
>> -static const struct onboard_dev_pdata microchip_usb4604_data = {
>> -	.reset_us = 3000,
>> -	.num_supplies = 1,
>> -	.supply_names = { "vdd" },
>> -	.is_hub = true,
>> -};
>> -
>> -static const struct onboard_dev_pdata microchip_usb5744_data = {
>> -	.reset_us = 0,
>> -	.power_on_delay_us = 10000,
>> -	.num_supplies = 2,
>> -	.supply_names = { "vdd", "vdd2" },
>> -	.is_hub = true,
>> -};
>> -
>> -static const struct onboard_dev_pdata parade_ps5511_data = {
>> -	.reset_us = 500,
>> -	.num_supplies = 2,
>> -	.supply_names = { "vddd11", "vdd33"},
>> -	.is_hub = true,
>> -};
>> -
>> -static const struct onboard_dev_pdata realtek_rts5411_data = {
>> -	.reset_us = 0,
>> -	.num_supplies = 1,
>> -	.supply_names = { "vdd" },
>> -	.is_hub = true,
>> -};
>> -
>> -static const struct onboard_dev_pdata realtek_rtl8188etv_data = {
>> -	.reset_us = 0,
>> -	.num_supplies = 1,
>> -	.supply_names = { "vdd" },
>> -	.is_hub = false,
>> -};
>> -
>> -static const struct onboard_dev_pdata asix_ax88179_data = {
>> -	.reset_us = 1000,
>> -	.num_supplies = 1,
>> -	.supply_names = { "vdd" },
>> -	.is_hub = false,
>> -};
>> -
>> -static const struct onboard_dev_pdata prolific_pl2775_data = {
>> -	.reset_us = 1000,
>> -	.num_supplies = 1,
>> -	.supply_names = { "vdd" },
>> -	.is_hub = false,
>> -};
>> -
>> -static const struct onboard_dev_pdata ti_tusb8020b_data = {
>> -	.reset_us = 3000,
>> -	.num_supplies = 1,
>> -	.supply_names = { "vdd" },
>> -	.is_hub = true,
>> -};
>> -
>> -static const struct onboard_dev_pdata usbest_hidtouch_data = {
>> -	.reset_us = 1000,
>> -	.power_on_delay_us = 100000,
>> -	.num_supplies = 1,
>> -	.supply_names = { "vdd" },
>> -	.is_hub = false,
>> -};
>> -
>> -static const struct onboard_dev_pdata bison_intcamera_data = {
>> -	.reset_us = 1000,
>> -	.num_supplies = 1,
>> -	.supply_names = { "vdd" },
>> -	.is_hub = false,
>> -};
>> -
>> -static const struct onboard_dev_pdata corechips_sl6341_data = {
>> -	.reset_us = 10000,
>> -	.num_supplies = 2,
>> -	.supply_names = { "vdd1v1", "vdd3v3" },
>> -	.is_hub = true,
>> -};
>> -
>> -static const struct onboard_dev_pdata cypress_hx3_data = {
>> -	.reset_us = 10000,
>> -	.num_supplies = 2,
>> -	.supply_names = { "vdd", "vdd2" },
>> -	.is_hub = true,
>> -};
>> -
>> -static const struct onboard_dev_pdata genesys_gl850g_data = {
>> -	.reset_us = 3,
>> -	.num_supplies = 1,
>> -	.supply_names = { "vdd" },
>> -	.is_hub = true,
>> -};
>> -
>> -static const struct onboard_dev_pdata genesys_gl852g_data = {
>> -	.reset_us = 50,
>> -	.num_supplies = 1,
>> -	.supply_names = { "vdd" },
>> -	.is_hub = true,
>> -};
>> -
>> -static const struct onboard_dev_pdata genesys_gl3590_data = {
>> -	.reset_us = 50,
>> -	.num_supplies = 2,
>> -	.supply_names = { "vdd", "vdd12" },
>> -	.is_hub = true,
>> -};
>> -
>> -static const struct onboard_dev_pdata usb_a_conn_data = {
>> -	.num_supplies = 1,
>> -	.supply_names = { "vbus" },
>> -};
>> -
>> -static const struct onboard_dev_pdata vialab_vl817_data = {
>> -	.reset_us = 10,
>> -	.num_supplies = 1,
>> -	.supply_names = { "vdd" },
>> -	.is_hub = true,
>> -};
>> -
>> -static const struct onboard_dev_pdata wch_ch334_data = {
>> -	.reset_us = 14000,
>> -	.num_supplies = 2,
>> -	.supply_names = { "vdd33", "v5" },
>> -	.is_hub = true,
>> -};
>> -
>> -static const struct onboard_dev_pdata xmos_xvf3500_data = {
>> -	.reset_us = 1,
>> -	.num_supplies = 2,
>> -	.supply_names = { "vdd", "vddio" },
>> -	.is_hub = false,
>> -};
>> -
>> -static const struct onboard_dev_pdata rockchip_rk1808_data = {
>> -	.reset_us = 25000,
>> -	.num_supplies = 6,
>> -	.supply_names = { "vdd", "vddlog", "vddcpu", "vdd0v8", "vcc1v8", "vccio" },
>> -	.is_hub = false,
>> -};
>> -
>> -static const struct of_device_id onboard_dev_match[] = {
>> -	{ .compatible = "usb-a-connector", .data = &usb_a_conn_data, },
>> -	{ .compatible = "usb424,2412", .data = &microchip_usb424_data, },
>> -	{ .compatible = "usb424,2422", .data = &microchip_usb424_data, },
>> -	{ .compatible = "usb424,2514", .data = &microchip_usb2514_data, },
>> -	{ .compatible = "usb424,2517", .data = &microchip_usb424_data, },
>> -	{ .compatible = "usb424,2744", .data = &microchip_usb5744_data, },
>> -	{ .compatible = "usb424,4604", .data = &microchip_usb4604_data, },
>> -	{ .compatible = "usb424,5744", .data = &microchip_usb5744_data, },
>> -	{ .compatible = "usb451,8025", .data = &ti_tusb8020b_data, },
>> -	{ .compatible = "usb451,8027", .data = &ti_tusb8020b_data, },
>> -	{ .compatible = "usb451,8040", .data = &ti_tusb8020b_data, },
>> -	{ .compatible = "usb451,8041", .data = &ti_tusb8020b_data, },
>> -	{ .compatible = "usb451,8042", .data = &ti_tusb8020b_data, },
>> -	{ .compatible = "usb451,8043", .data = &ti_tusb8020b_data, },
>> -	{ .compatible = "usb451,8140", .data = &ti_tusb8020b_data, },
>> -	{ .compatible = "usb451,8142", .data = &ti_tusb8020b_data, },
>> -	{ .compatible = "usb451,8440", .data = &ti_tusb8020b_data, },
>> -	{ .compatible = "usb451,8442", .data = &ti_tusb8020b_data, },
>> -	{ .compatible = "usb457,817", .data = &usbest_hidtouch_data, },
>> -	{ .compatible = "usb4b4,6504", .data = &cypress_hx3_data, },
>> -	{ .compatible = "usb4b4,6506", .data = &cypress_hx3_data, },
>> -	{ .compatible = "usb4b4,6570", .data = &microchip_usb424_data, },
>> -	{ .compatible = "usb4f2,b354", .data = &bison_intcamera_data, },
>> -	{ .compatible = "usb5e3,608", .data = &genesys_gl850g_data, },
>> -	{ .compatible = "usb5e3,610", .data = &genesys_gl852g_data, },
>> -	{ .compatible = "usb5e3,620", .data = &genesys_gl852g_data, },
>> -	{ .compatible = "usb5e3,625", .data = &genesys_gl3590_data, },
>> -	{ .compatible = "usb5e3,626", .data = &genesys_gl852g_data, },
>> -	{ .compatible = "usb5e3,629", .data = &genesys_gl852g_data, },
>> -	{ .compatible = "usb5e3,630", .data = &genesys_gl852g_data, },
>> -	{ .compatible = "usb67b,2775", .data = &prolific_pl2775_data, },
>> -	{ .compatible = "usbb95,1790", .data = &asix_ax88179_data, },
>> -	{ .compatible = "usbbda,179", .data = &realtek_rtl8188etv_data, },
>> -	{ .compatible = "usbbda,411", .data = &realtek_rts5411_data, },
>> -	{ .compatible = "usbbda,5411", .data = &realtek_rts5411_data, },
>> -	{ .compatible = "usbbda,414", .data = &realtek_rts5411_data, },
>> -	{ .compatible = "usbbda,5414", .data = &realtek_rts5411_data, },
>> -	{ .compatible = "usb1a40,0101", .data = &vialab_vl817_data, },
>> -	{ .compatible = "usb1a86,8091", .data = &wch_ch334_data, },
>> -	{ .compatible = "usb1da0,5511", .data = &parade_ps5511_data, },
>> -	{ .compatible = "usb1da0,55a1", .data = &parade_ps5511_data, },
>> -	{ .compatible = "usb2109,817", .data = &vialab_vl817_data, },
>> -	{ .compatible = "usb2109,2817", .data = &vialab_vl817_data, },
>> -	{ .compatible = "usb20b1,0013", .data = &xmos_xvf3500_data, },
>> -	{ .compatible = "usb2207,1808", .data = &rockchip_rk1808_data, },
>> -	{ .compatible = "usb2207,180a", .data = &rockchip_rk1808_data, },
>> -	{ .compatible = "usb3431,6241", .data = &corechips_sl6341_data, },
>> -	{ .compatible = "usb3431,6341", .data = &corechips_sl6341_data, },
>> -	{ .compatible = "usb5986,1198", .data = &bison_intcamera_data, },
>> -	{}
>> -};
>> +/*
>> + * List of supported onboard USB devices: compatible and its
>> + * struct onboard_dev_pdata. The driver uses both, while the platform device
>> + * creation code in USB core needs only the compatibles, so let each user
>> + * expand the list as needed instead of duplicating all the data.
>> + */
>> +#define ONBOARD_DEV_LIST(entry)						\
>> +	entry("usb-a-connector", usb_a_conn_data)			\
>> +	entry("usb424,2412", microchip_usb424_data)			\
>> +	entry("usb424,2422", microchip_usb424_data)			\
>> +	entry("usb424,2514", microchip_usb2514_data)			\
>> +	entry("usb424,2517", microchip_usb424_data)			\
>> +	entry("usb424,2744", microchip_usb5744_data)			\
>> +	entry("usb424,4604", microchip_usb4604_data)			\
>> +	entry("usb424,5744", microchip_usb5744_data)			\
>> +	entry("usb451,8025", ti_tusb8020b_data)				\
>> +	entry("usb451,8027", ti_tusb8020b_data)				\
>> +	entry("usb451,8040", ti_tusb8020b_data)				\
>> +	entry("usb451,8041", ti_tusb8020b_data)				\
>> +	entry("usb451,8042", ti_tusb8020b_data)				\
>> +	entry("usb451,8043", ti_tusb8020b_data)				\
>> +	entry("usb451,8140", ti_tusb8020b_data)				\
>> +	entry("usb451,8142", ti_tusb8020b_data)				\
>> +	entry("usb451,8440", ti_tusb8020b_data)				\
>> +	entry("usb451,8442", ti_tusb8020b_data)				\
>> +	entry("usb457,817", usbest_hidtouch_data)			\
>> +	entry("usb4b4,6504", cypress_hx3_data)				\
>> +	entry("usb4b4,6506", cypress_hx3_data)				\
>> +	entry("usb4b4,6570", microchip_usb424_data)			\
>> +	entry("usb4f2,b354", bison_intcamera_data)			\
>> +	entry("usb5e3,608", genesys_gl850g_data)			\
>> +	entry("usb5e3,610", genesys_gl852g_data)			\
>> +	entry("usb5e3,620", genesys_gl852g_data)			\
>> +	entry("usb5e3,625", genesys_gl3590_data)			\
>> +	entry("usb5e3,626", genesys_gl852g_data)			\
>> +	entry("usb5e3,629", genesys_gl852g_data)			\
>> +	entry("usb5e3,630", genesys_gl852g_data)			\
>> +	entry("usb67b,2775", prolific_pl2775_data)			\
>> +	entry("usbb95,1790", asix_ax88179_data)				\
>> +	entry("usbbda,179", realtek_rtl8188etv_data)			\
>> +	entry("usbbda,411", realtek_rts5411_data)			\
>> +	entry("usbbda,5411", realtek_rts5411_data)			\
>> +	entry("usbbda,414", realtek_rts5411_data)			\
>> +	entry("usbbda,5414", realtek_rts5411_data)			\
>> +	entry("usb1a40,0101", vialab_vl817_data)			\
>> +	entry("usb1a86,8091", wch_ch334_data)				\
>> +	entry("usb1da0,5511", parade_ps5511_data)			\
>> +	entry("usb1da0,55a1", parade_ps5511_data)			\
>> +	entry("usb2109,817", vialab_vl817_data)				\
>> +	entry("usb2109,2817", vialab_vl817_data)			\
>> +	entry("usb20b1,0013", xmos_xvf3500_data)			\
>> +	entry("usb2207,1808", rockchip_rk1808_data)			\
>> +	entry("usb2207,180a", rockchip_rk1808_data)			\
>> +	entry("usb3431,6241", corechips_sl6341_data)			\
>> +	entry("usb3431,6341", corechips_sl6341_data)			\
>> +	entry("usb5986,1198", bison_intcamera_data)
>>  
>>  #endif /* _USB_MISC_ONBOARD_USB_DEV_H */
>> diff --git a/drivers/usb/misc/onboard_usb_dev_pdevs.c b/drivers/usb/misc/onboard_usb_dev_pdevs.c
>> index cdb6949e18ec..543528a11bdb 100644
>> --- a/drivers/usb/misc/onboard_usb_dev_pdevs.c
>> +++ b/drivers/usb/misc/onboard_usb_dev_pdevs.c
>> @@ -24,9 +24,16 @@ struct pdev_list_entry {
>>  	struct list_head node;
>>  };
>>  
>> +#define ONBOARD_DEV_COMPATIBLE(_compat, _data)	_compat,
>> +
>> +static const char * const onboard_dev_compatibles[] = {
>> +	ONBOARD_DEV_LIST(ONBOARD_DEV_COMPATIBLE)
>> +	NULL
>> +};
>> +
>>  static bool of_is_onboard_usb_dev(struct device_node *np)
>>  {
>> -	return !!of_match_node(onboard_dev_match, np);
>> +	return of_device_compatible_match(np, onboard_dev_compatibles);
>>  }
>>  
>>  /**
>> -- 
>> 2.53.0
>>
>>
> 
> Does not apply, what branch did you make this against?

My bad, this was next and not even a fresh one (next-20261209). I'll
resend rebased on gregkh/usb.git.

Best regards,
Krzysztof
