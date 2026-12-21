Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797821248;
	b=wPINnOpjt9vskFb+IrvmxKvxjzATDIyxstLkmm4NbgoIldLL8ndBhgAZZ8qOU+BzsUKt
	 R4ymHvM1jh+U7gt1S/h5xJ/hteFOJVacspDhZaNt96GjA7hmjMDTR1AD3DjzkELekO7wk
	 59pVlSQlchsafla38UYdnSqjvF7ignZ5kNRB7+GD/AySIXwOdYf+X/xycnWSOISrf2PZP
	 O9wM3CmwJrnIL5l4yCLNNfDHDDw4vOvVPw9nE8INs1kzDGimrOs3acMQVHWwKycbhmqCR
	 Di9Ug0xH0AMNDDBQrW49WYu8OpdNkx/drLHsL4cNBQwqle3Gr41cSrOPAA4jxptaCIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821248;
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
	bh=n45lxoku+DowGRgs55FvG3AJuiDrLZmn3zduocEogCI=;
	b=w79bx/EJR39nLrjVjItvfQUgcUA5ko/GADDSrhDvfT1Yj+ASBKvvr4fqc3JMmBgpBl4R
	 eQZbq0ruF4SZy+R+FITcFMIuwVKSGmId0ooJmMLIpqF1J0jaEtelWBdtXlIye1rxZHj7G
	 LPp5691ArHtUD+ldV5IUskZcgqy7Sv7l2wM1gHqPzJDHgTG4HfsBZrqC/ofRdnsM8pnOO
	 cl2z9El/DMn7kiWl0ESCzJ19PHrsyGvEbP+XErHD1aMbR2Ox0gKYlrpoVhRAZbUVhhLfQ
	 UI5LNiX2YxyjnVxx5T7lY3xAZz7tjIwI2nK7pfdEn8uDQFMJWv4cG7h/CNvFkT3nHBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b="fq/e+GXn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.80
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023080.outbound.protection.outlook.com [40.107.44.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09426606A33A
	for <llvm@lists.linux.dev>; Mon, 21 Dec 2026 02:47:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09426606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=fq/e+GXn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yaepJBzXfZ/giMiU8MLIsvgEwdoab3z5vI+z9Kiq3tlPl7GR6OSVTQz/A48zLapC4x1IFhwARFNNdCOKmu3Tjc/tK725rnl/sOEz+v4EdJm9o5z91RjHKUjvttWGwOtU8ePpqP8l86O0VCMcQWGzbcHnn8pTWqWxKhPiCvWlx4w+EUlzfq/FT8wRtEjY9r8twmYh5kzJASn1s4w0UZqx4h5+2dOFWj3qJMWYtcB9HGMXffVRdNmjzQFWeRr6HIZ+r4kR4EGizOS0++ef8+ROCQHCVwuL3Ze0z1OZtMlJXtwHLWlTefsnHv4Vk5Ubwzwn+/djVC6jkq6Xx7dk1YKfEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n45lxoku+DowGRgs55FvG3AJuiDrLZmn3zduocEogCI=;
 b=Whdacwb4wLmRdldsuiZxO+4gTLU27Iop17PxBawBBpfFvs3sw6stVQLbkybsKXRYOUhhzbYbj7LZUQQ5a06bWqi8gnnDVIVd4n/3OL2zk0gQBNVLRxXXnzhS4PkwV7a6BcHz2ibi0lsTYeR3OnsxjfOcPA0lOuLOp/2OLSfPSe0bdt0i2bpU+nZ4x+6ScOqj8trEb4Zax3cH7EEwFVOFZZeAa/G/nE+THs/+aNhFEmtVGhkkTucT4plz55vWfV1pyMFAjfkJ/FWdgtF71w/dWmw+81zAkGfdF9/goqyAeHcW1B8/xeNqRbnvi8TfPEE2GkrL9P4KLmT52kwyH83vFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n45lxoku+DowGRgs55FvG3AJuiDrLZmn3zduocEogCI=;
 b=fq/e+GXnWtxiZrnsovU30Q7dXG+gL50CspEYusXehBf68VHz/drqlGC8t3sqaX6IdtR3IOqbzLay7DgEB+Uc22W1Wl2KZlw6UXS+8WpKnEXGEIFuKMVuP3/W9JQ2UTnr4MJvNlDhmGBr98+rmFJsw/HXlPMQfi5i5a++i+nZEPd6ggxjCUEqkBUkUp6PQ/VE6maFT3KvUUlfr7r1llLKSf/zu+5XR0vFS/9pY5fUegJk9Pnt2AuxkaG3L/CkokM9r3G598ct+c4qN4Ka/Gem7YFlrAoJ68aDh9gbf6hiDfD9ETExwPlICY1Hbl4MCVpyrFmvzAui7nhqxMc7ARexbA==
Received: from TYSPR03MB8627.apcprd03.prod.outlook.com (2603:1096:405:8a::9)
 by SEYPR03MB7507.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 02:47:21 +0000
Received: from TYSPR03MB8627.apcprd03.prod.outlook.com
 ([fe80::bc0e:21e7:ef9e:e77b]) by TYSPR03MB8627.apcprd03.prod.outlook.com
 ([fe80::bc0e:21e7:ef9e:e77b%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 02:47:20 +0000
Message-ID: <7f005aba-52cd-4a91-ac2b-284e3a745fa8@amlogic.com>
Date: Mon, 21 Dec 2026 10:47:17 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] media: amlogic: c3-mipi-adap: clear src_pad on
 error in enable_streams()
To: Elkin Cruz <elkin@google.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev, irogers@google.com
References: <20261216173820.59433-1-elkin@google.com>
 <20261216173820.59433-3-elkin@google.com>
Content-Language: en-US
From: Keke Li <keke.li@amlogic.com>
In-Reply-To: <20261216173820.59433-3-elkin@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: JH0PR03CA0003.apcprd03.prod.outlook.com
 (2603:1096:990:6::10) To TYSPR03MB8627.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: TYSPR03MB8627:EE_|SEYPR03MB7507:EE_
X-MS-PublicTrafficType: Email
client-request-id: 688d60c7-3845-46d2-95ca-fff32b3ab0fb
request-id: 1df4c398-4dc1-4f0b-2ad6-08df5f0cbb85
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|10067099003|261028144727099003|261021121427099003|261022105027099003|261009223027099003|261026140227099003|261026121527099003|261102123227099003|4143699003|11063799006|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	EoQ91NNooztOxMwdEwIAlKr9l68kyfRAk5XokeLqR4aO3lMSU7jC0Jtv+h0sRgm4Zy9wEkcbaktk121QN2OthkRfFjiX8UfZKYI872EBBa5MGhZXbkGlFpuznQgdpUJK1lmf31/qG5JVnLSGbBh3n4c+6p16OTgaaHpr3spMsgsolBaa7ZDhxeRDpQMjXsMvJAgwOpB4IohPuGV80S9lm1n79en+HU6nkqH8VRBhBuZUG0iQsaIB00WYioekBv0gx8XNj8m8tcKRQSREpcXgxFmmY+fg1k9SVyVHrpY52pHMVQ9coKgLwvUT9ln78NODbRjFIWMfzh+1QF+JFtuec1M0uV4MvesbGqJZWcchpkgdWM7zvW0tPWyqXj5fg8i0RSGnvo90AlW/4d2mxapJwz3HS1TF9ZC6E0Du6IH38tK95KW5LFMSjFJFJRoQ6FoF22XK6UsOWsQnPCLwNYcZ6HrN8QnsNb9onLdd3Hbjy+fIIu4yop6H+KPPCo4WZo4+wojrpILjWbJVlP2egfRINWmkRkuF6jEwgwYFN6AvkKngV3PXVaBcW/TvYFPFLWAbCNeHOxkFA87C9+qBiUtbzdZa4G4IeOM2DMAc0nqXypBc77OxCRzPnobzU3qfdeUDVKti12a8NKpN9GXEHIEBRjSKlnr6cqaYS4PUkIZv928=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(10067099003)(261028144727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026140227099003)(261026121527099003)(261102123227099003)(4143699003)(11063799006)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VlFrbmlGNUE1elJDcWhlVXRKMTFFY3NVWDlwU3ZXTndBVlZkaW8rT1NkcHBK?=
 =?utf-8?B?WUEvUlVQd1FYY3hEblJLKy94YS9qbzRVTHhKd0MzWVZ5K1lxNkNFOGtLL2ln?=
 =?utf-8?B?cVN5TTBDRjMyVjVTbTRvMDYrd296MVJPbSt3SzRJL2hrdXQrWGpKV2xNVTRM?=
 =?utf-8?B?d3Vpcmd2eUhSWFFWLzVHYTZqSnFvUTlMeGtYV0NSRXpHd0NGblhLdjdqeWxW?=
 =?utf-8?B?SUVKc3o5ZllaZGNLZFVTY1lEUGZBNlJNVy92eUpOZElMZ1R1ZElSRjlYNFJM?=
 =?utf-8?B?V3ErV1lsTW5xcTQrYlR5UThnZDVSeWZ1Z1lHWjd6a1J4U2hrUDJpVzJVMEc4?=
 =?utf-8?B?aURseG1JTlJPU2UvUGFNelVJeEdwOFNlTEl0TFRUd0wyZkMvZmpkWDc1STd5?=
 =?utf-8?B?TlRBcFJqYU9TTEdraUM5N0l2LzBzMmpzaHRKdU9OTkEyRVFoc2hGMWV2eXRh?=
 =?utf-8?B?Ny96RmlvZHdFQ1ZobEdxTEx3OEhTUFZyQk56dEFGVTBjUWhOR2lFbHkySEhw?=
 =?utf-8?B?cHZkN2N1VDdZYXZpK1Z4MDhrbWd0RkFtcW4xaFI5OFBOenV6VVhram1FUnFk?=
 =?utf-8?B?YzNLcnMwWXF1QnZuQTVITlRUYkkwVWtySFZlcFBKYXBTWkRqTTFpVEFkYkZu?=
 =?utf-8?B?R1RKeWx0ajk4SjhPdWh6eUgrTEJaYWhsb2RWdnB4M2hsRnowRWc5MEl0Umwv?=
 =?utf-8?B?c3JCUUlNcFczZlBIanR4U3VLcFdBL0hsTTliS2ZmTjZGVmVxRmMrbEpKTUVZ?=
 =?utf-8?B?WlB4NUZiM0pkc3lzY1RMR21SR2dXU1RXVlV3WVV1STZSaVoyMFFoT29PQkI2?=
 =?utf-8?B?SGM2ak5obXJ0dWw2RlpSQ3BYNzM1QlI5WG5aSGREanNKYm4yZjl5OE1HUks4?=
 =?utf-8?B?d1Q2OVVTUjdodExXT3RhQ1hxQ3VmNXBqS2x1ejNvVkJieURDZnJvbGxvSXV5?=
 =?utf-8?B?T01VWWNrWTRsaWkzY2c0T3I2aVdMY1VQZHdTMW5udzVRYXY3b1MwYzZFVmdI?=
 =?utf-8?B?azBrYmxvQXpqaUcrdHgxUWNIK0RwTFc0bjVaTlk5QlpnK3lIOFFaSFV3QVk2?=
 =?utf-8?B?Y0VpMEx3OUY0RGQxOW9STE1DUmVXUFRsUUowMjlteWJ6TzlmSU1TUjVONHVt?=
 =?utf-8?B?dFJzVkd1UnVGR0Y4OTBpbm9ram1qbmJFU3EzZlFLWXBtSDVFS29WamtkRGZV?=
 =?utf-8?B?cHNFSUV4ZXJlbTVFVEFQTWQ4R05YeVRMUExOUXF0S2RjeXh1WHd0WFA2YXNM?=
 =?utf-8?B?OTd3UXI0NXo0SWhmOXdYYjZlbjVwVTV6SysvZE10TEhpTTNXeGVJVHZ1MzI2?=
 =?utf-8?B?MitrRjh5anJQUXkwUk0zL1VCZ25McytqSjVnY0g1d3NMTGtreTM5NG9lNVVC?=
 =?utf-8?B?bW04MkZJb1A0eUZ2VER5d2tHcklnbnNHbmwvNVJVV2ovYmVSUHJiYVpGZGFY?=
 =?utf-8?B?UmwrVDZJSytzYTVpazdhVG1FUzhZc0tLdFV3VVdFaVZrYksrK2QxMm92dWcz?=
 =?utf-8?B?Q1ZXSE5LNVZ6a3c1YmxGVk50ekZNQVArSGZKTUI4bzZ1SGxvQmZUSDZ5UHA3?=
 =?utf-8?B?N1RBZ05UejNMWDBkVUZ0dEtVbDVGK2lxSGpVVkhTckpmeVpSVy9qb0hLTDJk?=
 =?utf-8?B?TjZHUEQ5dkJaUjVGUkhiaER6d2JqbnJEU08wUU5CT0x1UHpOb0ZJQ01PMFE0?=
 =?utf-8?B?MDBvQ3BLNVRoc2Z4cXFmRXR4VjlaRGhSWG9KeERHcmxrK3Z1QkhVVENrWW96?=
 =?utf-8?B?M2tSVUNMaklwR0VaZVRLQ092TXY3TmowVzJvc2ZxdnBaS2VwNTl4MURXTnlC?=
 =?utf-8?B?R3RjRDZ1dEQ0elhZOTZzSHpkWWRCUFNFQjRBV0ZLTUZ5clB3VnAvRG0vWTI2?=
 =?utf-8?B?SDBtTklHRmJOS3JYaDM2TGpkcGgyYTlRaDZmMTRrNU0zT1FheXdWSVQrWDF1?=
 =?utf-8?B?Tmt1UFRhYTFKa1NOMForVVJiQytubDdYMk8wSXpONW1vbFdJaFhNQXFWNzBz?=
 =?utf-8?B?QW5BV05TMjA1Ym9ObUlMSUhOdnJlcEd3MStEVUdtSXNyV0ZFOWN5ek41Qm9x?=
 =?utf-8?B?WWN6ckRxVUFzS2JwSXR6Z2kyU2lWNUJIZGorYlQ4V3NudERiNWE1Y3JHQkpV?=
 =?utf-8?B?emRWS05BbUEzN3VxLy9nYTlMSjEwVHB6Tlg0djhKZGxLcVhCd0trNlBYUlhZ?=
 =?utf-8?B?WG9XWWIwNjFBbi9KYytpVFJlK3JjU0pwTUx1emhHN2RVbUQzUysyeFp3Nk45?=
 =?utf-8?B?cm1lZ0RMWnB2aHk2TE1SdDJ0RE91MXgvLzZPR1lQUHloM29VNFNSNURJZnVk?=
 =?utf-8?B?TDVNTHJ0K3hGZzFxcS9QSFBPRmROY0V1R2JnQVFJVXRsL2ZscVBIUT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1df4c398-4dc1-4f0b-2ad6-08df5f0cbb85
X-MS-Exchange-CrossTenant-AuthSource: TYSPR03MB8627.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 02:47:20.5121
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JXjBpI0O1sST8NBTFIbZUw25K95XWUm66kOPukOC4bivIUqZ5KX+cLp+/nzncsLQHpBxBoaNzKXdzyCa9iIuAA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR03MB7507

Hi Elkin,

Thanks.

On 12/17/26 01:38, Elkin Cruz wrote:
> [You don't often get email from elkin@google.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> When media_pad_remote_pad_unique() fails in
> c3_mipi_adap_enable_streams(), adap->src_pad is left holding an
> ERR_PTR() value. Although the V4L2 subdev core currently prevents
> c3_mipi_adap_disable_streams() from running when enable_streams() fails
> on a single-pad subdev, storing an ERR_PTR() in adap->src_pad leaves a
> poisoned pointer in device state where disable_streams() checks
> `if (adap->src_pad)`.
>
> Reset adap->src_pad to NULL before returning -EPIPE as defensive cleanup.
>
> Signed-off-by: Elkin Cruz <elkin@google.com>

Reviewed-by: Keke Li<keke.li@amlogic.com>

> ---
>   drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c | 1 +
>   1 file changed, 1 insertion(+)
>
> diff --git a/drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c b/drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c
> index 1ffb54221b5a..ec8d3e7ef967 100644
> --- a/drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c
> +++ b/drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c
> @@ -450,6 +450,7 @@ static int c3_mipi_adap_enable_streams(struct v4l2_subdev *sd,
>          adap->src_pad = media_pad_remote_pad_unique(sink_pad);
>          if (IS_ERR(adap->src_pad)) {
>                  dev_dbg(adap->dev, "Failed to get source pad for MIPI adap\n");
> +               adap->src_pad = NULL;
>                  return -EPIPE;
>          }
>
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
