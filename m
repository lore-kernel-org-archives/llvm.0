Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.97
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796177884;
	b=SbegRISNEZDSiX73OFcvBre3oc1Kvr6x9VajaBD33tH5fHRX5AcRhC4P7o5XVvSPDPCh
	 6YGdhzvl3Rt6fDJ+xy494wnmA1fBx6Iwr1SbC/oiHtwAF57Q8Hn2J2YVVKesM43a3aml2
	 4Jrd8fwz3sGsxYZs6uyHMrjWMEuY0E1+n++CjC2scRxggCYi5bCBEFZq2jFIW9TluP8HZ
	 iCX6dOPZ2pcfNgrPnrZIsattkRb/locL46SrWVh6/JL5dy/xSS6rbpuRaz+5kqT6Y6KUg
	 QAEtFIPtqoZJ06HF81UJCl34fOj6XNQepadveKbMF1LFYrlsJBJbOgaCUFOV5Z8EK/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177884;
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
	bh=9UoIObrkxbowtsrleZ7bljucRzrehOmJv/wZDrFeSE8=;
	b=4co8o0R5kMg63V9aITCOCfGEJgqFeZ/zvrW20wd9A9sAVLWQ1q1TwOniTaGiZHnBrGZg
	 NOmUUZw0sOkVq8oojBA3LCvgU9U2UERXntkNYPp+s/w1Oj+WZqZv6ZV3huq8my9bmkFSc
	 65jct/pdjSEprC3lllBeusjXRRxav3yLuubcHiPZUtVSA7fhzKjFzYs6PpFID3pZGVjQ2
	 qmGaV4tH1dCNX1ns+guwFt7Aem4rJDeUk92H3VM/qCzeXmEYGEfsMsLEgvTVr8jpmxPxV
	 Sk5x0c3XkxG6ohZc6+FUT29dnTcvDGlJE3hBS9WrpVW33JHyxOhO9giNpC7cS249IFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=OuA6uP8T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.97
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022097.outbound.protection.outlook.com [52.101.126.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B603606A32A
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 02:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B603606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=OuA6uP8T
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yWUujRIxysvcNjvJE2YgoWHW1BCpTWFbCR7nMLrB1+omU+2ZhkbRglRpSVdkq1lt2VXm/gTXDvyyyDEs3e5drokHxHX8YimG850L+kyxmJLF1yoCtTu0OIUpYWjsG5Ms6VhbsbEqziG5R570vATEFvGBDt4u5bVJ8mVlnt0Mi74N4v0QIY23QRzI4vjn4uVfo+sN1x6JGn3R85Q8TMiotacgw0ffdI0j70OEfnHrgUoDT34Mgr48m7CIdxjr0y/11bG9lHdV/Al1YBlw1FkX98ybW5OuNls+U8ldkdCCZcSkNRT5ALV9D/Dr2Avi8RTv3cceBjFr6/04+T1Ldi7iYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9UoIObrkxbowtsrleZ7bljucRzrehOmJv/wZDrFeSE8=;
 b=m5/koePCrXqZr0fI8tvFTrQq5W9FH84Ut0Dlf7Ijx4ZY8qd+DGwQsTqwZ+VURcaf0YghEoYJGOBy/ivx39BaRXyck8q4GykPTmTTTUiJT6JQhsBr11fokTL+OrnD3ZjWQxSXwiyhaFz1ElhKNxm3kzXcML991oOmuz4YhIJmxuxbGmxgR+o2jriCUYYO2t27z6BQxuYruZFsnTt6MeXrKNUHWvqPp3CIur0x5UTmNcZ71/0PbJJDixH1WC+DY3o/8gPltavTtKVDaqPl6NIzkcZo4SQTa8YfGfucPI2jAUwSWGC8vte+e1/lxpAJEeUbP1Jn53WtTcsIdva5JzrMxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9UoIObrkxbowtsrleZ7bljucRzrehOmJv/wZDrFeSE8=;
 b=OuA6uP8TEZyuYhOGg+OgLvJ0/WKq2ubfQ9VNnd9UX8FYSIL8Fx1NEsg9D0tiUuUjy7bLrjOKcU9lhEIX2HRiPm9pAAEMtHYrclZD2hOaRjpf/vqE4wEA7MTAiLmvUE39BShMn0zAmJ+S4mYtpUnMM6CGnd3GDucAs2D438uugyATe03buc3idvJE8bJnmqzVHs0deLfVBc7RrrTmYP0y/Khx0TbIU8QCGlXcZahD8iT+FowHkmJZHhGxHvg6SfbZb9XRfSHogWHnD5pSiXd/0BPBPpu6uxYvs+HR21LlxEEZu6jx6iOtzyl8+VULiJIHST973zrct4FYP+KOZRcaoA==
Received: from SI6PR03MB8611.apcprd03.prod.outlook.com (2603:1096:4:247::8) by
 TYZPR03MB8616.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 2 Dec 2026
 02:17:58 +0000
Received: from SI6PR03MB8611.apcprd03.prod.outlook.com
 ([fe80::c168:6203:172e:2498]) by SI6PR03MB8611.apcprd03.prod.outlook.com
 ([fe80::c168:6203:172e:2498%4]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 02:17:57 +0000
Message-ID: <f1b7eed8-025d-4885-bcc3-9b166c2f1313@amlogic.com>
Date: Wed, 2 Dec 2026 10:17:52 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: amlogic: c3-mipi-csi2: clear csi->src_pad on error
 in enable_streams()
To: Elkin Cruz <elkin@google.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev, irogers@google.com
References: <20261120192432.2873409-1-elkin@google.com>
Content-Language: en-US
From: Keke Li <keke.li@amlogic.com>
In-Reply-To: <20261120192432.2873409-1-elkin@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TP0P295CA0060.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:3::15) To SI6PR03MB8611.apcprd03.prod.outlook.com
 (2603:1096:4:247::8)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SI6PR03MB8611:EE_|TYZPR03MB8616:EE_
X-MS-PublicTrafficType: Email
client-request-id: 061f66bd-53d5-435d-a8aa-e131c361023a
request-id: 05173f81-bee6-4674-b680-08df501a7b25
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	d/wfPpPDdOUBOU6wMgqiC9o6P2gOtSkuPeFZzFyeQLrujh/ih2P1GM+04YytCiP8yuPg7bexw+vI6M5PkzvxwaZa/bqKIcRvczbj9jCLBOzxY5XNoqrlNC9i7JVfEG71Yd8VVl1S+h5K8iZuVW23xXG3heONBkqzXPS/RTrx8n1HGUXQTA7wMMl0xC+jBC2zss4tIyegwvErjLUsnoGgdrKcAKdxqsmUoMxaomGwKp9afayLRLw5fCz6Fc8f7Ptj52Ojfdk3PvD7CLJi6+IA7qTzMZgBI+6lId8AE++CCdHQALee9paUrPfTvJesEcuXi9LOh6WEKHCvLhdaDAhIFCWCnFbZzDwikiPc2CT+V1RVD3nDfsRLJX4Tytb9+gjEhRI5Igd6VGJn2rUWon34VCKLF57T4m14SckB+Nvu0j+2br2TLKippTXu2JJtRHcpY7mw/J0ZTfxII2aI1PGLn+DvrOmRRlNuQRKavGJV4bmcFQ+R9S68P+TeWilxrGgnbQPE+YZ0ofaIZJWNSRCZxicSpbAKzMMNPijFogZLHKEeLHKlfj1JPyW1pTkRw3LPyLPfSkQKLiQoRd5l98V/Kq9N4TYbwm7yQ4Mfer6/AKWb1zJHje8nJQXCW48QJbYxKkZFCNmUZMGaySenZNZ6Wh5U2tzt6Ya7jaNHEciXhCk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006)(5023799004);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WVlwMkxxTUhhbnpyVWhPVUVDRHc2Uks4QzIrTXJrOUNEeVlqMzZ6RkVKMjdn?=
 =?utf-8?B?U1ZrZEhPQzV2R2Y4SUR6bVAvaXBkazAzQitEWUlGZEFZU0gyZi93QTJ4Zkky?=
 =?utf-8?B?R0w1NllqRjZIeHI0K0hUQjVrMUdtRy9JTldvc0pOekF2U3I1SHlWakdRV29B?=
 =?utf-8?B?UW1lQkcxTmhaaHRpS29SWGlZUjRtY0pIRHEwK24wVGxzc3VqbDROeEdVWC9E?=
 =?utf-8?B?Sk9VRVkzWXREdFhjbE5UWXNEeWt3WEk0T3k5Qm9PT2NCYXFjeFBIS05uTkZJ?=
 =?utf-8?B?ZitxV1JaOWRQdGVEVHJYNnB6VjlzZUs2YTJRRTJ2YXIyNDhXdGxSWE9vanJ4?=
 =?utf-8?B?V0Nod04zVlN1QkV0OVNVajNzT3BlSFZJMTNNYTIvS0x5Z1A4OUhrUHh4ekdU?=
 =?utf-8?B?SGtrbDloNVBWTldEMjladk9lVEh3WDVjUzRIUWFFSm55cExKdkZNUG1FcXBJ?=
 =?utf-8?B?SFhSbm8vTkJmblFvTzdST1RwdU5CcFpraWU0aE4xZkt0Vngyc2Znczh1NG9S?=
 =?utf-8?B?c1dTQnY0b2N2TkV0T2pBMG5PaHI5ZW4vK0l0Um9pa3hhRExIUHg3R0w0UTJO?=
 =?utf-8?B?TFIzeXJFQUl6T29nTUhLRitIMGhENTdaZVNBalR3N1doNnpqTndrR2NobWt2?=
 =?utf-8?B?cWw4UDhtZnhIUmUwV1RmM1hDNXBDa2Z1QlkwTVdzUTEyTjZKYVI0N2VHSDFt?=
 =?utf-8?B?aml5amhoM3BvZjhQUnZqd3p3bEtsUVFTQUJmaWR4dVM5N1g0aDNQdUprM05K?=
 =?utf-8?B?SFJaWHViVzBZSjZ3Y0VPK3NSS3lmUmw2OFVXTWpNaUl0OW9JNHh1Q0JSdVpX?=
 =?utf-8?B?ZlQ1bndrTlRyTDF1NmlLeGtBSS9sS0lZQzc3OW41S3BRR2hlMDUwNmt5YnRw?=
 =?utf-8?B?OWZlSWFlT3ZQdEFFTnpQRlBuL2RiMWlyM2xQK2dnYXRlWmMvQ1c3UllScURu?=
 =?utf-8?B?bHdzWmJzUk8vdnlrenNycHJyWjJQSkszbHRTNWx2TVUxbHVyemtTVkREYlhK?=
 =?utf-8?B?d25NbFNvVmF5VVBwQnFYcVJTNVo5WWdjTWZ6bXU3SGdoZEEvSXpVakxIQnBp?=
 =?utf-8?B?OC8xU3hNd2s0TzYxcTQrZU8zaE9tcG02V1kvMVY0SlFxb2ErUnVpZTFwSitw?=
 =?utf-8?B?T0lVdXJZV2tPTU9oYWJJYWZDSG5BbDdPUXgyMmdxOXcrUHBWRFJmNGQ2Ukxx?=
 =?utf-8?B?RVdMNnVBS29XWThXa3NsekpVNnlZeG5abXB2MDNnRXZ3V3lrYkRyR2c1cGtX?=
 =?utf-8?B?RlNVQlBvQkJWdmNlUHM4MDlXMUpSbjd2NFFRVk11dkE4alJ1T2hlTG5TN3JM?=
 =?utf-8?B?MmpFUWNDTUZPd3FvaWw2VktTelJNQVF6dVJ5blR4N1NFeXBxMTZRU3dBSFo5?=
 =?utf-8?B?czdCbGdkTDlzSEpCVVFtN0h6WG9QSmZ0TkM0MEk4UWlwVlVwRHFHVXVEZkpP?=
 =?utf-8?B?OGc2NWE5TTNxN2hmMjI3MTVVZ0sza0FrNndmYndNR1dTSFd0amwrZGFwSWJw?=
 =?utf-8?B?Q1V2QjB4WGF2dmtrTzU1OHNzZG5hdnQvYWZZbWVnVUNBTm1wT2d0RmdRU2ho?=
 =?utf-8?B?WjRuSUF4MmVGWDhUYmZjeUkxV2ZxT2t6M2dsV1pRdURZWXIzaHMxTUl2ZG5k?=
 =?utf-8?B?OHc4eS84UGVZSjArTTFVV1d0ZmFqSTl3NFRVcVJQVk1weEN6cjlJQkxzK3VM?=
 =?utf-8?B?bGxBK1VHTG1FUllpT1QzSnZhQnMrSEw5bnBQQ2hiOFBtQXBZNS9VRHA3VFRD?=
 =?utf-8?B?LzkzSk05ZHFQb1hnYTZNWjRRTjhzMXQ2T0RlVi9tMmk1K0dUOEJ4VXk1Z05R?=
 =?utf-8?B?YThzL2pmR0NFcjZLd2x3aTVoY3owbHpFekNsMmZqRmVnZlBlZ240UHpvR1BF?=
 =?utf-8?B?S3E4US93SVI4TFJKbVdjb25HWXkxMGxvTE1OUHVSY21lNFRla3laaHFVaUdY?=
 =?utf-8?B?WDVGY2RlM2RXUlFNZjNwNUN3TDlHQ09Mc1ROS0ZDNmR5YWo5cnBOaXFPNzlt?=
 =?utf-8?B?MTNnUmlTem1pM0tndC9LRExEMk5VSUdTL3pOdU1NS1J2WXpvYkd2RzVLZnBR?=
 =?utf-8?B?NzJEWTFVeEJUcDN4dGozV0szbXdwY2tGbGxqNHZ5TXJWaTE1dnN1dmZvWFI4?=
 =?utf-8?B?V2VhekVXSWNtcXl4alRoRlR3cjUxS0pMNHcrOUxaSmJHbGtYYzVZRW1MY1pU?=
 =?utf-8?B?MXZLaW9CTVd2eTZyRmpNQkFWVy8rN3F0ZzYrWHZjUlIwQmlmejFjUi9kcXE0?=
 =?utf-8?B?ZnZCcFdMTkFwbGUzTU1pVTA5cHQ2V2dYbzRJdjVvVzBpWFZrc0tDbGc0RCs0?=
 =?utf-8?B?VWw3R0M0ZXJWZld0SGErMWg0UHJOc3B2OU5ySk9GY0RJVTRaQTVFZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05173f81-bee6-4674-b680-08df501a7b25
