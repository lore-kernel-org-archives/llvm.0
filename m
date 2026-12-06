Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569762;
	b=QdRpiyzQiFkpMgLYqsz/adv8qf3TeYesDUDtGZKGRkVLMbByAg2w9UYaBPFg2NDs2Ri8
	 tl3hlAWXETbwU0zf3ySwrI7mUQUN5Ww3Lzo8KFCDhb9EhqYoRkffq3zITVTQDWvE4BScx
	 sErN03fNhNBIs0RwSYm0djJGl7cKpfukv74R3aSWcl6Hg5LCAqv5zagFildCMZwFMUCjQ
	 5I8yex6iOM7oHxM7QhVk2SblO58jsFSyNiLrkAXMeDHxNr+KinUEYZgcH7bk2eLyfyRxw
	 US6Dui6ZeKcnsSXkK+rLWK9v8bk+yrRwHroVlTru04qS7KcjF7/NbTRXbYMoPMgPpIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569762;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=kvMsdi0BmKRuyW7CGU1RKHo2qYuZEEQAtTtTl+myujg=;
	b=jY874JGC1DkhDaG7XNfDgQ1QovkNfJ1nfS9J7LLGVZPNoNl/zQnUwKwmXFoMkFOKBLlw
	 HFXlPRWTsANPo7At7t6lIk81RXTWNkMNpsNurt41ZFRd7K/mKjoOPmqCnm5d/sm15EHCR
	 AgZnXU/IIs/idrul4OuYq7UK4Ze8leajoWpxNZy4Vq3zoznab+NAnBb9Xm4gC7gaSpNnS
	 ez/tJ2xLHjB7zWq83WZysTyQNVpWm9uTibDLqkFulv8kLHSgGD3REBwv2tgtAZ9niWKER
	 VCcFTDU5u8Qa8ST6Zb1PYzYT0CTiNuIlo+wouFsTS7+h+RhAyxGOP1ig4y98wnALGgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=owd6aIB4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E2F606A31F;
	Sun,  6 Dec 2026 15:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=owd6aIB4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB5CC1F0092B;
	Sun,  6 Dec 2026 15:09:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796569761;
	bh=kvMsdi0BmKRuyW7CGU1RKHo2qYuZEEQAtTtTl+myujg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=owd6aIB41A+qbWr7OSF+hGhdr6mfaBeaQkoGRjVePXAKTrtidb7dQTSKV6cXzRP4R
	 I+kKq66a87cJ687bqs1c3fEPUVtrHHML/ICqErdsAi5zvi9XGgh7c6FKM5Vj+YbQaQ
	 nVk2CVHmAZJ5xYN4mZWVbQGAmE4/sEiggJiimk9ThgwKlh9RUyxvmOLFDlmAtHq5b3
	 0fd96JQ9gFvIWdMGnyk/3sluIcmQQlY+m4Dn7Ay4mn7Hy/m5+K5PBwt427qZlBoNjm
	 kAUgAneYqLaeIRIXLTiL/wX52NhiN1wfmuc8TBwuniQk2K0fWkz/V+Ii8mpTfxU/h5
	 1e1ch5gAnk9/A==
From: David Hildenbrand <david@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Elkin Cruz <elkin@google.com>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, linux-mm@kvack.org, 
 Lorenzo Stoakes <ljs@kernel.org>, linux-kernel@vger.kernel.org, 
 llvm@lists.linux.dev, irogers@google.com, Hui Su <sh_def@163.com>, 
 rppt@kernel.org, vbabka@kernel.org, Balbir Singh <balbirs@nvidia.com>, 
 Rakie Kim <rakie.kim@sk.com>
In-Reply-To: <20261204192912.513546-1-elkin@google.com>
References: <20261204192912.513546-1-elkin@google.com>
Subject: Re: [PATCH v5] mm/migrate_device: consolidate compound folio
 handling
Message-Id: <179656975667.5594.15673210597384779745.b4-ty@b4>
Date: Sun, 06 Dec 2026 16:09:16 +0100
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0

On Fri, 04 Dec 2026 19:29:12 +0000, Elkin Cruz wrote:
> Commit dc41e961a269 ("mm/migrate_device: avoid out-of-bounds writes for
> compound folios") added handling for compound folios that do not fit in
> the remaining PFN array.
> 
> migrate_device_range() and migrate_device_pfns() duplicate the logic for
> locking device PFNs, encoding compound folios, and handling this boundary
> condition.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: mempolicy-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm/migrate_device: consolidate compound folio handling
      https://git.kernel.org/mm/core/c/9a109b22

-- 
Cheers,

David

