Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797278212;
	b=44FfstBE/o+octgylcBtenxtGcjh1Tj60/bax4VMTnnEfKAUmRNLa+G5FgaiRUxgepk9
	 ylU+y+QWqquHMwGjA8TcOyjIFUyBll0u3tHbLtJ2eky3v8021R1a1XhLy3n14oPOqnZx3
	 pKDo4xZNdK9rmoa5YFK9sBWdrrSOLRc5u6YUS1tIOWUS4Ha+4Tav7Zugcm2/MPWlEFC6O
	 Rvl2498LAnG4NRnsFfgGhAcGXpmt6UVVsO5/SMuVbGdnXzwgbkohcAT+3WiWWTosmw7RY
	 8QFVFTzqvxlhU58kRTMRMK8hPTx+9KCSOIeTr4n6EGMmotUhfjByaIkGyPSHUHL+khw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qipcRdvYTxYXtZqvfE9kGlKoBbnCoy35AwTsm7yfTBY=;
	b=aEuh0q036RR+c7ajiOdt5SnyOlLfU3omipL5wIWl6Rv4M2qJt+aQ0u47WdtcGI8nfS9g
	 r+AQ8059bDpDVrIOu1jaBPReRey3bBJHOtU+NUawTXTmh74cZSAlrIRqTaco3eEJsGG0i
	 O1REm683RHaoFS6BVyzRQPd29pbcfh6lLqpdMyQxZqKRHNzraYFpznAFNyap8fyMnOp58
	 s9N3vJsVT+L6WDmtobcFR2M4G3Q4xT9qUUX2hj132SNu8GmzC7UZELoajeFnUYN7ODIPL
	 XrYCiQ/zOOUEG57dfF7yCwrcCThBPGPKMDGvzPQvevDs1czt08Bbu0Nye+9SP0wruNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=psfjAoZ3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52066606A32E
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 19:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52066606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=psfjAoZ3
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492f0a1b685so2784743f8f.0
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 11:56:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797278210; cv=none;
        d=google.com; s=arc-20260327;
        b=UdmWV0Ure+PK4UJ0WBTWDjc52+HkJlEqJLbWJ7a2xfCVpEwBoFdKti9KXG7pM+6yeE
         SmUhFqQUHtRpRDO2QBCAaiNU8gwq1qW3ZqavIhfSlOSwyunqMMJ9j6JxXh0enpi5tV5A
         qv9MKvGH4FqMfRUq0kJCZvSWdN1txbYY8ZJkIHG3Gl9UwD4DGdjyT7G94erC4bfF281R
         IWSseXpOO0fXvKXbJ/TX7fbCvTAJCZPtdDQX6a9oqaPBbJrQjFccDbqwJ06oDSk0zThz
         9iy9SCA2wz43VYWgMyP4xPAHPMH/aaIe1kKlx/oEFpRROlYG3/TbBqNEDhsTKh6dVNYb
         kq9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qipcRdvYTxYXtZqvfE9kGlKoBbnCoy35AwTsm7yfTBY=;
        fh=+RGgdivf16ITxUmuvgBnQLfjIsImUprpDYSaqvjqbKc=;
        b=a5Qx6b/ozJYDyP88oAE20D3QmeLVIQeNkmO5vj5f4aMBhJH5H0Wh9t9GVbc2KsaOX6
         8VywwkMw1McxIMMNu0NEuSV5m2y/j0kq5k+KVGefWn6kFx7mp+KaD+3CKcxkUm3IkS49
         /fVoIczVtem/TQ2NIIeNLG5KHJNHBG57eMDTRcfAM6INgtU8xy+keP/9cdYOLHg+sNrx
         TN67cQkKmlRM2YbFhmFXU6jdmYVxkG9OI3ZxcJQYm1XatC2AKjOW6DDgyEkoHBP/JomI
         jJYQbxxn70EbLdXpX4xXgL5lyW8FYdSy53ABjVKo6V2zBvdtBk53ARDI/2JpkFn+eIgs
         XWDg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797278210; x=1797883010; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qipcRdvYTxYXtZqvfE9kGlKoBbnCoy35AwTsm7yfTBY=;
        b=psfjAoZ3MEoVcV4Cd4jrlYMuWc7pf4FdebY19uLKKgsP2jzad7lHMKu5wggMCh1wpY
         om5d+t3zXqWwSbGNl/DDqOdHP40j2tqVc41h8SdX3YqYJd9zaUPiUs9rl0zsQLLEouxb
         YHOncKQzOPrkbiK05BD94+vFRmwnixQoWjNJ8mB6XT33mMzWU6Ck5qVoywelQ2VnJZHt
         kscAmiD878DuHvDIV09lRMlScxrXs//CTfyPsqFh5QYm4n9cuJbjlVyPlc/MXERACx8z
         7ONF9XajmBTg0T+e7sbjNNx6B7hILtug8xZ53oYDtAYZ1pFHlDnaWq0KsYhakKpipwWX
         +Pzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278210; x=1797883010;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qipcRdvYTxYXtZqvfE9kGlKoBbnCoy35AwTsm7yfTBY=;
        b=wUiCla7RDXQ/MuCp53ErWIZSf6qjnxldb7PJTpjlQmQwAfHfu6u+jJzpa5MDNsVXHQ
         /d6KxLG7ug7FFN6i9kpXIzR3TsFIvy7P77hsX9GiiywABBbZrEsFlzMfWCBMyjlUBXXr
         MsCYkjbKuAcgTJphZBqUIS1xpk+/FV/6yTNBq63PUD3KUtKcqrWgJ5zv16yjP/VCvk0/
         hIcQR8wr+U4eNDPKpKg3KB8Iaz3qrXtqPx0FzDxZxEAwXkOMmzsMz49xLcrJOR0a8ivf
         +QQICExpREcmCEn7bgFo/aTff0IoaOKk9okoOx+jUnvIi+fY1ikCpLXFdtBIPa8QhWuK
         pnDQ==
