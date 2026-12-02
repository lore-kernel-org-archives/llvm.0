Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242188;
	b=CdanjqLXgZbqhHu0qbJlzgWEHbplKv7SwvvBG/iqjQMmqSuVa1dMvMW8sOXD4SqTo2QQ
	 MpxZjWuTkVhImG9Ub2RL5PsLDjCTDP+iSts0VMW/S53yk4bOVQAG5Wic30O2zfCLSE0gz
	 uSuvaf9gu72hIbC31ECeD/vEwzub1s+b7XW91736UlBWAZIIfufqPqU0nkxSY2SKpEglq
	 Jcam5HFCwg5X3KwjB2ZSU9d/f99ujyaFZ5p4H9/cLcbXQWu2gz+UmfGdm0txPAOT8Lgz8
	 gz2skh/R7NchmNCsL2i/TC9X2cRZ6xoN0Rne2cxRh5vIZamuc1teFdOIKzJ/22jPBXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242188;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 X-MS-Reactions:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	bh=eY7kY+GWmgQg2CzzPXtToP+8ve+n0sowee5SHBHbQdo=;
	b=0AfAPfcdrol/aKbUO881/vqxf0Ti85l8uUIHVtxds9HI65mFNywnu143h5nG4Qf47PjZ
	 IaW6pQt5+00WlljFUKZ23+tw6ocbZ07l/fzkw1nWRlboSuHeFa6FzoF37A0wCGCTv474X
	 qYifegQLn26EDeS3/aRz/7tFmRen+bCQHcX8vSD3gO7SMzXnUjia9miADWO+1bu0/lBJW
	 2SU7JSoZNmpqyTIWIQ4eqH+Nlue42KEwp+yE4LP7gL3aw/dt5kqe+Gm0lfF2EI1w+cF9b
	 SHMXM8OP4F04ieuOVtPrtLsbcZMHumEat+9VGf4bn1pk8gb2fQi+AhmmbVYGOfpY6Ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ljA3XvKm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.56
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013056.outbound.protection.outlook.com [40.93.201.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA59606A332
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 20:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CA59606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ljA3XvKm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tEaB9cQ1pdIC1NBbkkjqzksJmP+kgez7TldXOBoadSEzIZH+tburNdBj+mrkJvK5SDzhy1B5nVRsNr+eUfsYvj3V7DD1kaNn+UOOenK8hmEidl9lUCsC6R835zAvENMnjUZj0W8L3AwjNgHpV3mrUDGhXr4GfnnMlLaJx3fuwrAY/WBqr9sHeXDP2L2yGb5U4QRNzYoTGMl278CI1XPBYFXlgbQek6G7IQ4heIJpFa6QPtAXqrr4JunHA8aQ2JtQYNHiU+0+YV0CFsXmXywtBJe3v6fjIP9Mvj47ot5HzBrmzo2RDq+4RjjJSOVjxUEUXwgyUQzYIIXujfG+OF3oew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eY7kY+GWmgQg2CzzPXtToP+8ve+n0sowee5SHBHbQdo=;
 b=lobD7zzwnlabD9PNAlxSI4pg0hIgJvQdC5vMu6PAHRsJvCi1tURu/xPfoGTSBj9IjxHO5+BOhfdsTr31fjDug7a1P2kMdfT2WC44QQvfBovBTsdVL0N2q5gGXJPMN3NpSm/WYkescrR7lhFyixwPOHOLyK2loA95SOL+rKSM+1e7HxBfPQkNQs4D/PD0jFssas+9So6vRDuboVfbL7rtKzHcBjgey7L5tijo3yBTakpBFDTtgQr/Lf4tdGHEqUkrjidpJmegoOyVwUsc95gVODWtB5gFvdYTr8//+ul7Fo2VPUddNHcCRorj1n6n1DcdB8kB3RhtatGK9SkdUsnjHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eY7kY+GWmgQg2CzzPXtToP+8ve+n0sowee5SHBHbQdo=;
 b=ljA3XvKmzWi6se/Ig26OZUXl9u4uYcxulJCSLAq48lHDsfEmV+sBoBRaYNBt8iCUXiNvb5aXQo12cp6a36w7Zso1LPYC1X8SL0Xe5bf2tjsuNdla/bzS2HjF+41/q/pYBRvnwvqNdNcwm+13nO7b6CrgdAeSb5EdHUh5nBIhRMD2jTQL2tmSyXNDm3a0NEtBxe+Sf5tJbInSiRlbBWfa3ak2IGfzaj+E9weVcj3NHlrPrHTaGBcFwOS6y7Pl2vafFTasyXXR37RmdJ+8WBq3zANKDaF6abqN6gyJxij1D532vSbRs/R/BRtohtJBqKIQiFOfSr5u0RcX955AVyyVFQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DM4PR12MB8450.namprd12.prod.outlook.com (2603:10b6:8:188::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 20:09:31 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 20:09:31 +0000
From: Zi Yan <ziy@nvidia.com>
To: Elkin Cruz <elkin@google.com>
Cc: David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
 irogers@google.com
Subject: Re: [PATCH v2] mm/huge_memory: check VMA end bounds in insert_pmd()
 and insert_pud()
Date: Wed, 02 Dec 2026 15:09:30 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <6EB93B6F-6B9A-49FF-BCEA-306BA516A37F@nvidia.com>
In-Reply-To: <20261202200056.3555477-1-elkin@google.com>
References: <20261202200056.3555477-1-elkin@google.com>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR06CA0017.namprd06.prod.outlook.com
 (2603:10b6:208:23d::22) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DM4PR12MB8450:EE_
X-MS-Office365-Filtering-Correlation-Id: e9544703-9d2a-4305-57c2-08df50b02d70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|22082099003|18002099003|6133799003|261021121427099003|261021123027099003|261102123227099003|11063799006|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	UqFd4oqwzdMARh2xzF8lIgCOT4CbG6vx1H3qmN7QKX1/v8mj4rrrngALA7NT5F1JSaP/WwwMOIhzXuRJQNff+PzmF/FTMM9/kJHv//KOXM75nYAKpRha9Tm7IOQDnT0CRVFjKmDJ4B7TyMcr0oYKMD6UxLXP7WH8CUdwZp8drXPrPuK0tJbFldc6qlcGKajBduDBi6Y9V2qhd9/qv9zgP5DM5QLtlRlNprLoFOD9HP8YorwbBDgfzohaCy63TVdHForF2c6oBsDwlW/JwZtdx2zSWZ7NFq21t51ykW73pCuctl86Y+kfReRgbF5eTmnEb5iBj/L57gkWmGnt9PpU+vrXY6zzzOTH4lpM5lTe9rnqF8W0S7R0TLhaZbL/oPoPfusr6NmIzzkm1M29Sw+1aIxuoWrtckzEUbi/RVIXHK6Q4aMb9TN+p5Hfnf714Hfl8N4wd/6yyojijgYYR5c1CQ3jsRM3HA/pUZHOyKZyBg6ycrQ7CUb2rHQQ+DKQHGtwJ2DH2HV2nbVvTgtWaf8s8PE9JBGGHh/Adv+GJpd8f/CouQ9crTnEk420zWpqhdbqiBTrYOsUaFbOrYmJE7owsUs+FvO+qW2PALllNJIQTWy5rIBmE4VuRv0onnoikq9heCIKIpdkY1wZ+07UdRWA59K2mbY12e9bBKLBy+CKPSM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(22082099003)(18002099003)(6133799003)(261021121427099003)(261021123027099003)(261102123227099003)(11063799006)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Jbft3nOXyTZ41NC5NDXX9+W7mTCSN7Vv0SzT1OzvROjUAuCKiDSlsF31Llcg?=
 =?us-ascii?Q?vbVTONLk452Leis89zCpiJcqO7s3AIGsaS6SUpk0qbsY8VtmaZjweGNt9SGp?=
 =?us-ascii?Q?SdBSfiMLXfwlhio6pPefnPYPifcmUXRx/xcvgxlyxSMJhveWyola+3kv6D6D?=
 =?us-ascii?Q?daGMfHl2aPiIeobDhnoo6oKbyrFZ4ZeLVDHR0Sersu/9yiJaqN1GXkqDF4dr?=
 =?us-ascii?Q?z1eA+oW3l2L2u69qXcbz3ozPOJ5ofZFLDHovMvBqCgJP4Om/GHhz3FSir+5O?=
 =?us-ascii?Q?vq3PlGaS+xia7UZBXzLzrgc/g/+hcfJGf2pvCsfVXMTYcGrtCKHe3DsVCJ6o?=
 =?us-ascii?Q?BpWWUFtd+hiCzPHk6LSLqlacHd2TXuxYONqUioMrdJa7Yk19rEFZY/wnY6up?=
 =?us-ascii?Q?ggLV6hp7/YpwWX9xKAR7CuactRGznZ35g6UlTTmPhJT7atTGYcXuY+5FxGdN?=
 =?us-ascii?Q?hLPLg5PaY3TdCOjATVVlIMxd8gc0stbwWPiQJEtMXlYTWyY4sJCl6rwpRcfc?=
 =?us-ascii?Q?uSXJaRcNCinREZWEu5sCN6uvxc/DPQFBsNisLzvx3kKV2L0zog3+amfLxb7L?=
 =?us-ascii?Q?TzxBNHGl2xvTSgoT7Cpsb/7btTUbpLxWv7SGkjWtQq6xw85PXyf6AvfbThst?=
 =?us-ascii?Q?6vSd3WCd/sBchg89286QbbAheBqJuiwGEZw0khIf2EsRHpSCImDdQo5u2X7G?=
 =?us-ascii?Q?aUtE+MYL4vofaV1d5S3uy8Iv/qTT78NtEQQYu1CAN+kisBGyJh/bAdpgGQoY?=
 =?us-ascii?Q?mOWU8VRQh4Vot7Oq+AWXiKvE9bJjcRxtYKhnr72GJCbo6HjewJUaMFjWrA0g?=
 =?us-ascii?Q?s3i7ERQUovNB21j5X4VccF1lbWHzvfD5rTfWjc6oDVjccmXwcOi+PvM1l0Ws?=
 =?us-ascii?Q?/kVPh/NeqRgwPGvcdJfeQ5dZcl71Ju3lhqxJUXSXw1AESlQP+u9BHGWazLo8?=
 =?us-ascii?Q?AShuwzjacIK/fFnADxRm5gNdcPlCaewlvBArPhAWZzrRrzwknx7xN+oFEPgh?=
 =?us-ascii?Q?zUrHG/L1r2G/4rh+aDyPmjcEEX3Sh4HYVbUGPG21SVjSQIcPnK/6XMZ5qJzm?=
 =?us-ascii?Q?8H0+OZ0dYtkoqE9Usk6jzHMaOtZXsfhqLbaN0JTCygH8JhCm0zrRX4Zdduf3?=
 =?us-ascii?Q?s1OpOLlGV9yN68yEWQJmIywpUVxbAy313n1WENSj8ddzwMMg0uPG1hv6b4hu?=
 =?us-ascii?Q?W+fe6wOkjDa59203NVNDW/EuV3HSANh8Z+Gvs3ZnDjN9/RteDsWa8PL+f60r?=
 =?us-ascii?Q?+elONOzRJMR1sekrCb91Jz8j/dtNjNhxisRT7xAhwAryssuhsMT/FKqZqIIU?=
 =?us-ascii?Q?952KGOHNRyq0nsBN+N5oMByYEr1fqWyYQF0BIx7SlHNpsLBKT0Zf3eoI42tq?=
 =?us-ascii?Q?AGUcXDbbE7gzUpUiCRHRiD4dlOjZg2tv4rpl4drw2LqPMaHR1yd8/Pt7RIiO?=
 =?us-ascii?Q?8JIQhbxDbZuUvzc17GrGUp0cwAwIpiq9ujkIgLJhu8NOIR6O+7MbuqEhkfNu?=
 =?us-ascii?Q?86oc9id6oYmGwew3ndnZTFJJ5mZfSsFMK+k/1rwbxS4kHqHQWWJJUX2jiLAR?=
 =?us-ascii?Q?u9AitD9iy71WDJFsyCy8C4pMdt1CR2LuifDUw8FeZYQgKj8jUnzzsgSNKcNb?=
 =?us-ascii?Q?tP158IpP9AcQHEPE6Giu6B3VFibEBMQ2oIc8HDgcM6m9qwaSnnA7gD5E9ekI?=
 =?us-ascii?Q?ObKt+1KJQj561zKWnXtc4DWU6v0N+1yvpBwhWZfVx1zgvE2NNkxr0G+eApBy?=
 =?us-ascii?Q?YHjH8yGrjA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e9544703-9d2a-4305-57c2-08df50b02d70
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:09:31.7580
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c3IxnqNEKPUsH7SBK2gKSTpFcIXaPBgoy4waB/rT+GkRhcRZU7njSD9r2x6TRRe4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB8450

On 2 Dec 2026, at 15:00, Elkin Cruz wrote:

> insert_pmd() and insert_pud() currently check only that addr lies within
> [vma->vm_start, vma->vm_end), without verifying that the full PMD or PUD
> mapping fits below vma->vm_end.
>
> All current in-tree callers already validate VMA end alignment/bounds,
> so no existing user triggers this. Harden both helpers defensively by
> requiring addr + HPAGE_PMD_SIZE <= vma->vm_end in insert_pmd() and
> addr + HPAGE_PUD_SIZE <= vma->vm_end in insert_pud().
>
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
>
> Changes in v2:
> - Simplify checks to addr + HPAGE_{PMD,PUD}_SIZE > vma->vm_end
>   (per David Hildenbrand).
>
> v1: https://lore.kernel.org/r/20261125221911.1425213-1-elkin@google.com
>
> This came up from a new Clang static analysis check for kernel bug
> classes. The fix is entirely a hardenning change :).
>
> Thanks,
> Elkin
>
>  mm/huge_memory.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
LGTM.

Reviewed-by: Zi Yan <ziy@nvidia.com>


Best Regards,
Yan, Zi
