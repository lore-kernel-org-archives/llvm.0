Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734843;
	b=zKUjTBQE9XB0ecEpClpUGpdqSC7YfK1hxGS47TXejvSzp8ZjhlfEQaG+3q7//tVw0wan
	 umkKPrwztRAylGkU7ibdVJYd0qk5P6SHaEy2evU8hZdDl1NF+EH2ld6lUKJIJzgjLuZwH
	 9dp7dwatjJ1xVDa4fNNp9yy/O/B5/dkoH+DaOO5oE1IuLlprx+rK7mnOFs48EekI360Va
	 sigg18F+OMLf60XJ3Xsq70/0xXXowyeZJeQm6BC12mBj5UMfM3rUK/utQSREu0ePFAgjZ
	 z/VvmT+4q3CgCQNCTAUDv06kl9KeobPKB+/ebPFhULhpvgxg5DkVE5jTDgkRT7mlX9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=waUkdiMfqo3APlhDKwgmPZ2NIaKqNdJpr6XbGtIOXDM=;
	b=d3EyjrWHxBJpveqTG2+3Kcl92naMdg18vRJThhFQd/mEunUs9CTv86mcCOUpNFud6VKj
	 N6h3+6XguaghgWP6GEWNLF/Eo49YWBYxl3YFfAE2cS8Ap7k51Rn5jN7sUaXY3rA0tHuux
	 FrRjJ+7kC1RedSu78OaWzy5hnsTzezsgsTX88pDYX0Sk/4/ubsYwzR2SCmJwdRmwCSk4r
	 JzPjkMhUIuHA9lAbpZEqnYWRh789VUGpRrLKWv03r/x7xOqGcl4au4F+yz0trGUZ9MkoM
	 l/NfGGzpdVRMRMHdbvCOAEW3YmqMGsqvKrE+Il672Sm9GYQXGeAIJsNtoQ4sMfeAu7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=blN0nPhO;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC4FC606A31D
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 13:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC4FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=blN0nPhO
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dee593f18so4461987f8f.3
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 05:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796734840; x=1797339640; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=waUkdiMfqo3APlhDKwgmPZ2NIaKqNdJpr6XbGtIOXDM=;
        b=blN0nPhOgZ3rBvZmXxMrXJWB8uCmNLf3TtZoZSPGaZA5RcUoxX0xYUdD610LsObTJi
         gdQtJKCvgtBhLd/E+7vX4IGWVxaBNDy0Z+grToqW+S+9oqWFO+Gd3Zlkk+h+8dKjr1Pt
         1ZMATkDfBrg0Rh9+GbWDenkRCj0DdVUzL9b4H+TLj8M8Cuu9lcOeNaVktIHfcxN1mxih
         BC0Gfojg1ixUVnk4z36MU89zLRXuz3+AiU4KAUTQhDC4DlzmFq5xJrrRSj9sPkNV8FEv
         ikPpKLJk/ql6aJQCbhuFgrcS7ipqlm4MXNN2+zSn+8iAoobsyLOiyIZlT9FC/gCROe2/
         ccqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734840; x=1797339640;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=waUkdiMfqo3APlhDKwgmPZ2NIaKqNdJpr6XbGtIOXDM=;
        b=g18r+ooANUPUjedCMBhqtVVh0sEIz5JM3Ijrz3AyrO7P8AK5NBPFO/o454+kwcT6zw
         6a0//g69mVtWks9nF9DMM5EbUnKcp3h0jI0QCVpgrXgrvXaR2vy/IiuMPtQZjEvdo4c7
         uRmUXat/Kj8DTpJVjg+M8nRRAFHBD/EECBzR9GuD62dA5wo3NoBuZgUV2CIClGtoVsPE
         fskX2fcJ2Nny+lMg4ebLDnl/uTmFExdzrrgbl4SradYlprIwBtenv5SDPIz9D2Lk4kTs
         sP67KydTobFuubcwLMpYFcAkMEnznfLbIABFuzwDytCH6Pdc5FT3wVtX84JgPWoqbgq7
         SFXA==
X-Forwarded-Encrypted: i=1; AL+hErGkm53i5A075EXz81YBgjEJKhMeYvS26FqugSvH1NCqawGDHXy6ZztogPoaL/PXbk86P8xS@lists.linux.dev
X-Gm-Message-State: APuU4Z9yLLs7/jTdnUANNQM3U+GSG8Kj8VU/S59YF+rfz0MwB/AscZ6V
	zjyNkd3+hNv5NTZPw6emV/N9v6C8ZhZwKqkzE6CYDh0UGfKtrA+ED8B4GGfHei3/GTY=
