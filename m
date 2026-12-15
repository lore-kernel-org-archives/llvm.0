Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797323061;
	b=i+w8XinNmURC4dfUXfjzEV2h553aLt08Y/F7fFd/yxH9uzvGdeA5uJ2B6jsis+UcEWQ8
	 zBsJ384IgKg69w4lpDWbOJWL+CV7MCf7nKAQggzHWa5gkeABVXi2R3tDLrEjtDq/pLh6M
	 pGns+shQEjGwCg14FX2tRV/5XVWqMxkXrpxLp2ify805mi/KqNPKompzA6xWTTJC6hQ7s
	 yYA9P0MMqjgSpBJ+YksVyrfpOfUFnIXWfrwb6pDjjNSGKAfKLUc+wZEnHzDSC7AV5+ZKv
	 1zUg8flRC0Ed0Tck9dZqzBVoAVCdBdM4aQsFo9olwFkMskr+syGB6YsQXj87ctK34eQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323061;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=o15RygGspS2fG529/gjOVUpKjOpSgmwfUcffIxmP9fU=;
	b=CrS0TIWGz/l6BDQh1utdoA0Dsvv90j7FtPPC3Xu7UGw4VadygOdnBiOxbJeobn051TB1
	 ISVPNGvr8U7xWrPuUekuBu4EuFTSZSoirBiHwy5MjCcKGUSDg42PwBwLVlGpIBgQcdW38
	 r1mdDGW25w1xtZ95bGxk8pQX7n5oJFtAU81mdr2vFctbrqob6FtjZTk21pyND6VAXGGfW
	 DgFolV4cKV1potiQxZwnhowteICPeNCIohFvRD3HchXhWpIaPHYM4dKxBLp2qEU9XAifG
	 W9abfjD9Qzz5rSgZD8eKyHNzdxRS85uvGNS3nvRTTu4ZaQmSQ5kf1p1v5201jxaAfXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=G2oL3pdH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.52
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010052.outbound.protection.outlook.com [52.101.69.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C6ED606A329
	for <llvm@lists.linux.dev>; Tue, 15 Dec 2026 08:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C6ED606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=G2oL3pdH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dMPwS7J8Y1n3qwoULi/rmUxY2eZlBg1iU6PPL3gmgC3W8NArJZ25dXZeQJ9F8WXZN9wh3dZlAT5cDBBJUDosdDkQsVTAynohETOvvnzWKHGJTeyH0N29Ash4JeJcbDHmiiRYBBmm7LAPI9b76JKbB9JWGz7T/Eo3pB5hN71etL3O/qpOh9YjvKpl2Nm48THgKGKDK3d73JhnLJq6hEvcsw0EsIDbskojACEWoq2Li4jyf0cSGYKiOtbPMXX9XLQOGtGeLLSSGXNTB5NoB5m1k/R/Asd45UCzzFE3o7FU2y2Z/Oo9tGnu3PaXFXN3amSf7a9fFIVL+qgJ8M7JMMxOHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o15RygGspS2fG529/gjOVUpKjOpSgmwfUcffIxmP9fU=;
 b=jd1AjTV8TwTabkyJPBGAHtAtLluofbWOm23SI13q4UBdg+XX/gqhrHlLf1OUc+JxWGU0LSUHGA3v16AIT9FGCIrFNJQ0EcI07xpaVNQeo7HgIGWvfKu8Tox0qKZvWip/LFIekz4j/YIpblue2Hg0kQnhws0V/BCgS2TrwuQDW+2+F+GufD4rgMQ12n/sdsl56zbi/ur95xFQJ24/rj+ePsuK31f+3ih4EQiHsanMTDTbElYY69ha+oUzevhPy9S7Afm1Qvg6K+66I4OrILsi5E/o++jutE6HMMC5Jd4YzavYKFNPu7kTlCoRpIj2mhtaLo4785au4XYNBZZrOT9kDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o15RygGspS2fG529/gjOVUpKjOpSgmwfUcffIxmP9fU=;
 b=G2oL3pdHcTcj5LrVUIwNxk+NDXnVQ+VNgvg5alKXQpyB/jK0qArsSJlKHUdHRzWJTjIZauRWAFZNRZI2F+KL2dQOldBog/cvUBDqv5CpM25TkIT3iJJRZmFzeDuQiegkUXhQnpNe2ntxKCPbaaMZIyfqvVqJVBXVqjYI/oA6aMQLUXGLhbNrAZeZrNSBEvOTAEQMicyyRFpQpgFTh2dylpq4TyLestIj/5qblKBDf6bF1tTIF3vXFp7ZDoK6loQoVg/iKHCA+5G0cfkRboDqhiY97BUjDVvMkahlJ0QjY6DE0/dsziRwZWcgkExHmLCXGuIckcM8tllbGT/9+3JN1g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by OSKPR04MB11438.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 08:24:18 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 08:24:18 +0000
Date: Tue, 15 Dec 2026 16:21:01 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Elkin Cruz <elkin@google.com>
Cc: Xu Yang <xu.yang_2@nxp.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Peter Chen <peter.chen@kernel.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com
Subject: Re: [PATCH v3 2/2] usb: chipidea: udc: factor out free_req_tds()
 helper
Message-ID: <rjwricxptttryr2rou7ewzkjcpnpmv5wip6u7ovxagb3wzqox5@yjum4j5esue4>
References: <20261214224159.2498481-1-elkin@google.com>
 <20261214224159.2498481-3-elkin@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214224159.2498481-3-elkin@google.com>
X-ClientProxiedBy: FRYP281CA0009.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10::19)
 To PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|OSKPR04MB11438:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6d3153eb-3d3f-4966-a391-b2b4896069a7
