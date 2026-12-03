Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796277863;
	b=phXqUVISkAbQ1J7ja8pjFnt50bcg1VFjl6gabfPxpiy4rYg6mw8+tjkmdalg3Zh8XfZ6
	 5o1H13fQqNgmOEgTN2gT2a+dfv63i5pPmEp/rTRtClnwALyuKiYaV9PTRL2BfSzxxP/Hd
	 0mBDv9InJE3XV/3TpGtkH+vOzXERCpSpOUFLo0tgjgmoP/UjfKgd+O2feRpjgtHnxNxRQ
	 qgqqRFxRetRNkgllPpr7D1kfyEoI3TRAEOPTTk7oTQriNncIPMdxGDRjVtAJ48ha7jaCQ
	 u+Ias0cqGyaUws6BAl6Tj8GK9VVFqNcFcScSEnIXz3j0Icpp4A4Yoecyre7RlywWUFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277863;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JRQeo2fAnVKdgy4mq9CFsx+mJy+QLFPYXJdMY12tn1Q=;
	b=rTGYJ04htU1kwamACrFjHPRoewvmbLxxx1Q88FmLcvMY7cnSBoLpyr3hssbS2HmA7hjj
	 ZxeVHvXbci9S9EQJGqaGgycFjwf0bEjQU1oooFGHWtdJ03SMopdhLdILCDrzr4cxYY9Co
	 LUiOG4vYeM+obI5bSvIpOW8AY7X3XuHxtsaKx0dIgBlxoMexw/yOFEEc0K0QTl9gS1FdP
	 w3Cnyx2tIbxe7DrGW5IoYOIv3EndDQQyYl7C8gdyBWPu0sWQigx8qxHrrQtCQwbrcOqQX
	 NKGvgn+gZKFhA2lOOBZfiRU9SE7/Bh7Uigrx2llved1s8BOQlgr0FY3XNqXZiWl3gZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRh0lTOt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79AC5606A32C
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 06:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRh0lTOt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DB6B1F00919
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 06:04:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796277863;
	bh=JRQeo2fAnVKdgy4mq9CFsx+mJy+QLFPYXJdMY12tn1Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LRh0lTOtQIwgfczyNwec+xht6cby8+b0ri2oB38airt4MtqeX/MgUeC3NJPEFCpEx
	 0yoxjD+HY431AYYEEweQ8HDOhmV7gdm/0A29qJTkbLG9+j95YKb0XjuzixXRRM2nE0
	 YAzht0VHYhsksuXWfco50th+mbVLO9EihglYLzqOVv5c60pXWspBvrLWgooYqx0aRS
	 uOgPRj/sWqgZJXn8jGP5qAmfmL9rIVhY12s5MSlRmZsc7fg6BeQjqiVz0b0E8iFAlQ
	 IyHcttSvTRBxSRoN+ZXudHt11dYJh5o4N+zAkDb8vllemrxzkH7yuz6ngadG19NMMQ
	 i5618HvHyukng==
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94999a08973so1265961885a.0
        for <llvm@lists.linux.dev>; Wed, 02 Dec 2026 22:04:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHxs9DYGD0dZ35HjXA3iwdp0F22lIcH/RAlD3EugVeOLFaGoQ6YfVbJ+FRWVGCEsFTfFVVF@lists.linux.dev
X-Gm-Message-State: APuU4Z8R0Rqra+yQl89eJOr3Av13k+JQZKuZlz3zTUYrP+v3yG2cXOcq
	m0xRPRPFtu+SBpITpF/QIsEtqexVNbtoDq1IiluX1E8xV3H8UJMSLuMEh9K1W6/nLEg6O7PUbGl
	DKg9Dec0S50VmIJXTyob1YZu7ij6+t08=
X-Received: by 2002:a05:6214:84cf:b0:91c:74be:97ad with SMTP id
 6a1803df08f44-92134aa5b46mr712046166d6.44.1796277862448; Wed, 02 Dec 2026
 22:04:22 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202200056.3555477-1-elkin@google.com>
In-Reply-To: <20261202200056.3555477-1-elkin@google.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 3 Dec 2026 14:04:10 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4ykOo5KK0zHffUrRgXryOk3an3R8rA_ZKque4yqOOjs4Q@mail.gmail.com>
X-Gm-Features: Aa3M54rkGnrSQeI0ka5_mrah6n6NYs5rNbi3sTpLjlthcSHgJeXNFanOKQvPr9Y
Message-ID: <CAGsJ_4ykOo5KK0zHffUrRgXryOk3an3R8rA_ZKque4yqOOjs4Q@mail.gmail.com>
Subject: Re: [PATCH v2] mm/huge_memory: check VMA end bounds in insert_pmd()
 and insert_pud()
To: Elkin Cruz <elkin@google.com>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:01=E2=80=AFAM Elkin Cruz <elkin@google.com> wrote:
>
> insert_pmd() and insert_pud() currently check only that addr lies within
> [vma->vm_start, vma->vm_end), without verifying that the full PMD or PUD
> mapping fits below vma->vm_end.
>
> All current in-tree callers already validate VMA end alignment/bounds,
> so no existing user triggers this. Harden both helpers defensively by
> requiring addr + HPAGE_PMD_SIZE <=3D vma->vm_end in insert_pmd() and
> addr + HPAGE_PUD_SIZE <=3D vma->vm_end in insert_pud().
>
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---

Reviewed-by: Barry Song <baohua@kernel.org>
