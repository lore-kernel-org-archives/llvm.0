Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797821287;
	b=R6e3eMiHcKLWfP4v+JXQxOwk1hr5Vq4E+o22PVBMZXD6RVysrbV0Qz18CsEBZaoA1kIp
	 xDXYkwEolR/J6Y40G4PjwJz+mGsnizOOvwUoTY62XeKUzGslOi9su1aNyrLxifOJ/6Rts
	 DUofwMQelL3/Kq27KEhdVu6SRaeyGCPX2xMNcMAiyAA1AAWR+doWQpejkmE9qHykCTLis
	 UN6aJCk70D5rrOfgllayE9qyfDVQpYBvo0kqDluCdU3e65Cuj3cBC+Ms4ntrLV+kXxi2n
	 axt8wwO3Flam77EHJvyb+7LvKd/lPrBJQtfZBUozoZIYwwgIN1r9pmRslD+cW2s6X8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821287;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=lQyUCxN0eM2z0zgQ7yzVg+rSAsydF8EQpactgSdA+4k=;
	b=J2bcYE3ENf0mMJiNWsoIKeSpVxupXZF7/7+dneRFnSK50hu18yj1aiK8d3Gxvaz6AVWI
	 RfNJRYKliMQdOhwBjV3BzkSgZJmVk/tknLv8tjj+AjqY6eePOXhqnnMZaMvlZgDmZ56Rl
	 Uy7siT0akuEzsOPhh/UKnlJBBH1QIuFg/t9j0tMI3ZBDG/vKRlGZpl30XpuYQw1ZaTrC9
	 QA7NfrMH+wIJ/2DCdJZEP3ZVxvCDsc2GceJOvzO/NGdDjLSJ0ZDtXssx8dv64TMbQesHR
	 lCOky6agUEQ/pmxeIyho3zitYV/HAUyFqtqT1iWCADIU2cLQWh/ohfJfUcBqTQcFqgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=mzXxYv0W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.112
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022112.outbound.protection.outlook.com [40.107.75.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8546606A333
	for <llvm@lists.linux.dev>; Mon, 21 Dec 2026 02:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8546606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=mzXxYv0W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KSLRjKOO9VzNYRnVgHnfhyvXvUIVMgAFaW6SmLIPAVHRY/nmjXVLLtpj5oFPDlO1edX8jQNMLiofT9ZE/rdNcleMNyi77S+m36R95ZHWfRnj7StK5hOmjn6dGgRTsdVEyEIoV1at0QKbncsNeU57f9q7HjdXIgVjoX+CBnt3ZAHqIPydvfwa1861JzbST6ONSg1FPxsT8OuX2OkcxwTqienryGfFke5O2VL+5oRJdOw7aGrcU/JQUOlquI0TEjpcO0UUbwIMSJ2HG3acfuVS1Ye1EAPi3mrbcJxqZ+Vo/gbrYET/gGhAiPv1ro0J41NgCaknaBhpF+bEQrTMFKWV1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lQyUCxN0eM2z0zgQ7yzVg+rSAsydF8EQpactgSdA+4k=;
 b=UGqn7uus6vKuHi7zSfjBWIjVUHrJ4ND5JmGqWKUuCiUZWi5L0Kv9FVjniPWswFECXVMxyPGbhOBOYsbAszdbOt7ZNRd7/JsFxGUOSk3k8ja0b/N1Q8lMDP2nY/CkMliqhaPQhHutqfAE4sYqtKuqJiMKlAcM514rdolCs3cE4KxZ8I44e/SP1d4fHW/Oa/ztKmI5DstgOyjqTSydBOghM6th6tuLZlaTh0Va/4qdq/2ve/eaRy1Rv7NyLtfAlj7jQp5rsniWIW828FKZjwK0ZR9rvMLn2OXmxGZhE9/5u3A0Tk1g6F6j6BM/nXysZ2QCIgVEnTJq+BGsqXMRcfqWnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lQyUCxN0eM2z0zgQ7yzVg+rSAsydF8EQpactgSdA+4k=;
 b=mzXxYv0W0QW8PETYyIhXMDaVgu6HY02M9vaMptPrv/e3dUZJK1a+pandEq30XP6Cp+FzVzi9eGB9OquLdt+PHjl+d5siD9dZDqhbn32hu9+g+D3ruWtt2iswfsvq1P3F0CYMmGvOIlG3e1vTED5k10nellmWv7UHBopcWYvdXOjcnXkCO1tNozCI0Nn7HFD2hglq5fODKPxlxDfYsMpqy3/XCIh5/wR7YF5+46DyqYfWiWuUHWivFFignX20YJVnIJscnuoZCGFex8YCx6HFqhfkNFAP6xEjj4aCF4pWtP0OSdvuSg02S1A/KzNyJevMM/CZqJ6nKGzUeBsP8SqaQg==
Received: from TYSPR03MB8627.apcprd03.prod.outlook.com (2603:1096:405:8a::9)
 by KU2PPFC7FF6638E.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 02:48:02 +0000
Received: from TYSPR03MB8627.apcprd03.prod.outlook.com
 ([fe80::bc0e:21e7:ef9e:e77b]) by TYSPR03MB8627.apcprd03.prod.outlook.com
 ([fe80::bc0e:21e7:ef9e:e77b%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 02:48:02 +0000
Message-ID: <6dc920ee-c2cb-4fca-a418-ced044213c34@amlogic.com>
Date: Mon, 21 Dec 2026 10:47:58 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] media: amlogic: c3-isp-core: clear src_pad and
 disable on error
To: Elkin Cruz <elkin@google.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev, irogers@google.com
References: <20261216173820.59433-1-elkin@google.com>
 <20261216173820.59433-4-elkin@google.com>
Content-Language: en-US
From: Keke Li <keke.li@amlogic.com>
In-Reply-To: <20261216173820.59433-4-elkin@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: JH0PR03CA0006.apcprd03.prod.outlook.com
 (2603:1096:990:6::20) To TYSPR03MB8627.apcprd03.prod.outlook.com
 (2603:1096:405:8a::9)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYSPR03MB8627:EE_|KU2PPFC7FF6638E:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6eae70be-d005-4a2d-9f3d-4b7ce49403a2
request-id: 3945d184-d992-46a7-3abf-08df5f0cd462
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|22082099003|18002099003|10067099003|261009223027099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261026121527099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	TNqHWfWEDhL7TbkHUs/DD58KQf0HQKaKSt19hXZA/UTg5XqU2w7/2Ddl1FZooVJGiCUoTAM4DhvSJEPl5tndl4TFjVQpJu6i+Knu/QMSu2nZteinwRw5Q9AuHmMCxYLAU2LBZEtXcAhtEtE/lwEAINu0i0rK3qsmqDdJ8NPpkPai16ZtqZSXD0S4BGfsQADpf3VlYwtH2xMLkaJMWZ/YuZsC1xnAzKojzkvj1Xe2QA/AROD6gyydxF1oiLWQfX2+HtlmUY5H4v2F2tveGvpbl3YP887C7F6CmjcvXiwQzZASSs7QwFO01epc7gcD3D4i4rWxnBObbtP789CkPbjqhBFGkg1IZmExrhHfU5RM3QeKuMB6QDxlS3556k45FGIGQw6cab/pTuQGDJfnjhT6ublfOeb3WL/Bnn5pLrzDFfrLlW5mNxf0IIPiLhYY8Uioak/I4EZzq0AhNuuhkD9DzC1Vi13UDrREphgJBIr+G2VHvSSTCTOChgE8zuqXTiR7W24gIHaLlRBDFuX6Dj4+XdGelXKzjZXAH2udZyBBQD22QdP4t3Ok49BJ7wtvmaOVPx2rwsxQw6VocHytuCpJtpiQm0CZeN8/eAYzQ7aq+ts0Lk+Gb5txy63caLEc4TotRKm0LNgfi7RBC46lsh0aUB93yy9fTwCeeOOIXoPf+jA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261009223027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026121527099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RGoxQWZsem16S1A4NEFTNFV5TS9JL28vTUxwbjNEUDBuWHNnS2J0blFxbUIw?=
 =?utf-8?B?aGlwbHBRRVQ0Sm00QzVwRlgybVhMVnZTaldPTE9USVpaUDN0R21kRnlIWG5K?=
 =?utf-8?B?ejAzWHZYN05raUxrS1ZvYm9MbXdzMENuZHRFWFUrWHBPM21oL0VVUVRxSE5m?=
 =?utf-8?B?MS9CT2h5dWlzWmFlejJkbmFYOE5EanRxei9QNXg1RHBDc2lFT1ZrY1pnRU92?=
 =?utf-8?B?bnhvQWdQR3Z6NEtjMFVDTEladzZGeUtHTUlCdTZTbWl2MUQybi9PanFnN0hq?=
 =?utf-8?B?ZWN2RlptUm9BK2dzL0Z0aVBUTENsVHNZdE9LcWJFY2tZSnFSbUx0YXlYblF3?=
 =?utf-8?B?am9FTlZzL1ZzQTNKVVhSajFFaGp6TlhLcTVvRUR0UWV4Z1JNc0kydzc2dlpv?=
 =?utf-8?B?czVvNzJsVGVXUmlHdXFsVHd6WjJzWUtaREk4RG5md1lVTjhGWWFOcDYzZnhF?=
 =?utf-8?B?RytueU5wd2s5T0RiaTE4RkxkTW9yUEV6ZlYzWFZRVTgwQmlCQVVKenBYS2FM?=
 =?utf-8?B?NFhxWFdhTG1FUXN6dmxxU1dCZ3NFMmJYOERMSnJFWXRZNUlGK1pwMUNuUXZP?=
 =?utf-8?B?THcxRWxCMGNlMDc1SEZLRWdJajVlQzFlQS9lMStrTml5eTVGRFQyQUo1UnJN?=
 =?utf-8?B?VU5SYmZ3MCttWlE4Q2ZHaG1ZaHppRnQ2U2cxM0wxUWd3OC9DWW0wVC9CNTQz?=
 =?utf-8?B?MWJGYVlSN3AxTUo3aGpES2JyS2IrUjdRa2ZnQXExeHU5MFB2cWFIK3Z1RkhZ?=
 =?utf-8?B?WXdGWXptTEVUZS9SQ2hFa0hPQzRLN1hURUtBdS9tL2Y3MXNoYzllSHRSV29s?=
 =?utf-8?B?ejdoMVRKTVV6Nit0ZjRTWm9tTFpZMlI5cHo1QzBycGM3NVdEV01iSk9ORWgz?=
 =?utf-8?B?VzFoZWEwWmI3T3N6QVhaV1lXREhFVlFab3p1Y0x6blh0cm52N21kM3VBSXlT?=
 =?utf-8?B?N3dQWnRQVkRzMnZPZ3lVNFg2b0NwTTkrbk5BT2RDaDZubXppeGNLTjI0NTV2?=
 =?utf-8?B?NjUvZEVqOGxkcFRPS0VhY1RWQnkraHpRclNWWmtkSmJycUZXWndPdkdVeVNB?=
 =?utf-8?B?bEFFVXNBaVc1cVRYT1RiY2dpZGljVHZYUHNnejhXQzR1MDFnalNBS3FiUWE3?=
 =?utf-8?B?S1RzQ1NicHZxL1U5MEd0Uk9UQktRdFJFUWxjc05FaFJXejQza2ZETWtNcFZw?=
 =?utf-8?B?bTFUc3U0QnZsRm9XdWVZNkpidVNVaE9RYzNjZFVsUkd6a2NuTC9icXNGUXUw?=
 =?utf-8?B?UlJtQjlDbCs4eStabWYxdys3MkI5NXpicmJWSzRWRmI5QzlkdWpsSHRlVWVi?=
 =?utf-8?B?enNVSlhlakk1RklzKzFrMElvaTZFR2x4UHhNSmJDS0UrTkdQVjk2K1phU0gv?=
 =?utf-8?B?ZnIwWnJLVW03SWZXSENHK0JXTHV0eDYvSVh2YXYya1B1VzRMOFViVXVsYkFU?=
 =?utf-8?B?SDBXaTBLUHJXRkVGMmlwaFVmQkNHQWt6bGxTQ2o5dW54akVycnhNN3ROQUV1?=
 =?utf-8?B?dGh0K21lekZvSjNCZWJXUHFnU0ZTM0xyUmVEcDZpREF0NmVHcTRYK0JIZmRM?=
 =?utf-8?B?TXRMdGM4NUVQTm56Nzk0ck9KS3B2MUJzY0ViQk1IbHh4ZFFBUjZyQ1czK1kz?=
 =?utf-8?B?VFduaFN2NXZ4UW1tZzhhVG1odktoOFFDVWJMdFV5cWc0RTBabkJtTVdveVl5?=
 =?utf-8?B?SzRzSTRLODQvTHVmM21mZ0I4SktZbDd0TGx4eTZ3d2FScFlUY09GTFNpY2E0?=
 =?utf-8?B?blpnaEszZnFEOVZ4K0tsa0ZGWHNpS2FYY0hBRStEOEJJRGg3NGVRT2xIRy9D?=
 =?utf-8?B?bldsaElldy9xYU5pV0tBYUlvVmduN1Via3VxR3pwWVBIOFlEMm1hbmpmUnda?=
 =?utf-8?B?YnIwajdGenByVStJUTZTTHhZaU1TSm0zWmNoZkNRbW1pU2MwMzJZNnFWeXRB?=
 =?utf-8?B?QVNiOGd2RDF1eGhvVi9uWm9zSDlnQndlODNsOTZpNGV4WUlLK2JxbGkxZWFM?=
 =?utf-8?B?Rlc0eFNJNkh1Zk1wU2RtakVjVjRpL3l0Y29wOE0rZitUS2xnV0NCcVhmMVo4?=
 =?utf-8?B?TEgxQXE5aHVEemlzRWZmS3dEVVJvWm9ieDBuTlBRRnVQZlRuK1FCVzc5WjB0?=
 =?utf-8?B?SkozL1E3WUpmaEtWcjhXeDJBaXM4ZFlqYXhpVDM0WnFyM04zSHJZSzFia2hO?=
 =?utf-8?B?NWMwOFB2MlhLK2loS2t3NGh1dGVxckp3c25Uc1loSVQweFdxK3BNWVZwanZh?=
 =?utf-8?B?TzRkcnlFOHBycG5aQmJMQVQzQW8vRXhTd3Y4ZlI3aUhhbThYN3d2dE1xRVV4?=
 =?utf-8?B?dGV0djZPajJFcUgzb0k4L2ZNWTVIdlg5V3pyenZ3SGZFNHl0VjVKdz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3945d184-d992-46a7-3abf-08df5f0cd462
X-MS-Exchange-CrossTenant-AuthSource: TYSPR03MB8627.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 02:48:01.9766
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xPsLePcGyrvL+iqvWNxchEUXV912EGl6saJkjZO2UrchOYGOXpYye3nsUL56BreDZQgA/WNqHOcuHd3RsA2xqQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KU2PPFC7FF6638E

Hi Elkin,

Thanks.

On 12/17/26 01:38, Elkin Cruz wrote:
> [You don't often get email from elkin@google.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> In c3_isp_core_enable_streams(), c3_isp_core_enable(core->isp) is called
> before media_pad_remote_pad_unique(). If media_pad_remote_pad_unique()
> fails, core->src_pad is left holding an ERR_PTR() value and the ISP core
> remains enabled.
>
> Because c3-isp-core drives multiple video source pads gated by
> pipe.start_count, starting a first capture node can succeed early while
> starting the last enabled node fails in media_pad_remote_pad_unique().
> When the first node later stops streaming, c3_isp_core_disable_streams()
> sees `if (core->src_pad)` evaluate true and dereferences the ERR_PTR().
>
> Reset core->src_pad to NULL and call c3_isp_core_disable(core->isp)
> before returning -EPIPE.
>
> Fixes: fb2e135208f3 ("media: platform: Add C3 ISP driver")
> Signed-off-by: Elkin Cruz <elkin@google.com>


Reviewed-by: Keke Li<keke.li@amlogic.com>


> ---
>   drivers/media/platform/amlogic/c3/isp/c3-isp-core.c | 2 ++
>   1 file changed, 2 insertions(+)
>
> diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-core.c b/drivers/media/platform/amlogic/c3/isp/c3-isp-core.c
> index 553c808f8f3b..e38525958b29 100644
> --- a/drivers/media/platform/amlogic/c3/isp/c3-isp-core.c
> +++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-core.c
> @@ -320,6 +320,8 @@ static int c3_isp_core_enable_streams(struct v4l2_subdev *sd,
>          if (IS_ERR(core->src_pad)) {
>                  dev_dbg(core->isp->dev,
>                          "Failed to get source pad for ISP core\n");
> +               core->src_pad = NULL;
> +               c3_isp_core_disable(core->isp);
>                  return -EPIPE;
>          }
>
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