request-id: 057c0d28-2a83-4c45-8103-08df5a84cfee
X-MS-Office365-Filtering-Correlation-Id: 057c0d28-2a83-4c45-8103-08df5a84cfee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|23010399003|1800799024|366016|4143699003|11063799006|261009223027099003|261021123027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	2F+xwkrVt48vi74W/XBP5J9jMjC+eMfVAGMc8vyebK6jc5Nz/V3J6W1Ki5sH6C4DbJADqMXYty/aLBEWrnAXlAlFWxrK23aCEbFin5vmow/TV7nwMEYUWB2NjrfmHGSN8AxikzZTvfPJFrhjwTFAF7otZx+Y9xkcpD8Q/AE3w/BvTukB29AByEBdWe9FMNMPqKIw72JypWkZ3SGbL2wJKTK+mkFTBOLqM31wgkk+6IiBwShyK/YH60hwLkIZDR3Qg+egysRbhIPGAquEUkeyYtHtf7wPF1v83F8kneHR/zPrDgpPNlIFG7eJfSrGh4jBqF+mst4hJfkS70LcbS2OLDVzQIf2uURG81TL5nyOYAlSan5UFWoRiURnrICr3oE3eKZCQ2U5n4iYiV/Q3o05XMIZDA5n0Hr0SI8FT3gb7z6KmZwqrhEwIjbezmWvMd5tIQeIG9vQTsYTJ6FSWhli1TbI3iMknwrD2VPhbTc5GuCaGZYdHSLV3A3658ZpkMKq90bZOb1iJBH7RdOyR7F2Dalj124COvKMpqqPYTIdq4UihfmkXxJgyYj8WlboC0trPfv13o9TI8NcHAXQ5C3lQsVR0wbMVv0z3jNBaveZjiG+Jt7sCXQjnhEd1owzsOokLsxIEoaynFhYmBlDXmnfCcBhs8vKgcQsAALqqP9Hqjo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(23010399003)(1800799024)(366016)(4143699003)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?WdQfouJV78K+5/M1YpkxvPTHSSYTL2me0FjBpQDN39l7DCaJAuuLSk5LrHju?=
 =?us-ascii?Q?8zHp23wXz580N9u/YbtvW7SFbfKHP3LOUXbL2wLMtoAcdgvTMM4ZG6vs0nmO?=
 =?us-ascii?Q?tS9L/Fbt46iilpBF2fE3K/Vgv+3SR9qehW1jC/cZ9dpqRToIlDyJ3LDbgXLX?=
 =?us-ascii?Q?v3JoSIhvgjH2pWJTxxPMGAdSGpxlNCKo+v6fLrz8/sRcRrO1ePLYow++0eXd?=
 =?us-ascii?Q?/PrGjF4ybiZ9Hsy0sbqUhAhC/rLyr3NAf+uRPPiR0L8kxhIcdfjCGxeLqZtK?=
 =?us-ascii?Q?WlOycOAra06VN9lHve6IxAj8eE/zFGCtVinmHymYzrcDbrKXyYbqz3xQmOkq?=
 =?us-ascii?Q?c/XqR32plk+D5C5aPUUU62PY5Gwk9ildvLdNk0hLZOn+7QQfV8iTzsdwVkqM?=
 =?us-ascii?Q?SBQqMtmZVpUqeg+MkLWHiWhbdbPwFRQt1gxnEUb82M4MvEhdXkAwH02krSHz?=
 =?us-ascii?Q?KZ89C+zPP5f3M/TAnV0BbOfhC1z0hTnWllxqXuS+hvKZn0S10TmhqzQYoGCD?=
 =?us-ascii?Q?Q7d5o5AHLt+NmMMR5tXN1V+rUrjsz1DlgXSVjXACOU1i5ow/yKq0C2QOOdUR?=
 =?us-ascii?Q?tX0yISXYsiWaVj93rdBwKuslRBRss44uh+qzZn9qGLbG8XTW/3YfxsrWbfwi?=
 =?us-ascii?Q?ithTrs4QMGDnUcBlGH/U9zHPUzONWgRcg2tL4Ycqh5rG1eBzQa3hoIWOu6Sj?=
 =?us-ascii?Q?F6UeaefHW+V/XBlNMmPQ98Ba97NS/JJgs/FjCVZfGUeqmNM9bhGlRSM4QwPz?=
 =?us-ascii?Q?2IQYM1VNF7UvaIyElxEmlwItpIHNK6j73Odl217ZrYBWLFs3KBE5rjESR2xj?=
 =?us-ascii?Q?CyWRNflNzW+803JFyLgVTKbG81JBeSnavSvMO2OQgY++I62Bn9ZiDbgpUKHZ?=
 =?us-ascii?Q?DWS4AkwoqKdo8NBRTcD8UgIzmpfKzXIQ9aco5Ym6zPa8p1fIZ3hb7wcoCXpx?=
 =?us-ascii?Q?YQXHoa+Ap+i35U6hirT1woQIfc7ImqGckiLQ/Cw5Nf2tEq220qQTVyTU+Zpj?=
 =?us-ascii?Q?U56ozqnE4jpvsjFUgIlXLsiuMkd9YJ6R5EVmbMjq+WOzxT/8JL7oQd2IWarg?=
 =?us-ascii?Q?bErJzfV9LKvF8qp6pgO3/MSlnT6pepmXvlCyXWGrxJdadhjzid406HmhxuAW?=
 =?us-ascii?Q?b/00dTsH3kxj+al3fmPSbH+N7NN6QBjnDO6GIDq4q+N+kQMCe1nXDjO4q5KX?=
 =?us-ascii?Q?H5drnAKCZA1J/VwPRjdMHPVrnh0YPjzBeb3DOvTNFO7I8ZT1tLntS8ZxE6EU?=
 =?us-ascii?Q?wm6+NmcQoUAlTOh+kdB0rzonHp/5CLk/lvldqWAIqGzH3OqcsDOrY0boLHM9?=
 =?us-ascii?Q?1XlZTaPew9ZyDLokfczQTJ7Y/7pJIxfvs+QUbqgLVaQnrAvEZQ3AyC8PSL/L?=
 =?us-ascii?Q?ApiBcLuyryV4QLPZovHlSM0hmDyRQCxieZP7Aea0U6Et4X3vWDsFemKqgORA?=
 =?us-ascii?Q?crxFKIC78hdrlG2gkMJBsasjkjwZerggGeexfwe2nt83Mmv3XdET7533MMFX?=
 =?us-ascii?Q?dfzFXVEx8oghlO2ERFK26M5W0yZdBf92gxvS3ggcVyakTZx4/EeEtl8brs8H?=
 =?us-ascii?Q?LnjQy/PsHFVh/QRaJvPzBZ72K+J2uGo9LSgh/Cs3iJI1WJzaAjDVlH0vRf7m?=
 =?us-ascii?Q?0kQatHd5dP5n+BZKt9QZwDBV+e6nxWHG5xT0IgUAwHyCF5uq7JM6JBvajClD?=
 =?us-ascii?Q?Ke6HAE26Dpy409u+pOpo6HYlyrEZOb8gB7nPABSFVK6ORirl6tF91us0ayj1?=
 =?us-ascii?Q?1QWHODCttcn0Y47J8A2wBezLBKcB5V0qAS1iT2CdvyFWzB4XCi4R?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 057c0d28-2a83-4c45-8103-08df5a84cfee
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:24:18.2236
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w0d9gBM7lDhbAyQF2VQ25olSHUe3XObNExr7lt41eV6GEvIUclhHnz/Q1ra1ElDcUdnv2MIIgNP0S8GABHipvYngjYMDa6Sj4kUxHyKx1nnu5cuzC8QRc0DiRd8gamaG
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSKPR04MB11438

