Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914932;
	b=U8zI7GRpIdvtEv9xqlqbnOGfggBXuX42Gqcqeecool1qSsKBFD1oogM0y4RWpmgnaiey
	 WM8HP/CnJbXIcJAWXjQrhih9NvaZ/iccwRL5wFFtf5JWqHP56ggF9id5/pAbkYcKEVNXf
	 Wabn3tX6mRFbvUxuJj6ObCT5S3cGQNvSK83jyCKLoCh2E32WPynlMUvlYbFzSp+cUywGh
	 BorrpK0mKt3IJCwHEwYGJcYU747Bzl11c1/jmrUTgu2lNfta2v7paqkxbL3WH8ZsX1Bmo
	 lcVoTwtmjF9gahO64fGEcOSrgNMt+kT0BnsIQCIC+EWXpckFWY9JeOqynMoygdI5kcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914932;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/yi/w1nLO2h+DBzsGpxwaQZasrPg/0sFQ68o2a35O6Q=;
	b=tPk6r1igBB8EIcw0cE1WpIKaf4MK4klO4Nmna7Vc8u1qkXjjq+pUiLGjCT1+RR7x6TO4
	 iP4nMMQqDwDvU0u87IllEDbdb+keaxi0x55vNczM6/5GMW7mzzoh/Pz+LQPE3lUNLQUeA
	 G2e6mmgkDwWLrf8i7mHXmFdRBKpKDCt8Y1H0jKSm8eDPjJYBcEUs9L24WHXC4FPVvFX1M
	 Mv/nD1buNrQ4Qs9LSW/WoY8i6vgVyUW14itRehWbGBcARfWVMIaJXJFfO+QCVEs7uV2uH
	 YyIj6gZcA73BLhzsim2mZskruTE57qQlEIWs6Qyxku9qBVe4BlyVL7R88Tmnr25qixw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhcNj1cE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D07606A31F;
	Sat,  2 Jan 2027 18:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhcNj1cE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5387F1F000CA;
	Sat,  2 Jan 2027 18:35:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914932;
	bh=/yi/w1nLO2h+DBzsGpxwaQZasrPg/0sFQ68o2a35O6Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FhcNj1cEq7/1bfsAosHblK1gsriIrdGSNPg1QbJZHna1EBypgY37S13HzWVuB9aGu
	 4oxJiuZncxkjlzy43fBWSWdP2Okkr6QuY1wybVGgGtQTu3rFVIHowjmEEvDdwxgUtz
	 NcGUO2pO29FjZjthcE4t/Yv9Uyi5Bc9tDtomtPMiSAPUT1qa/wkf9lQlAa7KZgN5H7
	 TqPyED2XRxTrbqvzZRch2Cb9VEbh53IeTRNSxFaxUoHXHi+6rqOBtbbmoBObu9cmZI
	 821vXQi0hx4LL9NeUc5ywtpmd/C4UOnQz6ONW/QeLTDTiIEYvy2WVMfxaEDEhhijkc
	 XMgP4BXC8AslQ==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:20 -0500
Subject: [PATCH 01/27] NFSD: Annotate nfsd_file_dispose_list_delayed() with
 __must_hold()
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
Message-Id: <20270102-nfsd-must-hold-v1-1-10e1aa1d514f@kernel.org>
References: <20270102-nfsd-must-hold-v1-0-10e1aa1d514f@kernel.org>
In-Reply-To: <20270102-nfsd-must-hold-v1-0-10e1aa1d514f@kernel.org>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: linux-nfs@vger.kernel.org, llvm@lists.linux.dev, 
 kernel test robot <lkp@intel.com>, Julia Lawall <julia.lawall@inria.fr>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=1114; i=cel@kernel.org;
 h=from:subject:message-id; bh=WMZD6my+f1fiX4EksYmHGLIaRhEg1iEAlUP5YDI0IFk=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNvWxXO4/8/FjXyM02eCWLPBYuqxHsLVa26J
 8QXHfddyJaJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDbwAKCRAzarMzb2Z/
 l6r1D/45s5vhxUts+mNfW5a4XoVQq80e3GHFAhvWLTeuKccmJ3R7V3AkN9pAubfPljkY8/l9Ebw
 p3/x/K7SM8SuIWMLvmuNBp6VggXuemLkXTUl/PvcLY8/dMHNOYlcQvh9bJ+lpfYQVk7IyTl4czQ
 606S9RnmY5ROqQEsdbqtmYMCLxlq/KLAPFQXOiIo/eKiYggr5qeMak9jB8vqy/xKBEYNyNIYUJx
 QgeZ8UrlJjhrfbJYeYVkt8CwKC7h6pei+1X7bViUQ7xSDy7R+IgeaB6SsXIxJdDvR19SKk3KWMc
 QlvJ1l6iWHaDBO9IBL7xRcDuFxazHHIPxX/3jmktm3tIY4sEGpXpPOdOByOVwhJAYllQKIzYUF1
 kfG5QeWMWyGchMQhsPDTfJzkKj55TV1rPHumPfChKI+APH55/Q2/ibOC02hTW8/dMGDgvjBHsaE
 CyJiNGE/377fa6FLODSquY6gKR/a/YCH1IwX3xOS9K0cKfFZRWhy0fgGuyN9NXYZcNF7e+13eot
 cePf09zmAI6qWAAUiMYGVqfWko+h1H8jIRs3X6Nl8Oq/FvpkAxgejrVq2KzL03w1JqfJUcRiDKQ
 K8xXUApp2sqB6Gbaa+ntsijOg6e4owlVSIcLYdMEpTK+D1D0S1W57LnB9vfZPiiWO/cOSMBzV+N
 ZH5r90LeQB383Bw==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

nfsd_file_dispose_list_delayed() asserts with lockdep that its
caller holds nfsd_gc_lock. Lockdep checks the assertion only on a
kernel built with CONFIG_LOCKDEP, and only at call sites that run.
Clang's context analysis can check every call site at build time,
but only for a function annotated with __must_hold().

Add the annotation. Keep the lockdep assertion, which still covers
builds that do not run context analysis.

Reported-by: kernel test robot <lkp@intel.com>
Reported-by: Julia Lawall <julia.lawall@inria.fr>
Closes: https://lore.kernel.org/r/20261229052249.B2CfmVJE-lkp@intel.com/
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/filecache.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/nfsd/filecache.c b/fs/nfsd/filecache.c
index 4a73030480d6..f233173ad4b4 100644
--- a/fs/nfsd/filecache.c
+++ b/fs/nfsd/filecache.c
@@ -457,6 +457,7 @@ nfsd_file_dispose_list(struct list_head *dispose)
  */
 static void
 nfsd_file_dispose_list_delayed(struct list_head *dispose)
+	__must_hold(&nfsd_gc_lock)
 {
 	lockdep_assert_held(&nfsd_gc_lock);
 

-- 
2.98.0

