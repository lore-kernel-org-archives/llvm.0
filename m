Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914935;
	b=osGZUpwR9Zq0/Xw2lVoB5vgD6fA+wGWZHs13mL28CDxIQh0T2cyUUkN17tLC5B8CyfhF
	 /OHejpG1eZa/lxEMQI6zzKwT1w3BWtle9qsK/fI96rYL921vXY6b4Nv19j2rDrHjNVHwU
	 pX6BMIgfwKoYTfW0jiuTZmbqqSixKStajRB7i3NLPxssMwMMc+IGHrLWBod+fjuNREhNA
	 /hXK9BILO2xvzp4UlhVv1ysGonc4jRzO2x2PR/UcxdSxfDh2/kAgbuKDpvqiFHnzRaWnI
	 TYFvECmcYUERuL5wLdMKKcVpZkd3YE1KXCl2jYXy/Hi+NM3yuYPRkAYDz+MUYEb5ZPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914935;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kBZezoi6tF0FRMYzsr4N2G0rND2dFT7x1mjaSlzeG70=;
	b=jcWzl8qHGHBNR7VrO8vphutK/iWlB/5vqBQabXZvQ9MLLvArKFOQFLCHbtS67mXM5z1p
	 2U+woAUEi8AjkJRExMzldGowm5dNYjVOErVWgg8vHaN0oU1GtfbiDvNWhqThSa9H/szg+
	 tZy7vgRiLZXzCwbz5DheQmR5R2V6vQwFjI2zW3WB12I08UXHmyJJfDIVWx6R9qI3tehSf
	 8Ccp0kroXoxvYcoLBu3WYnemlm/bIvtiMuh3sNDahMR7Y4+F/5eVt1GkkkdEB33NOvgVP
	 5wc3RE/NzjEP8hSbrw3w4GbcX64qwAoPzMs48HxbDplgbG8E6rQLNubTdbNEusBIxCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2q37pIZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE29C606A31F;
	Sat,  2 Jan 2027 18:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2q37pIZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 376141F000E1;
	Sat,  2 Jan 2027 18:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914935;
	bh=kBZezoi6tF0FRMYzsr4N2G0rND2dFT7x1mjaSlzeG70=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=c2q37pIZ8ArF5fYPtxwrsy30yyvprX+6J6XvDdJqb1C3QT9/56ECgl/4m25+8kZg7
	 TJ347184FHxXPA5yXR657DpzA6tqSLfJFu3O+4EhNn8tbs1+r+bQ4v6HFTIvFEHpfv
	 osT+Kaf2xHt36nVXzuEl41Z6CzqdSUYT7VKCdyFT5j5xOB4+OMuX7J00UVta3KBJfd
	 b9niv0enWFp2XbjLlhSBPF/NZ7/iT+fuBjDR4Rm19uAZgkGa6WqrDhUjCnIJatk+rO
	 WGSHCIh+B3U6SKzl5lY1/nKCQ9fAXoJBdOXvQbAvRR3+aj79bCuIjVIi+87asw85Uu
	 hD5hmgTpF8mVg==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:22 -0500
Subject: [PATCH 03/27] NFSD: Annotate __nfsd_startup_generic() with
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
Message-Id: <20270102-nfsd-must-hold-v1-3-10e1aa1d514f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1054; i=cel@kernel.org;
 h=from:subject:message-id; bh=1GBClkNJS9yhykPLb7qe2vU7XxkJmuyK7fSKS5TjSBE=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNw+2Ku/JDZ0Un80Qqwe9fMPQ71A9vah+nDv
 emfahTd1RCJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l13ED/oCjk7LG3gZDDTrddOvAOEEgvqxBv0DIK50GyOBd5W98oOAgo+n0lyMzJYyrRK/wZll0lc
 zfna6zGf68INMWTi3vmG4vnbnDVFPNmGG5AV260cCYD+U4Y2hr1gJJUe6otSX53wEXEpDBalP2E
 SXSwD1sRgWfbGbQp9g0Ry6i4BDDsrKmlE5babWA4IFvMxdcKumn+OobuwcZRXgpQ7Bqc8HqCh+y
 o4cdasVof8zG3QkypmjqVUzCCMZ51HR7bRxal4GjvrvLTPo+U61FvnoTPJjy6oCv/OJsiePG+go
 u5Oalee38xNT/vxExdazx2Lb4tfqvXQ8FGZ0qzOf2bxpi5EI0l+dGWhMf9fNGy0cKcYhjQ6Srol
 0kP2kEXa8Tm1FbszsNpbAC9H9jzP5A0vvxzDjQxRDSd0hj8bztesiscdjQd/6UzxZsXXvshtxt5
 gTLjK1cre3/51zedGwWdGuMdnr/Wxhf+cV5xPC9fXrAS2ks9xQFNxgYYIt7tqY8basFA1k0i5vQ
 cvXjAlzNkkgDskwcZ1u0zjDUY9+f+BXbLGC43jaN+/NPu14VY3T/jeWJhHSzipblldsdGg6GdXF
 98HIDtHjZkspcPBLGEH/QuOlnBvUtfpIbWNOcwGsKxFHGaGSdY8sem9GS4CCxY/5gQAqCXMQgu3
 qfnz7gOMrWSE1nw==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

__nfsd_startup_generic() asserts with lockdep that its caller holds
nfsd_global_mutex. Lockdep checks the assertion only on a kernel
built with CONFIG_LOCKDEP, and only at call sites that run. Clang's
context analysis can check every call site at build time, but only
for a function annotated with __must_hold().

Add the annotation. Keep the lockdep assertion, which still covers
builds that do not run context analysis.

Reported-by: kernel test robot <lkp@intel.com>
Reported-by: Julia Lawall <julia.lawall@inria.fr>
Closes: https://lore.kernel.org/r/20261229075333.FFM1QBbS-lkp@intel.com/
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfssvc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/nfsd/nfssvc.c b/fs/nfsd/nfssvc.c
index 156e1ac59729..d4cbb6e04c6e 100644
--- a/fs/nfsd/nfssvc.c
+++ b/fs/nfsd/nfssvc.c
@@ -271,6 +271,7 @@ int nfsd_nrthreads(struct net *net)
 static int nfsd_users = 0;
 
 static int __nfsd_startup_generic(void)
+	__must_hold(&nfsd_global_mutex)
 {
 	int ret;
 

-- 
2.98.0

