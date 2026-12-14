Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277030;
	b=Ds+JTr229aS9ZEIaIvuDxG9kvc+qIZaolN3dwju7yb7Q/9sXeyBTy7g7oGb184SgMeF5
	 Jnb3Pq+3J0JNr1oRooEbVzZJDhS9OCVOMC1kYTGXGq8ZajgAFM2FWYwBFpzBBzV7XRIeZ
	 cwE5l+9cn6L/1Ycl8uF2BYTbfdxS2ymBUVSAHneQm0dOmbC4v5vtNb62SOJvk0NceFSfG
	 cjmMsILm30EuLHr+RVYde642zAH9tUIw83yTOD3hpi1OPHbe60/1wkCIsLs8I121EtatI
	 N3NFZgx2EOCd86uSQ8Vk8Hv9AbYQ7jlea9aPj71VAyHvzeXKiIvxrmtWxnmoccj7KPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277030;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7HliIbzv6VfnKer1e+8q4m3RV5J3Zwd4/TKKQZYWFhU=;
	b=0Leg8Z4VqM/W26i1Itgk4+TgN2roESh7n5UeVT7nUtQC0OdL9qc8/F1ATZUNkc0yrUmn
	 gICotGqHSSJdhd4WL8mPIFBB2G/LztBh1+gwJ3juyoYZCqvVvIZJR2g9NriY2XDC9nIO4
	 WBs/dvys6G4cWo18vEHj/5yxclsM2U5EzJGTim+ik4NAZogPH0iEbErb5ymd2a2RRYZXj
	 hWzuya0Puyeb3v2DKqlo9DQxH1YlWlxVYyFchJL1oGywYNxJCDYcjYgKhjfcWw84eQVkM
	 oEZzP59kQRXGVX9b4PaiaRvIAm0dPNZNzxdY1Z6qS9QQFJiRcgILgkowH0qw/FoLG2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAFkcjyk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE68606A33F
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 19:37:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAFkcjyk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53BE21F00936;
	Mon, 14 Dec 2026 19:37:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277029;
	bh=7HliIbzv6VfnKer1e+8q4m3RV5J3Zwd4/TKKQZYWFhU=;
	h=From:To:Cc:Subject:Date;
	b=cAFkcjykn1lUFVGdhmlUKljAJHG8Q+mdK1Ms9+UD3gIzYIqYEp2FB2uaOMA25RMx8
	 2jYEw0lLvGWD5JGhAbPLcndzKq3f15nNGMtBCdnLlMDF2+Nw988jT1jG31VS9exWKY
	 iCw2Syl7fPxKvSek1a3A6fiZ9K6saeT6+rjRX2t9kxJg2RJax4OQJDe2gkJkpV146G
	 buZ+LBUtsoviT61GQiRFnsanzkdNV4meL1yAX/in4vZfP+/Za2RN39rD82c2eIK9M3
	 Q7dgEsLYgipHuYlgzIoMLQph6LtzqTd3ViqbgsAY02KjdlNlXxs64hR0TT/wCyLzqL
	 HINSbKN4Mcd7g==
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfauth.ams.internal (Postfix) with ESMTP id 6AAB5198003A;
	Mon, 14 Dec 2026 14:37:06 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Mon, 14 Dec 2026 14:37:07 -0500
X-ME-Sender: <xms:YUUga8euqHbhZuRTuvQIs3E3vGAQ8-nfMmA-AbgByeuSo2JpE5WJpA>
    <xme:YUUga66A99HirUOEIqLwae5NkEY4388g8LK8t9DMIb3i4Iy48G94DeWyBWkDyoTJD
    FM7zQqBYGqW1FblfAUVLtXPb_RNl4mjMtQ1Ks3FgzcLg494Kcifgw3w>
