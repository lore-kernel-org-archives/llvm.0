Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.72.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511647;
	b=gdQHwshFL1uyZtXxk4MJOWLIBbvj9pj4k3/acsy+b96bZjghyOzpM7WILlO/nIkB83qL
	 SH8TvET6Rvx9ppdOo64bhSA5qZjnDeKb6BzByNF9sc8Wfo9RoK047XX+jAjm7qL4GLIw8
	 vHaxn5TWO+QiomHdM66k5I2Rkm4pRJTGwX8j0G6HkNWb3eCHqubZW7yYDq1x/gAHUJdTJ
	 T/ib37cUI9apNZLJ7g7nzOmxkxTSGN9K5KJ/a2Ra7bwSxqLl2Hqsjqp4OD4EW35nVC0f9
	 VNKzlRVSMAHViJ0MNvPTFZOrspj2nbcypg2bPMnM78eYyyKsvUOzXM+z8FJjEr9aFiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511647;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:MIME-Version:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:X-Sender:
	 X-Originating-IP:X-Webmail-UserID:Content-Type:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=c7gtCrm/Ooo5rq0MueXgrGoF+IkcJQFZ1h9NGk6+lNg=;
	b=YOUHHc8eXC5wjeSKmqvho2/mdOL565g+w8hIcNhsBKZAUwEVz411Xdf9wOS65kOfFiCc
	 RFQ7IquxZhCQ1QA3Bd8IdkMyz6QyIue/CK7kQ84xQyosLX+hCsoZEw35D3VAwGeWXAADi
	 uvSqolKFsmx9TUIkFo2vjTp/UOtZ+vqi0IBU+rtwe+CMR1teuFvGQ7+njf0glnyUexPLW
	 1JU/wrwNCNZ9wJZs7dr1KOPN+rt3fGfp7cu+FSmLZBXImlQpP4hjFRM9q/RGuImHsfyfv
	 tnAXq0v7YdEYqcibSg+2Qy5zBbXF1fJbLdTIMJszvdKWoVWPCIWu+3aZ7Vtg8AxNjPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gniadek.dev;
	spf=pass smtp.mailfrom=gniadek.dev;
	dkim=pass header.d=gniadek.dev header.i=@gniadek.dev header.a=rsa-sha256 header.s=ovhmo4746718-selector1 header.b=XNwQ4GWy;
	arc=none smtp.remote-ip=46.105.72.216
