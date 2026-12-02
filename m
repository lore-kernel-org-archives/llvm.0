Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796176391;
	b=U9990AbsYQ7M4ct5K9pCltFqKWsc/Ji6R3W2zdDZDHVrkzO3H3Y26NAdtwH+n3J6PFnt
	 3HKmAx40X2THeZcP4/zoaC6AUCrdWIdA6SECOFdrzuDHGObLZwHk0n0W2x+3d0z29yB/Q
	 Ki3QoEx9Jc12QRzkwxCccTnUyZzWq+CPVtCLTP+uoG6M/r1y9X7k1CY5i71WUzTKZz9mQ
	 ixKIN7ibsPZgI7nwFlQWE+qO48p7oCrDM5N2xr4i01YHae2OAUfwQjFRWgk40FwX07MeV
	 HoIiSTNJ5wzK2TFgBmskvdSpj380AameobCWkdZUPc2Y7P7pJB3QRgYjKXHQmtQ7Zpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hXPAu1aRMQSOgKBERseBWjubY41H2OEnmOVkOzBi0eU=;
	b=QISRvcLa+Wfg2jzYiSMs/C8zpwfDJSYluBvwpQiR6gsMr7ZhbTEsiNQLreV84YtPYZAC
	 JcqAncuSlmNWWj3XNsk0fuOcej7K1altrm/P6SLmh4Pfc1sWSdiDzhMOy4E27tX1XSj3H
	 lMp6d/4mq78x0oZ+yk9kmVDpo5XAke4jDBtht73kC0rJa21AhsfS9lUmHA5XZ/DUH+ugK
	 jvgx7g+lDEOLxd3u0WNzdpi6iF4+DKhhhqrJf7TA1wF21bxkqJLuvFT3WdDVdnwREHNGy
	 GLDs6AY7XQS8oM+fFhvcUGMP+UzmO4eDWUQiYkmuAzNybRcMP65QW9WA7MsOM2ioo5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hNA6Bytp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546B0606A32F
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 01:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 546B0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hNA6Bytp
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-9906a5410f5so9991110241.0
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 17:53:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796176390; cv=none;
        d=google.com; s=arc-20260327;
        b=X6s30aOBSgHhEGK3XlsDfCmLBGchONmAUX9TZwXexEME6EEWG2SYFctwfoWA4pogVO
         SGj8o4ufszQj4dtX8DJ3cyRXXu0mCZFBBFO8Eq2eEkXugiQGKSj3UAT86ajZhQXYDwbm
         vg0L1xAKK7FDQNkoZUlC8UF+SfE/MNb4prjuOhj8DLORTuSoZ0kJ3AwybRO77P/QIv8t
         q5NvZNivh2Y7z1ly7NSZwS9JXRbczNCKIX5MuYUlLMC5UiG9fT7kgN7iKNNc+5B0PtmV
         q6E3fa9rNpAGn7kahkOygmF721sVjWzjRYfWJWVMVULkdBNruyKzbFY1tEgFQWFij3x2
         lWqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hXPAu1aRMQSOgKBERseBWjubY41H2OEnmOVkOzBi0eU=;
        fh=U3MIl4jxQVjJy8vn4MHlpUOLUtPjOUI/b/NWZKgR40A=;
        b=PH6lGgNXBBkWv889vGV8/f8bkmXdeCvxAg/YWFGwr4wjKetCv5DNKxDKcinxGUbuQs
         L7eHcG4U4qVAYO3j0xhhvrSUiGR4SU51eqizNDdo1NU2ybroxoVgzvNOu8EhQEOJodiu
         bMpEFwXcDgQS6z5QVjZH8m9X007gsIUxhA0qSVr2fAhsv44gifGkR9p2z9ZzwFW0o++1
         gtOsr2zgsfwxB3UKY59AsnF278inwlhGXaMrVz7ne6NOw2p7JYjoCL+woTk7uSG69RUE
         chdtY8VntHL0CBbBLemVSr5HLR4eK8/kJbyDkM6lSz6jYQyeEbkBbBPCtd6kByr73s9H
         hnQw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796176390; x=1796781190; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hXPAu1aRMQSOgKBERseBWjubY41H2OEnmOVkOzBi0eU=;
        b=hNA6Bytp1yw7tvjMDa7HJPbdyLnFM9n/YjRDe59/UysjJX5DMyAnxJ9ytrsny92sRV
         sJWvF9zYcf52Y0GRkK8bWtAn4dJxvt6ogD+QlG63mjtiKw85xW/rqA6qljnDPCaDC2zN
         RbmmrCwkwXiAqhzGozJPPSmWRaqUsfO6CaXRFvZWBxUZznHYq8icismcgI7f/bLcCD6T
         j6JrkxESOiMfIwzuQpJ6n9QgNABI/fREMUc3/oIEiy1WEggMPLklpxnfXOASXbMNAkiX
         OlLx9pAIA9C0u1zUpoxtD1UXPGU7MVPwaNKTFrKQL/hOc0JJFQ5oYp1WR06kjIQoP91X
         NeEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176390; x=1796781190;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hXPAu1aRMQSOgKBERseBWjubY41H2OEnmOVkOzBi0eU=;
        b=KHHLD9MEVRA9MmIn/u7SOA4GHPIyyXlrJfH4m4yCWhZebL2BiO1+9SZMr3N2YTnATr
         ZxPnA0CXnedEunxs11c9H9wCFL6IzuEp4brebvkpk9c16D0/HnRgNL7hxUCXMNClcnwq
         vyryt5HHF7HF6z8Jv1GHss4MfYnKgsr2MGkg4C/Y1YrKE7m29pTJo3uUSXr4B2KIHt42
         VV6kGJFU1AVg51f7zfv/L/ToKjSL8apU5TQ1hPZ2IgM1uFWklKwKxFOa8tapRMBmCP/R
         8gDzM5cuS3rjd/TJpwuepT/8xm8YyEE9RvKzvwrNGg5qIr4h8gliCYK+ak8uJBvJG7A/
         0eYw==