X-ME-Received: <xmr:YUUgaxYBVMLQuGSAL0hJ1K2fRea0n_XXbXlZ7Qv_HtaMKWyekzJp-OTncA>
X-ME-Proxy-Cause: dmFkZTFEp7LDcNhxE10kRFv6Lssvxgdxu83aH/KDlKSvs91K2HjCGakwxgFkzoLyjr2s1Y
    JGJJKN0aBWxCvCQYGt6C11JdCMqrYJG21bXFUZgg5+764MvOxK5PS3TJZ4k14+/RH48PZl
    if3IZgOdmHK5ioM4u4NmsMb2pysXQ/+mIdf2h/OSewJQZGTQp+FROCJQdegxBd2owj4G/b
    SzmtnPxQzatvzS34jdjwWI4x1aoztdHmoPl9qrtmZOd3UhOJ2zKUZVzLT/zeO46agnfkAp
    rkYG1z25/tMHY5bMyLXrDeBotD5hLB+ihyadrVRvCqF+v9P6qEOv8ffM96i0UZf8fRbteG
    iCjS+Ws4ICbrFejaO7yEPlHaSAHgHIxAOqz2rQcugI6aJsYzVBMLi5mPu6EJrEyRp3fA/t
    6mJVjMb7S8fG5Fa1+HU2V/wp7LmRxmutvOusgP0BpTrLRDwIQiBSIWa2qgClN8+Scw3wWE
    t9lq0f2efmCtYmmwiqXCldKl+Ty2lf4KPvn21tUWeOhq+dZpHRbiK50JBELGFF0bRPx2q4
    VLbKNOkKdK93WEFxkkbaxdlzDjXSyi1/RqEcP7KBGgjiG9MdqxtpkjJdW0fKyT/eHTQzr+
    3KgJqcAkUQw3w79TE1Y/491CWgiImZS9bYtlac71WwNOmXwg0V9vLuXu/Yig
X-ME-Proxy: <xmx:YUUga8EtzOgc7n7cuNsMeIa61eRLNBISC2p0vuzYUs8phI2nerMPrg>
    <xmx:YUUga8kubuMwGfg6Pzgja0ZHrxyeh0lZkeIjabg-dUCdf9evPCecoQ>
    <xmx:YUUgaxDJvnPPRowT9WGLEl9EyuIGu3-qLKgrOJC-6ELS_o4VmlAKcA>
    <xmx:YUUga-CDCgsUlb2Ael7JX0He32b4ZaZJn7mLfiPZwrHTnnoHyLCAUg>
    <xmx:YUUga4Glk5Zmsici24eK2C4STgJRUVEYKk9OL39HC9aT55kC--9mxO0L>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 14:37:05 -0500 (EST)
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Josh Poimboeuf <jpoimboe@kernel.org>,
	Song Liu <song@kernel.org>
Cc: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	live-patching@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH 0/2] objtool/klp: Fix .cold subfunctions of ThinLTO-promoted functions
Date: Mon, 14 Dec 2026 11:36:58 -0800
Message-ID: <20261214193703.143922-1-kas@kernel.org>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Clang does not mark cold subfunctions STT_FUNC, and objtool marks them
only after demangling their names.  The cold subfunction of a
ThinLTO-promoted function then keeps the ThinLTO hash in its demangled
name, so any change to a translation unit makes klp diff report every
such function in it as changed.  If one of them is notrace, klp diff
rejects the patch.

Patch 1 is the fix.  Patch 2 adds a test, which fails without it.

Based on tip/objtool/core (b99a5337da3c).

Kiryl Shutsemau (Meta) (2):
  objtool/klp: Demangle Clang .cold subfunction names
  objtool/klp: Add test for ThinLTO-promoted .cold subfunctions

 tools/objtool/elf.c                           | 30 ++++---
 .../tests/generic/fixtures/thinlto_cold.c     | 54 ++++++++++++
 .../tests/generic/test-thinlto-cold.sh        | 83 +++++++++++++++++++
 3 files changed, 154 insertions(+), 13 deletions(-)
 create mode 100644 tools/objtool/tests/generic/fixtures/thinlto_cold.c
 create mode 100755 tools/objtool/tests/generic/test-thinlto-cold.sh


base-commit: b99a5337da3c847db216476d645b69acd714c3ba
-- 
2.54.0

