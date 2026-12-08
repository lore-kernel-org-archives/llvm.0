Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752501;
	b=t72cxaaRtEE+loiO/E9p3x/gDLLs58eH4dfiFLCcv/sGwDHzJ2EbNnLZ9fc+KB36Pypi
	 XjBvhkSydO7G9NI9Pp2USDClEeK0+56a5kIsI4fcrFHFLYnEJ3f5ArTZBvOSWqlOmBi03
	 PlWVCi5t6tEQrrfd8IGnuHe2e/oDBJlAHkfxQLuiCjhEKt8e191qTOZO857UCdUZ4KLTA
	 Y3LFY0Rv5GkcTjbrzYzbSzynqOOdzNj1YilTBjs7bGq6okoz/1MW9QZI+7+6AA5VHCo5r
	 Tc/EU0zKxzonJxX3JiXqLA1nyGDv+NTaHpjd3Q+aQSV8fo7M8AKGQqyT0fH6ZKfHhOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752501;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+5eubRXxDsO+oh3FkrQiV8VYHnjruJV6RS7NcGELhxk=;
	b=V3lEM0/kfEsp/AQwaqT80L1QjuGzGHD+BmbjWVYLscNEw48SNn0t5xmxqmj0q0bx1mpv
	 mshcg60tTOfW6Ug6+q4fcYusqtOTPZefPX5LNGwJVVEapspHuOWe0QiSubJhZWGG1iakx
	 vfgkbijsPQlAM1oDZj9VqTASD+lDH+eB3+CTs8E7BJ2g4sDeQYtg44dpcIX8viF0Bf1By
	 Y+ms/ioTrjWtuvuL/Rveo5MGuHq/DF0ZFd7xQoEFiHGizC6D8GXbMruPE851LycRzdplM
	 5w1nx24oJHFVrf/4oCjtDZVfay3d5Fnr9JKAyJ8DTk78Iwb7ORNuWbjY3ydiGhQ7aHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCFepsSU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2E4606A32D
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 17:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCFepsSU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAEC81F0092B;
	Tue,  8 Dec 2026 17:54:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752501;
	bh=+5eubRXxDsO+oh3FkrQiV8VYHnjruJV6RS7NcGELhxk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dCFepsSUPKLobuNLpVCcgZ83dOrlnbu41ODk5aebSXpiLZoQULP3/TiRy+hKteSrc
	 C0mZl4Wzi52EsDOzNyCxCAjCC95/o1u6+oBKnqb9Tg2x3/bhtKcYiHhQeMKWU2KM8E
	 CdfkNeh2ZOhymmDV6hsqPmoPUnLg/430TVwCLAsu/CSNZRmTgLL+onF/E3LpFAt0/u
	 yigDtJ0HdMiDoxVUiSHb80VB6plz9LwxtrTsZIBzYR0czQ2FW67Z8kNwlsPK3+T8cN
	 jbzatm3tAIU66piyLya+EN9XyJxhxOIpI9AclU0MsfswV1APCdgdnO4EhyCfkGpNW/
	 qpmjZ+Ns0XpEA==
Date: Tue, 8 Dec 2026 17:54:54 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Nick Desaulniers <ndesaulniers@google.com>
Cc: David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
	Andrii Nakryiko <andrii.nakryiko@gmail.com>
Subject: Re: [PATCH 1/2] mm/vma: fix mk_vma_flags() failing to constant-fold
Message-ID: <axhEHcYdmyoaUDS9@gremlin>
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
 <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
 <CAKwvOd=4jkM46z+=xG2g8XRjq+au3eUuyX-__2hvRsqBOK5bXw@mail.gmail.com>
 <axfPeEoRWCmwMRpN@gremlin>
 <CAKwvOdnSdkdMS9+V3h8KVoe-9XeUWiuo2Kii6x_tPxu2Z+xJ0g@mail.gmail.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAKwvOdnSdkdMS9+V3h8KVoe-9XeUWiuo2Kii6x_tPxu2Z+xJ0g@mail.gmail.com>

On Tue, Dec 08, 2026 at 09:28:59AM -0800, Nick Desaulniers wrote:
> > This does fix that, and I don't think it's really worth adding additional
> > complexity here just to optimise an unusual runtime edge case.
>
> I'm talking about x86 arch___set_bit().  If there a further callers of
> that, likely their constant folding is getting pessimized.

Right OK, yeah, sure.

I think that's a follow-up though, I want to address the proximate issue here
without having to modify the broader framework as I expect there's more to it
there than this and I really have absolutely no time for it :)

--
Cheers, Lorenzo