X-Forwarded-Encrypted: i=1; AL+hErG/F4egLVsh3QhNyEeK+jJhdxcu3VU8//PwaU26Ny1HHXHi8abVX/Ky1KOX1rKVW8XnrTvM@lists.linux.dev
X-Gm-Message-State: APuU4Z/BodV4m5tyrqKP8jEDnur4HlYl7+hSQkHGUtmVh1Y004punAfn
	FSX4/s0tMWHXo2z0ZVzG4+wVtZZHGbkL4SUphqyVCPHSL/rvhxS90FR8InCgw192Sgfeg++YWj4
	SKBy/YD9ixqt7L48u9/QxdTVDSepONewrKtL1SIIQ
X-Gm-Gg: AZFdTZf63hM9cF0K0Jvqfps55/ZlvisdScpFi46ihcY1ccas7Y36GKXFIh4D54xffKF
	8XY6clhV9JCYYfrKzZEmytnlem3NWBz24b48UyhN+Fno3ngmRuEdfhaF5LAQfS5YSphiIVjuZDE
	vINPW+mIEjZYR0V199tFWEvumNk4rDBfA04ZHbHWq4ThBd5fKXHasfyjoJ9+T9iMeQ5ZGaHqaUo
	iCWD1s6XhWhYh3fQBgm2nj8j7n0i0U9Cm4tIQj5dJAKlQGgN/txGVppXobNgZQTlv6rS4rEUWcz
	UCVXa5j2hc5UGh5H439065Ts+znCMMN698EGTdp7oyMJRib8A6bTp/V/ZbZiHkIrwyC68xPW5IX
	3PxtlmRqrPlmE1Mx3UDykCANjnc8HfWtEe8sSAJogr20b5uRdm+3WObbalN8TNLqocPpsxk1EhM
	dd73uS04ZrUh8i
X-Received: by 2002:a05:6102:c09:b0:7cb:91a5:7cb1 with SMTP id
 ada2fe7eead31-7d6dba425f9mr20886400137.39.1796176389733; Tue, 01 Dec 2026
 17:53:09 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125221911.1425213-1-elkin@google.com> <6afabd96-1888-43d2-9ccb-73ca6702a004@kernel.org>
 <CAC_6YktVNFdtDLsNHgPEy-8_2YfZ42mUsuXJ6OKkm=T7zFnxHg@mail.gmail.com> <53788190-634b-4766-99ea-92f1b54c0964@kernel.org>
In-Reply-To: <53788190-634b-4766-99ea-92f1b54c0964@kernel.org>
From: Elkin Cruz <elkin@google.com>
Date: Tue, 1 Dec 2026 17:52:58 -0800
X-Gm-Features: Aa3M54oDy7ynyiuZlo810zT2C4ts40GNxIXV3C1nWkcnFAoG6DJTzOupXcdZEWA
Message-ID: <CAC_6Yku6CwKcKVzCskXKVtbzLf1nA8-f+OFZEobyBAriugfa9g@mail.gmail.com>
Subject: Re: [PATCH] mm/huge_memory: check VMA end bounds in insert_pmd() and insert_pud()
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 3:23=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:
> For the code here, couldn't we do something like
>
>         if (addr < vma->vm_start ||
>             addr + HPAGE_PMD_SIZE >=3D vma->vm_end )
>
> ... not sure if we'd have to care about overflows.

Sorry for the belated reply.

I have checked with help of an AI agent and they argue that
vma->vm_end is exclusive
(addr + HPAGE_PMD_SIZE =3D=3D vma->vm_end). Thus ">=3D would reject the
last PMD/PUD of every aligned VMA with VM_FAULT_SIGBUS", so it has
to be >.

I can send a new v2 if you want with:

        if (addr < vma->vm_start ||
            addr + HPAGE_PMD_SIZE > vma->vm_end )

Or "addr >=3D vma->vm_end || vma->vm_end - addr < HPAGE_PMD_SIZE"
if you prefer the defensive wraparound fix.

Thanks,
Elkin
