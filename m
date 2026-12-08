Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722672;
	b=cmMKn5ICEIJos632D5iNA6rVefb6sKvvQNACQhGH53OAh9tUgG7sdL6yAVEzexzhhBRt
	 Y+O5kq8l9L7yEIHD/909Wdo5x+pBoz1wuQXMb4pV+D78tnhogyQHQiMJwydtxHkE8wEt0
	 J0I1MZVdUfTyurz8ipls1OWgovao4/IKX93e5D4tUAi1MutWZAijzf/Kk0G+0wIuBcyob
	 g+35swmjkr/g6AWWNyH0jAXd9dxQTjABevckmKeQzyIBHJ+nSdVQU/zvhHDh0S7WQhH9+
	 wC4Rw8epaippIeXdvKf38BGq9p5OiyWS81rb/C83lmMrHhnL7o/J67m6NTu58Wy9xWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Jbi9ZCrqeYhKspu0xJlKP01tp8A/8L2nMceS9I65e48=;
	b=Dd8hhMxMX5L34fDmf3k4L2aqPxGCwKyQLb0z/yH0SGyVggbrVfQaxcFjHuCxX+BlM0nA
	 oKrrj/XOvvTVkZbDBgN890fnjvNT/BPLda7y7y0H045tdulOJotePRY5pMG4/pYqGw6RJ
	 PF52QPDV/H2ynpDqJ5RpwAZMWAG7ooHhcciYjpzkeccIfpkIwjh41pSDZXRZKU0yRy00q
	 K+08RcDUj1eJa8qdLMs8f2lhZC8p6zw8Phylf4Z31fxweCA4U9McG68nwCieaFnzDEMxQ
	 YYxfvFJiCUn5ASRbSC+GB+iryR1hV3O+zeYqz0L90pTNv7nRuJV8NuysydYO8M+Ll2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqH2z7kr;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB8C606A335
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 09:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB8C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqH2z7kr
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f3f8e00920so4430745ad.1
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 01:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796722672; x=1797327472; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jbi9ZCrqeYhKspu0xJlKP01tp8A/8L2nMceS9I65e48=;
        b=HqH2z7krBe8jEZDnCkX5Ba6Und1Dopx3QkoPZCxIWhj/qO9BdJM4BK4WDtOg0wbF0l
         YMbvdJE3jg1AuX8lHmYsVmWwHlRVd5zMFphKhkeZHP+lENKDyMvEgBik+ftIZjERNjhP
         Odx0eU2gx/FKC0Icz7Jz8qrWrzBr0nvgMiaz3XI7DAxyaFkhwOPtAOs7cSmT2pzuJahx
         sK83sKu8K9j6UE0bf83wuYRk6ZF/Giwfcsz2vMIJjM6TO9/k6Xk4Kw1PrWXQC4l0Snw+
         wMdQcu2GlF9YPeEaxsZlsy17qnV3p1+oIyzAyG7UNod9ogUn0OGeiwCO0aqJBHdUqKjz
         Qxaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796722672; x=1797327472;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jbi9ZCrqeYhKspu0xJlKP01tp8A/8L2nMceS9I65e48=;
        b=Bck/Jv25PRcXCdipY1vXQXTQ71l2NBuYCyyWMN6SbLd9xRPX0UaqxV/RGL90r3JdUU
         RrLVuC99jglv1NokbXLq69s72jcsU0l/Nb0gKGlGayIAATGSbdw2lZ5dE7S2vuZ96q3r
         avU+BqRFNH/aMiq3bdsnbVNwyoWBsozR9tcFB3EqNkW5T/nwLdUUS2t/OjjpTeI8/dt4
         N2QEVsnQ/MqVC0y7lz77cAmL0RqgNzeu7pYhch3gSx65DEdumXkuXpOvxpqWyWax2cRY
         F2a3jWrzbhwZf6013QoW4UjP1CN+ErEcg1hVh7ys89ctf+gPl1LkDrFY50Zhjc2vqYGm
         lXpw==
X-Forwarded-Encrypted: i=1; AL+hErEowS+u0cgR+6pgeHMJAVLwCYvVN/T/EgFIKLxFvPC2EViJXTSX2k3gYxiJ455kXENnr4ub@lists.linux.dev
X-Gm-Message-State: AB4q+uGc14EH+iKsoiGAkdwwuuTSFGLYc2Dl91V8zZptTONK6hDoU8TN
	HSrrKN7JQ2JW6DuuewYBuZkv6G0x+QotS7PM82y4jpevNoOMCyEr1Dg9
X-Gm-Gg: AZFdTZe9n055alZTyuua5uNEjR7dB9ZXIcA1ONsoi23BtpRCNn5s2ilyI8g1oweOz+c
	YCwrHgujsJLtUHdwFbFiekYkwuMMRD77EVG5oty6BGVW4TBGFusmuIhDAWojTI2tQsdEheMTbsH
	q6NfoLZiS2zV4TFmbf0HHPagE91RPP+PmRHBUEwy7FZNUh5yDMvBJqAv9NNL+EHMa3AzHhCUIXE
	9xX4A0cIhk/2R3yeZFOlyZJyZpWRaSZfAgdly4hsVc40df42UHzgzTtd++WMO54x2xUxC9uiqm4
	0eUvHCRChw+epKTVI36wc9z4libGL2rK1Mfghzzeb0cwnn33+lI4E5WA1WIG6/b05OtUmrPz8Yl
	U5awnKbLzKZGDuAVXfFbMAHfYDU/xylVyhjU8yqIS5oyGBTHq/qEeYLeiF5a4TIlXpoerEhtsYO
	AXLHewyC9HyistWn6Sbt+WD8qCPpiOKmzaUZTE7ugaTLR8S8LDNw5Bsyh/GUCbrO/w0lxx/zEdx
	NKRHj3DEtXSyODs6UaEQQ2jajPGuhBMJrHAEiC3h9QSvDnZcWazb9mD56nX0lSLjYbuR5PTL9Um
	b/ybZvR4D05Ywt4wUgfxp9eKy90CgG+lrD0tjKf8iGyKm1FID1s6McrVbrgNtA4VExkfw0+/GUB
	mVMnl61vT7pqEB/1kdLpYwd8Q
X-Received: by 2002:a17:902:dac7:b0:2ef:f6dd:87f7 with SMTP id d9443c01a7336-2f3fe7ac937mr16117505ad.7.1796722671683;
        Tue, 08 Dec 2026 01:37:51 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9e7dsm63726775ad.26.2026.12.08.01.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:37:51 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Janne Grunau <j@jannau.net>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Asahi Lina <lina+kernel@asahilina.net>,
	Lyude Paul <lyude@redhat.com>,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: Re: [PATCH] rust: drm: gem: validate the object type when looking up a handle
Date: Tue,  8 Dec 2026 17:37:36 +0800
Message-ID: <20261208093736.2174156-1-poilandgginchi@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207144019.GA998229@robin.jannau.net>
References: <20261207-emailbox-review-0006-v1-1-71ac62a864d7@gmail.com> <20261207144019.GA998229@robin.jannau.net>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Janne,

Thanks for pointing me to your series. I've read it and agree with your
approach of avoiding C-helper-allocated GEM objects in the Rust shmem
abstraction. This addresses the allocation and import paths more fully
than adding a check in lookup_handle().

I'll study the design of your series to better understand how the Rust
GEM wrappers should handle object allocation and dma-buf imports.

Thanks for the explanation.

Best regards,
Shengqiang Zeng