X-MS-Exchange-CrossTenant-AuthSource: SI6PR03MB8611.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 02:17:57.7451
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BeLqHR7KVf88rdV9Uog5K0wmR7IXIfPAxq0njTqcjmkG4qTB9BGJ3QyyQ+1oz0sFpJuf8pW7tEIVaFOECf7TSw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR03MB8616

Hi Elkin,

Thanks for your patch.

On 11/21/26 03:24, Elkin Cruz wrote:
> [You don't often get email from elkin@google.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> When media_pad_remote_pad_unique() fails in c3_mipi_csi_enable_streams(),
> csi->src_pad is left holding an ERR_PTR() value. Subsequent calls such
> as c3_mipi_csi_disable_streams() can then dereference the poisoned
> struct member.
>
> Reset csi->src_pad to NULL before returning -EPIPE.
>
> Fixes: b63ef604a28d ("media: platform: Add C3 MIPI CSI-2 driver")
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
> I am trying out a new Clang static analysis linter for ERR_PTR/NULL
> handling, and it flagged this code as possibly buggy. The findings were triaged
> and fixed with an AI coding assistant, then checked against linux-next (not
> runtime-tested on hardware).
>
> Thanks,
> Elkin

I think you are right.

Can you help check other device nodes?

Reviewed-by: Keke Li <keke.li@amlogic.com>

>
>   drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c | 1 +
>   1 file changed, 1 insertion(+)
>
> diff --git a/drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c b/drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c
> index b5e59e810e13..c261daef15b3 100644
> --- a/drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c
> +++ b/drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c
> @@ -426,6 +426,7 @@ static int c3_mipi_csi_enable_streams(struct v4l2_subdev *sd,
>          csi->src_pad = media_pad_remote_pad_unique(sink_pad);
>          if (IS_ERR(csi->src_pad)) {
>                  dev_dbg(csi->dev, "Failed to get source pad for MIPI CSI-2\n");
> +               csi->src_pad = NULL;
>                  return -EPIPE;
>          }
>
> --
> 2.56.1.750.gf70dc682cf-goog
>