X-Gm-Gg: AZFdTZf1d8//zaBoF6xiUDhvguImFjxDsjMeI/vAXsPD4MwOnOnj1Q4UUWG/gNtIKak
	zr4OX3bwp65CWzJtMWwgJQJ6QKo+eZEE2V2O+hFIVXSjJtZsQykhsxr7HyDds7eBzhMCP7+Qemz
	MKHblZx6TbQhqfuXzgg2nGKGkIxGS6+XBLMDD4oihLaBOUQjaC/FEadYaCTcf3ZcZU2x16E1TW+
	HfHKKySoBUh5kicOmxgIW266cHUJtRwNKXgwtJHKNloGN3a9z3tHV+rIVrjfSeMhm/6AVikTOmG
	2yXyBQxqFxz6xZSoCBNvaieMJj9YU/Lu9Kog1/ascBslwTL+zu8HspNLDPwioTg71H4BRmGkBv8
	r54TGqTmmyNYEfwXRdUHB1vD4/dcxaABECpeCMjkaldQh8Qo/RIVZ++DpbWc6Mwry70tkc4Dhjf
	QuO43styRZbLQ6+KpUoQOVpRf7RJXJsoP/yGVgESjXKMNbdw8V9ZPDNPlH3Kh1M2kvHkBr1Dn8r
	5tSygUZ+wNkyFTsOrl5HbOAhLJ3K0lA1cZw15H2HMu+UnLczQEEjZNuU+N7KUQCGB1OyiQHccf4
	/zrLQ49LUD3t2CMcbj9GFBJcUNAhjQ0U7VFoLIg5VqXkn21Lz+klYyruNdBfS4zxyqPH6ly6ei3
	f0o4ZfCWBLA==
X-Received: by 2002:a05:600c:4595:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bbeb8795damr269314235e9.9.1796734838904;
        Tue, 08 Dec 2026 05:00:38 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c5206bsm71330875e9.13.2026.12.08.05.00.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:00:38 -0800 (PST)
Message-ID: <92159c20-baf7-4a07-9f23-4e7835cc7edb@suse.com>
Date: Tue, 8 Dec 2026 14:00:37 +0100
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
Subject: Re: [PATCH v7 3/7] modpost: cache section relocation mismatch state
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Geert Uytterhoeven <geert@linux-m68k.org>,
 Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Nicolas Schier <n.schier@fritz.com>, Kees Cook <kees@kernel.org>,
 linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev, linux-m68k@lists.linux-m68k.org,
 linux-modules@vger.kernel.org, rust-for-linux@vger.kernel.org
References: <20261204-build-speedup-v7-0-19a89034d8d1@kernel.org>
 <20261204-build-speedup-v7-3-19a89034d8d1@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261204-build-speedup-v7-3-19a89034d8d1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 9:27 PM, Lorenzo Stoakes (ARM) wrote:
> diff --git a/scripts/mod/modpost.c b/scripts/mod/modpost.c
> index 75374c64b8cc..b23b2bd727a8 100644
> --- a/scripts/mod/modpost.c
> +++ b/scripts/mod/modpost.c
> @@ -886,6 +886,10 @@ static const struct sectioncheck sectioncheck[] = {
>  }
>  };
>  
> +#define NR_SECTION_CHECKS	ARRAY_SIZE(sectioncheck)
> +/* A source section's class is the set of sectioncheck[] entries matching it. */
> +#define SECTION_CHECK_CLASSES	(1U << NR_SECTION_CHECKS)
> +
>  static const struct sectioncheck *section_mismatch(
>  		const char *fromsec, const char *tosec)
>  {
> [...]
> @@ -1155,12 +1159,79 @@ static void check_export_symbol(struct module *mod, struct elf_info *elf,
>  			 name);
>  }
>  
> +/* Which sectioncheck[] entries apply to a source section decides the result. */
> +static unsigned int section_check_mask(const char *fromsec)
> +{
> +	unsigned int mask = 0;
> +	int i;
> +
> +	for (i = 0; i < NR_SECTION_CHECKS; i++) {
> +		if (match(fromsec, sectioncheck[i].fromsec))
> +			mask |= 1U << i;
> +	}
> +
> +	return mask;
> +}
> +
> +static void init_mismatch_caches(struct elf_info *elf)
> +{
> +	elf->mismatch_caches = xcalloc(SECTION_CHECK_CLASSES * elf->num_sections,
> +				       sizeof(*elf->mismatch_caches));

Doesn't mismatch_caches end up rather sparse? The entries in
sectioncheck have disjoint fromsec selectors, so most of the entries in
mismatch_caches never get used.

section_mismatch() currently iterates over all entries in sectioncheck
until it finds the first problem, but it could also be changed to stop
at the first fromsec match.

> diff --git a/scripts/mod/modpost.h b/scripts/mod/modpost.h
> index 666beca685e4..98c06e78db38 100644
> --- a/scripts/mod/modpost.h
> +++ b/scripts/mod/modpost.h
> @@ -160,6 +160,17 @@ struct elf_info {
>  	Elf32_Word   *symtab_shndx_stop;
>  
>  	struct symsearch *symsearch;
> +
> +	/*
> +	 * Section mismatch caches, one per class of source section (the
> +	 * sectioncheck[] entries matching it), indexed by destination section:
> +	 *   0 - uncached.
> +	 *  -1 - no mismatch.
> +	 *  >0 - mismatch index + 1.
> +	 * mismatch_cache is the one for the section being checked.
> +	 */
> +	int *mismatch_caches;
> +	int *mismatch_cache;

mismatch_cache(s) could be declared as 'char *' to reduce their memory
usage. Potentially, this could be reduced to 2 bits per tosec by taking
advantage of the fact that the mismatch index is already encoded in the
row selected from mismatch_caches.

-- 
Thanks,
Petr