Received: from 16.mo581.mail-out.ovh.net (16.mo581.mail-out.ovh.net [46.105.72.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C88606A31D
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 12:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6C88606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gniadek.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gniadek.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gniadek.dev header.i=@gniadek.dev header.a=rsa-sha256 header.s=ovhmo4746718-selector1 header.b=XNwQ4GWy
Received: from director3.ghost.mail-out.ovh.net (unknown [10.110.43.45])
	by mo581.mail-out.ovh.net (Postfix) with ESMTP id 4jqrCV2683z60HR
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 12:47:18 +0000 (UTC)
Received: from ghost-submission-7d56dd4568-nx759 (unknown [10.110.37.128])
	by director3.ghost.mail-out.ovh.net (Postfix) with ESMTPS id E6A49C0339;
	Thu, 17 Dec 2026 12:47:15 +0000 (UTC)
Received: from gniadek.dev ([37.59.142.114])
	by ghost-submission-7d56dd4568-nx759 with ESMTPSA
	id wrpQM9PZI2s+uAQAD5RMMg
	(envelope-from <michal@gniadek.dev>); Thu, 17 Dec 2026 12:47:15 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-114S0087822e068-3446-44ff-a305-24c69604b636,
                    9149018CC8E10552BC7E377B32C3B89411D48172) smtp.auth=michal@gniadek.dev
X-OVh-ClientIp:51.77.4.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:47:15 +0100
From: =?UTF-8?Q?Micha=C5=82_Gniadek?= <michal@gniadek.dev>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Suren Baghdasaryan
 <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato
 <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor
 <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill
 Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, Andrew
 Morton <akpm@linux-foundation.org>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org, linux-riscv@lists.infradead.org, llvm@lists.linux.dev,
 Andrii Nakryiko <andrii.nakryiko@gmail.com>
Subject: Re: [PATCH 0/2] mm/vma: ensure VMA flag operations are
 constant-folded
In-Reply-To: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
Message-ID: <4d2d0859f3a9305f7548c945d21fbb68@gniadek.dev>
X-Sender: michal@gniadek.dev
X-Webmail-UserID: michal@gniadek.dev
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 15696733552780610576
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGFHFKfaJ31RD91UOHCSGXvzk5jRBAh1XyW4Gzj2mD5avd24Dj/KYsPkY/lIVndxCr9RT9NJ4LNDbRCyKPnzU1tAvf621N4kElSbHwFoOAegGt237sgKr0eGgeofPvjithVmJFDiDsSE5QbQ0V5FynX+aHuf62RMY5y34rf27ZC184lii1RQ8+HyHzzvxpKJOnl8+AWEiiSCFU7NsTY8T5dQ2HcLpafRyBQWElWBqLcapUuSbrANTqVC5QD5NTt57RjvSVpz9b4jymmXL6yd4lssaLGEUeDfna7YYe+qJTi3Q4xCax9n9b4iBTENMSmBXJRz2dWGPV9aVY2eNwtQMH1K1tyHau5ATIJowQuGlHDGGDmXsjl+gdvbtOzbEbUUXBcuytj602dQLjnBgsd24teNJrCBCX5TLPQ0Ooi0jEKuSws1IdU2aF/aDnfBIm22mlyH9CDrtbS+28r7IIfScBOjRueo4IlrkB6N7USyFSTH5SM3S2BD7kWYht+vuwBinlu2SIUqfFemULThs5EhRh73dOVlMyaI4ZbHcYlHYYBiiRFvnsnNJftMZ5Ki2P/1pZqY/bnSICcmMTJgm6gwHyj2f4FDYMAQTdd3jfPkwm31+hntUgrBoS9zPHTtT8VSb/SlOIMnmzUJbKmAAhsTlm2qsw+crBVabUqv82FqY+c/w
DKIM-Signature: a=rsa-sha256; bh=c7gtCrm/Ooo5rq0MueXgrGoF+IkcJQFZ1h9NGk6+lNg=;
 c=relaxed/relaxed; d=gniadek.dev; h=From; s=ovhmo4746718-selector1;
 t=1797511638; v=1;
 b=XNwQ4GWyJSBFRtBNTdiOdvHMOIbog/1/gPMfHyEoku0u9jpkXMO0Ob2BOsVXhGKpJ+tnAFZS
 X5j1MnwGbOZqca5QgSC9tUsXIrySu5zvGETFe69YGEKwHBCIzYUmt8mqT6pptF+tHo04gyWnEmW
 I+O5AmKoToTN14CESdJLQW19NPq+1ODe6mdv+iwh00gB8MlqC4OvMoTs4AIq2/nVG7OS/O1tdyP
 R9W5uPB5TucmOdRsB8XeRtzfo6OMnEc/PY+QOdbHtyYgcJX+bsJzrrXyq+Iu1H4SvKA/gtjeWvR
 bEVDTfLWdKBOTpPo5GECzRLFNp63QncuxxodfgZCjSQ7Q==

Hi Lorenzo,

> Patch 1 has a Fixes tag but intentionally no Cc: stable - the generated
> code is larger and slower than intended but is correct, and there is no
> measured user-visible impact, so this does not meet the bar for stable.

There is a measurable impact on fork() of large processes: it is about 45%
slower on 7.3 and 7.4-rc7 than on 7.2, and this series fixes it. Would you
be OK with it going to 7.4.y once it is in mainline, and to 7.3.y if that
is still supported by then? I have backports tested on 7.4-rc7 and 7.3.9.

I noticed it with Redis, which forks to write its snapshots and is blocked
while the page tables are copied.

Median fork() time for 1 GiB of anonymous memory in 4K folios, using
David's benchmark [1]:

                          time      vs 7.2.12
  7.2.12                  14.2 ms
  7.3.9                   20.9 ms     +47%
  7.3.9 + patch 1         17.7 ms     +25%
  7.3.9 + both patches    14.4 ms      +2%
  7.4-rc7                 20.7 ms     +46%
  7.4-rc7 + both patches  13.0 ms      -8%

Built with GCC 14.2, timed in a KVM guest on a Ryzen laptop.

AI (Claude) was used to find the cause, prepare the backports and run
these tests.

[1] https://gitlab.com/davidhildenbrand/scratchspace/-/blob/main/pte-mapped-folio-benchmarks.c
    (pte-mapped-folio-benchmarks 0 fork 20)

Thanks,
Michał
