Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374536;
	b=DVoGKy7niW7UAc7e1urlhQ+d27GP62Nf1C65zMvJ71kLV19vJItz5d3Q04ahr906DSys
	 J/+8eJzraWLqnSMWF4hCAp0ONSsZiKh8gfx2c7zbZKO7G7Woypkz8MrY/iBk+b34hOSUR
	 LW60TK3fdhXMt2/S3e2Vd2MQXPOe0g7FpRMTJd1s7qy1X+NA8kclc528lCsnRzoLP4BOQ
	 911KURb/fu92+3Q09W1MNbSosvJx3qVwn99w4aYy7xMtBWdtEIPhY3EX0Y/5JgUqJ1iG1
	 8MWbCcCVvbKAj+MSriHzIKYWZLBcSkp6MOY3/CNEDjUMoDepckfR9O4uND5xXGJ973w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374536;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=aY7hBVZbGkWl3Fww0usRl25NtLH8flyLKkfkUnpg0S0=;
	b=rKxbs/hfmaFOl5ReMWx0xDqTkMGcwGBItjWZ6xI+Xs4VwYmYmnV+KZEeVq34Ewtwmo7x
	 0EYyihetCNreoJwRVduFxoTuGBWg73TkWO0MIdbDbryZDzuAOtq1Ty90hKJcdZWlpJPXk
	 uviMZUjVFtHkT+wkd9BjtMqSONEabG6Ri4Bl+R+KPdYFd9uimtN20RIoiah/9/InUhe9m
	 jlk1ya+623yKGuUM8cujvtXCXgdOKx+HG3wGLLVCcQNLntFtjW03eYG3JPtxJVNMdIqG0
	 SiOCRHmeOzKfCtyXKr309oCdL6Skk3iuyURMtKeznh4AX8+aHnvR6TG4DUcXJqXlKqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=e4MiMVZ8;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C9CB606A322
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 08:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C9CB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=e4MiMVZ8
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796374526; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=aY7hBVZbGkWl3Fww0usRl25NtLH8flyLKkfkUnpg0S0=;
	b=e4MiMVZ8LM2JVgCdBu3MI/1EPHqF62zvruiV6l3DrBwx43U+/9kYnZqvqI3vFxKQhWvyNK7Tvm3PBFLG0TKJaKbcMgTgsno2QLOdM7R8/tAz6JBHrqXOcRuwho6oCd8tja/QjmS6pV69oDgAGkBfu55ORuQ1XwUeF4Pg9RBjBpc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XGGk4r9_1796374524;
Received: from 30.74.144.139(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGGk4r9_1796374524 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 16:55:25 +0800
Message-ID: <3663acfc-354a-4b45-8b9d-095b0d46e5d7@linux.alibaba.com>
Date: Fri, 4 Dec 2026 16:55:23 +0800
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
Subject: Re: [PATCH v2] mm/huge_memory: check VMA end bounds in insert_pmd()
 and insert_pud()
To: Elkin Cruz <elkin@google.com>, David Hildenbrand <david@kernel.org>,
 Zi Yan <ziy@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, Nico Pache
 <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com
References: <20261202200056.3555477-1-elkin@google.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261202200056.3555477-1-elkin@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/3/26 4:00 AM, Elkin Cruz wrote:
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

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