On Mon, Dec 14, 2026 at 10:41:59PM +0000, Elkin Cruz wrote:
> _hardware_enqueue(), _ep_nuke(), ep_free_request(), and ep_dequeue() all
> open-code the same list_for_each_entry_safe() loop to free every td_node
> in hwreq->tds via dma_pool_free() and kfree().
> 
> Factor this loop into a shared free_req_tds() helper (using
> list_del_init() and clearing node->ptr consistently) and remove the now
> unused local iterators.
> 
> No functional change intended.
> 
> Suggested-by: Xu Yang <xu.yang_2@oss.nxp.com>
> Signed-off-by: Elkin Cruz <elkin@google.com>

Acked-by: Xu Yang <xu.yang_2@nxp.com>

Thanks,
Xu Yang

> ---
>  drivers/usb/chipidea/udc.c | 42 +++++++++++++++-----------------------
>  1 file changed, 16 insertions(+), 26 deletions(-)
> 
> diff --git a/drivers/usb/chipidea/udc.c b/drivers/usb/chipidea/udc.c
> index a99077434a29..c5f553a28d36 100644
> --- a/drivers/usb/chipidea/udc.c
> +++ b/drivers/usb/chipidea/udc.c
> @@ -669,6 +669,18 @@ static void sglist_do_debounce(struct ci_hw_req *hwreq, bool copy)
>  	sg_free_table(&hwreq->sgt);
>  }
>  
> +static void free_req_tds(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
> +{
> +	struct td_node *node, *tmpnode;
> +
> +	list_for_each_entry_safe(node, tmpnode, &hwreq->tds, td) {
> +		dma_pool_free(hwep->td_pool, node->ptr, node->dma);
> +		list_del_init(&node->td);
> +		node->ptr = NULL;
> +		kfree(node);
> +	}
> +}
> +
>  /**
>   * _hardware_enqueue: configures a request at hardware level
>   * @hwep:   endpoint
> @@ -798,12 +810,7 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
>  	return 0;
>  
>  err_unmap:
> -	list_for_each_entry_safe(firstnode, lastnode, &hwreq->tds, td) {
> -		dma_pool_free(hwep->td_pool, firstnode->ptr, firstnode->dma);
> -		list_del_init(&firstnode->td);
> -		firstnode->ptr = NULL;
> -		kfree(firstnode);
> -	}
> +	free_req_tds(hwep, hwreq);
>  	usb_gadget_unmap_request_by_dev(ci->dev->parent,
>  					&hwreq->req, hwep->dir);
>  err_debounce:
> @@ -935,7 +942,6 @@ static int _ep_nuke(struct ci_hw_ep *hwep)
>  __releases(hwep->lock)
>  __acquires(hwep->lock)
>  {
> -	struct td_node *node, *tmpnode;
>  	if (hwep == NULL)
>  		return -EINVAL;
>  
> @@ -947,12 +953,7 @@ __acquires(hwep->lock)
>  		struct ci_hw_req *hwreq = list_entry(hwep->qh.queue.next,
>  						     struct ci_hw_req, queue);
>  
> -		list_for_each_entry_safe(node, tmpnode, &hwreq->tds, td) {
> -			dma_pool_free(hwep->td_pool, node->ptr, node->dma);
> -			list_del_init(&node->td);
> -			node->ptr = NULL;
> -			kfree(node);
> -		}
> +		free_req_tds(hwep, hwreq);
>  
>  		list_del_init(&hwreq->queue);
>  		hwreq->req.status = -ESHUTDOWN;
> @@ -1689,7 +1690,6 @@ static void ep_free_request(struct usb_ep *ep, struct usb_request *req)
>  {
>  	struct ci_hw_ep  *hwep  = container_of(ep,  struct ci_hw_ep, ep);
>  	struct ci_hw_req *hwreq = container_of(req, struct ci_hw_req, req);
> -	struct td_node *node, *tmpnode;
>  	unsigned long flags;
>  
>  	if (ep == NULL || req == NULL) {
> @@ -1701,12 +1701,7 @@ static void ep_free_request(struct usb_ep *ep, struct usb_request *req)
>  
>  	spin_lock_irqsave(hwep->lock, flags);
>  
> -	list_for_each_entry_safe(node, tmpnode, &hwreq->tds, td) {
> -		dma_pool_free(hwep->td_pool, node->ptr, node->dma);
> -		list_del_init(&node->td);
> -		node->ptr = NULL;
> -		kfree(node);
> -	}
> +	free_req_tds(hwep, hwreq);
>  
>  	kfree(hwreq);
>  
> @@ -1748,7 +1743,6 @@ static int ep_dequeue(struct usb_ep *ep, struct usb_request *req)
>  	struct ci_hw_ep  *hwep  = container_of(ep,  struct ci_hw_ep, ep);
>  	struct ci_hw_req *hwreq = container_of(req, struct ci_hw_req, req);
>  	unsigned long flags;
> -	struct td_node *node, *tmpnode;
>  
>  	if (ep == NULL || req == NULL || hwreq->req.status != -EALREADY ||
>  		hwep->ep.desc == NULL || list_empty(&hwreq->queue) ||
> @@ -1759,11 +1753,7 @@ static int ep_dequeue(struct usb_ep *ep, struct usb_request *req)
>  	if (hwep->ci->gadget.speed != USB_SPEED_UNKNOWN)
>  		hw_ep_flush(hwep->ci, hwep->num, hwep->dir);
>  
> -	list_for_each_entry_safe(node, tmpnode, &hwreq->tds, td) {
> -		dma_pool_free(hwep->td_pool, node->ptr, node->dma);
> -		list_del(&node->td);
> -		kfree(node);
> -	}
> +	free_req_tds(hwep, hwreq);
>  
>  	/* pop request */
>  	list_del_init(&hwreq->queue);
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
