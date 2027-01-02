Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914972;
	b=Lj+L5AimJNfFZQK9C47Q9/ehhpFtcMrqkGJxlPQbJVhFg3OjbgDB7BIG6yO7n1XnjvD5
	 fadobfLfbGN0bbTyNTMVXao2D3IrqmQEOIg5tTcuaA1xkQdjlejM9RrF++iaz3nip3D3Y
	 ZaOIwXMt1xpseA0L7yDOPobEgv5d4vLM8LWTuVdslgy3iHFcc7mNViFMaVZO2irzr1rjo
	 O1Pl6tw8WWM3G+bSUNa7I+uxbyRaOudTh0gqGmh4l4ps3nZXy1ElfdSHbPihKPdYTmo1/
	 KaNsy4s8vJY9G6p3IqtRIsm3dO1fCO/J/yFIm0RHTMPxYjM/jtat5RLJGJFsSHThv3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914972;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=y+fje9aTKu4/rGfrMUSy+jJgreekbD4L3adl5Tgl+rM=;
	b=zLdql32fg9IKHtV1121cxcltnpxA/ooB98x+cGmAFIQTVzRDDvwHVdAFIBKzYN4+D5Ry
	 JIGGFAfN2jhEd8ordNtbWQFVY2RTZKyJMRE4Gh0CyeGq9XImRIp5YxqPq6+N9h6UBew4/
	 tLkJz0JMjyPtggy7+W7JpsuUewQtFvq11/xJvoC+ZW31wgn5HlMZCKGtrZpKu2T8ZFTEm
	 ZqWBOEZ1bxkHdJujSYwj5hF3/UAUqeDuUIr452eA9zk/v+bo88dMvSl5pIoksZXsTNljA
	 TqT1ywLjAe0WdScIruV4dm6B0KEvziGnNGDLIAbQkhdNT4YfQLSam3WERg1d/NDPRjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDmK59A7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541DF606A31F;
	Sat,  2 Jan 2027 18:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDmK59A7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2478F1F000D1;
	Sat,  2 Jan 2027 18:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914972;
	bh=y+fje9aTKu4/rGfrMUSy+jJgreekbD4L3adl5Tgl+rM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RDmK59A7BBI7ql7qRtSfmdtsrKK5qMNIPIxa4rxzs4J+QkLyZ1kMGUbtIPA8i+aRA
	 r9pMSnPsAgMBb1NLNNKrBQjxVsCqcn7PpVvBqnlcXHZ1Kn6nNsxy82gT4drQw+WMx9
	 lOWgbU5g2UmYJeenoNGfbtUeny7Equp3ugREA4HxLwO7ld+7ghDK6s95GWpEsZ2WVw
	 H9oVRMmj2zODGiI8WArkiL240ug1R3KfFpEiQaNbQfxrUg9keQ6/GvJpApUo2lGX2o
	 8B1jdK5EM9VrzxzdhxlN8gOT27qxtgDvc/L/rk1tCmeGeA6Vj3nPcks40wN8Lp0FIj
	 uIoJwVJ69hxCw==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:46 -0500
Subject: [PATCH 27/27] NFSD: Enable context analysis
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
Message-Id: <20270102-nfsd-must-hold-v1-27-10e1aa1d514f@kernel.org>
References: <20270102-nfsd-must-hold-v1-0-10e1aa1d514f@kernel.org>
In-Reply-To: <20270102-nfsd-must-hold-v1-0-10e1aa1d514f@kernel.org>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: linux-nfs@vger.kernel.org, llvm@lists.linux.dev
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=818; i=cel@kernel.org;
 h=from:subject:message-id; bh=NOlSsADLux+dk0eV4MT6UUg/+0AfW/S/7/K0BNUsjv8=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNws7lTgE5mzrK0KzXV6Wdr5h8+37YSnA+7K
 GQhjCKtiDuJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l4atEACH1OFFir+Tot5+lybgMUNtrY52tjtQ9ozJqiAN+68WfzeZTbMqheMRsx0r+UFOfO/QdCv
 6k9XPcsIPUpnwHbZKNKFTjiQ9FUOCyw/OceiXi4ksk08aqQCmYCEu7PsWEvmnN2XkHhBMiDXdDq
 FalunnD3rLC2paZSy9SCTy1kRAYXMbh1FaV96AIv/HmYWxHD1rHwGQDZFtnexNMx81nc72H5io/
 5RjiMtup7HUoPtLhTVDlgxOFjdk7613892Q++Rd3rONJzpR5hgkSutRg97v09NioBky1uCZOHzg
 D3TlY4kkgX65HCh0Tt4AhZmsNplfYd/rHf8aQzd4nRlXbBJCmL9E4Ub3gGCWEjQS22V8akBGbBH
 EfX3UZSpWKodkKSSiQECaM+L9p+1O/5Absfs88fFV3WG6HeW6Yy63p/A8TLNH7Qjl1L85ICVc+4
 FD95BlNz2G5OM0ip7el0w7P2KAFYr7sBklPC+33bIQIXqG/Rc0Bm6WZBDbhRojT8te/VkT9cBzT
 cuXC28imkdBgMwjU8n7mXc1vydxfRRMBrUPlTI9dGnexdd11LwIDDqT8ZfvzW36VQD87f0jEBMs
 SY8QN2RohQQKAZ7wwuDWzsHxGsbpyzfkoWnHrfe1rhM5yvD9UScaMzJD7vIRzJo6joYJEfS7xPP
 T2oB5cgKkW9wRBQ==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

NFSD's lock annotations are checked only by lockdep, at run time
and on the paths a test happens to take. A kernel built with
CONFIG_WARN_CONTEXT_ANALYSIS has Clang check them at every call
site, but only in directories that opt in, and fs/nfsd does not.

Set CONTEXT_ANALYSIS in fs/nfsd/Makefile. The setting does not
reach fs/nfsd/tests, which has its own Makefile.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/Makefile | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/nfsd/Makefile b/fs/nfsd/Makefile
index ad363fabf85e..0d236c59374d 100644
--- a/fs/nfsd/Makefile
+++ b/fs/nfsd/Makefile
@@ -3,6 +3,8 @@
 # Makefile for the Linux nfs server
 #
 
+CONTEXT_ANALYSIS := y
+
 ccflags-y += -I$(src)			# needed for trace events
 
 obj-$(CONFIG_NFSD)	+= nfsd.o

-- 
2.98.0