X-Forwarded-Encrypted: i=1; AL+hErG/GPM7eeFpxtO/dQ6BxmQfPEYmrMmi/aIMPeWJOpLMUK+N5Je/lE1lEfZlVmmUi1VHMJyI@lists.linux.dev
X-Gm-Message-State: APuU4Z8bF/PfAidFb68t6D3QBOT7PathAk27Ntad+EwSzhMHce0BVW5s
	x+cr69DQS8BGLkLPyj49VA9JwPiow2bBrFM4u6AzktFXENJYP33AnpxIAlUzo2w71ZPuDszvDWz
	46t67B3Y/tSraFVN9DXh8ZsrbNh0UDv5xBcJdIqFB
X-Gm-Gg: AZFdTZfoBnMNGGWayg5g4A9oeWrgNAvUwpqCsz8R+4OBiXUiM0i6RypNX7RK5SklWbj
	Op4mphjguD2txUDSaOXc6FThX2gpPgvr8A93yNmrlzHqUfufL+lBkZpxYDCMgLljB1I0aciDP85
	9nIsIjYpnnqv/HGa/aVwjHgNmGsWmVsKq7wOG9wq8IsYHmYrqxkLZ9TcfRKKPK1AFSdS1JtFTG/
	elTksekoLlComRycXn5PTp1nYapk0bf5v6PAbw0wcRC2gIG1pD1XYemCMFEtaEBIdFT6Q01AKZy
	0jtY/IFH5e4SzOaSRyQ7EbJ+c0T5lXq2CcsFkPWx2VgXkAL2eL+WqQEl/qkpqqKy5J/ghXtLDQQ
	f6dht1Z57FfXOO5PJgKtg6UqdzdZjZm4C9XWFzxYLqtOj6UQ5dkhgHTXHQEW7+sZES3g4S3XSfP
	pUSMKglCQk9zwo+3v0wNdJMpUuOkgqtF6mvigvp8Z2Gpg1x9ul7zNyZ1ambJlxLLz2U52mClC00
	XGS12uOGlye9abMo4T0Q1IqEp8QWUacetyhjB22dTVWsAzDeGhfKeTyQYXHXdc=
X-Received: by 2002:a05:600c:3f0f:b0:4bd:8835:d13e with SMTP id
 5b1f17b1804b1-4bd8835d255mr39712795e9.15.1797278209171; Mon, 14 Dec 2026
 11:56:49 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214193703.143922-1-kas@kernel.org> <20261214193703.143922-2-kas@kernel.org>
In-Reply-To: <20261214193703.143922-2-kas@kernel.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Mon, 14 Dec 2026 11:56:37 -0800
X-Gm-Features: Aa3M54rTNb4n9FqpypZ0QfHD8ygeCgC5FQ_eF5xp30XAzH0ev3XGyF3F8hIN06s
Message-ID: <CAKwvOdnjOJwdMn1x392u_-k+khRumQP4k9r-TUzOTqpBbkFFxA@mail.gmail.com>
Subject: Re: [PATCH 1/2] objtool/klp: Demangle Clang .cold subfunction names
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Song Liu <song@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Joe Lawrence <joe.lawrence@redhat.com>, 
	Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, live-patching@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	Yabin Cui <yabinc@google.com>, Rong Xu <xur@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:37=E2=80=AFAM Kiryl Shutsemau (Meta) <kas@kernel=
.org> wrote:
>
> Clang does not mark cold subfunctions STT_FUNC.  elf_add_symbol() marks

Oh, hey, we have a patch out for fixing that.
https://github.com/llvm/llvm-project/pull/237893
Please help review that; then we update this patch to have a version
check for fixed versions of clang and link to that PR from a git
trailer.


> them, but only after demangle_name(), which skips anything that is not a
> function or object.  When ThinLTO promotes a split function, its cold
> subfunction foo.llvm.<hash>.cold therefore keeps the hash in its
> demangled name.
>
> That hash changes with any change to the translation unit.  The parent's
> checksum covers the demangled name of its cold subfunction, so every
> promoted function in the unit that has one is reported as changed.  The
> cold subfunction fails to correlate and shows up as a new function.  The
> livepatch carries functions the patch never touched, and if any of them
> is notrace, klp diff rejects the patch.
>
> On a ThinLTO kernel, a one-hunk change to __filemap_get_folio_mpol()
> pulled in folio_wait_bit_common() and do_read_cache_folio() this way.
> folio_wait_bit_common() is inline, hence notrace, so the patch could not
> be applied.
>
> Mark cold subfunctions as functions before demangling them.
>
> Fixes: 020b71dcafee ("objtool/klp: Remove .llvm suffix in demangle_name()=
")
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---
>  tools/objtool/elf.c | 30 +++++++++++++++++-------------
>  1 file changed, 17 insertions(+), 13 deletions(-)
>
> diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
> index a791f4ea6ec1..9bbdcd87d6d1 100644
> --- a/tools/objtool/elf.c
> +++ b/tools/objtool/elf.c
> @@ -538,6 +538,23 @@ static int elf_add_symbol(struct elf *elf, struct sy=
mbol *sym)
>                 entry =3D &sym->sec->symbol_list;
>         list_add(&sym->list, entry);
>
> +       if (strstarts(sym->name, ".klp.sym"))
> +               sym->klp =3D 1;
> +
> +       if (!sym->klp && !is_sec_sym(sym) && strstr(sym->name, ".cold")) =
{
> +               sym->cold =3D 1;
> +
> +               /*
> +                * Clang doesn't mark cold subfunctions as STT_FUNC, whic=
h
> +                * breaks several objtool assumptions.  Fake it.
> +                *
> +                * Do this before demangling: demangle_name() only handle=
s
> +                * functions and objects, so an STT_NOTYPE foo.llvm.<hash=
>.cold
> +                * would keep its TU-specific hash in the demangled name.
> +                */
> +               sym->type =3D STT_FUNC;
> +       }
> +
>         sym->demangled_name =3D demangle_name(sym);
>         if (!sym->demangled_name)
>                 return -1;
> @@ -553,19 +570,6 @@ static int elf_add_symbol(struct elf *elf, struct sy=
mbol *sym)
>              strstarts(sym->name, "__pi___cfi_")))
>                 sym->prefix =3D 1;
>
> -       if (strstarts(sym->name, ".klp.sym"))
> -               sym->klp =3D 1;
> -
> -       if (!sym->klp && !is_sec_sym(sym) && strstr(sym->name, ".cold")) =
{
> -               sym->cold =3D 1;
> -
> -               /*
> -                * Clang doesn't mark cold subfunctions as STT_FUNC, whic=
h
> -                * breaks several objtool assumptions.  Fake it.
> -                */
> -               sym->type =3D STT_FUNC;
> -       }
> -
>         sym->pfunc =3D sym->cfunc =3D sym;
>
>         return 0;
> --
> 2.54.0
>


--=20
Thanks,
~Nick Desaulniers
