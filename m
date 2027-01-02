Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914936;
	b=Pxqo1lzqABwnun1An2J/R3INt27CrI5Su4GevLb8PGw+wLUP6PoJW37W3u2eoPiUJos1
	 g5vq8eI+g7fbPoGTjUqBazcdy4kCk+1mIqSOrs8n7ve8jUSLEZfH2PTFC+8ZYDYRkZT7f
	 KkjUdbsbzKI99xQoJLuSHgMbbNrLZ9Mt/pLfIu9hFdsrJv0YF86XfR+XGlRDUGg7L6zJy
	 yEbKWila6jh7Mk/5Ss7yJgRmDwAzQLCX2N95IUQmOrCPmfwB8At6bdZl6PNOJGF/jgEXq
	 3t29pTkloPIsOYypVYpeniYFFTQ6wNu2sYUVt3fhFOl9+A1fdSIzobhQ/PKBWmrhZOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914936;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dU7nIaeo1m0Qpj8z3TfjZ84q3n7n0bHuP0IEMqRcUqY=;
	b=VYHllsFY3Mg5Q7v5OMnDEYOVqI7zElBsksRPcQUfJuddmbhvopMcl1S8fqdHg5XWGnf0
	 hwoTpxk560MgaeS8ZhcL5QCHzonLVy79m06f5zkpPUDH6D3bsC43/g3y5QvDyuwhtjIB0
	 q/mGNdTsfJxsRQltZHhDyZlyKYxN38PZ0Vb6w7WGnXuWvSxtIFxcMrESbr/UaqawVqmai
	 fAI1mSloqtwjse0/+PTYGDScsxPuzkeCgXybtSTwiQA6mUX7nyWDgfwvAOZYQ3aVRNmsM
	 JVjpxRYt3DZRTqFv9Twfg3yBL4RQDFBhwSv53GZCTZ/Bx0Wtn5hSlbHTT46oNRyRR0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4+CNh0C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0FB606A31F;
	Sat,  2 Jan 2027 18:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4+CNh0C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E64A1F000EB;
	Sat,  2 Jan 2027 18:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914936;
	bh=dU7nIaeo1m0Qpj8z3TfjZ84q3n7n0bHuP0IEMqRcUqY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=j4+CNh0CAorLAiUgZj0pjJkuP3sFBUsEqy0Yum/IlVRgovq/zEEo6QNW+YEainA+g
	 uwFjuspM+jC3OEspMZkoKSmZ06RbiGGHJHZHbr/+m18VTkiFxrZa/otytNUo1v15Fk
	 Qwxw0zuvePqW50Nvgd2Vih0KfLA6sfv0Kcu82mk2j/TuOChyESCAi4TdvmviGPtR0q
	 dYLvOdEX9NkYRAwtUHI76csBjzQXW5pDLdv7PKiKvJObMP3chgqGxAKiImaOu6RFLb
	 gQuxTXjjv4zbBXNo3L/HU20KhwmpXf++EcQaUUCPPvt4V5f4pOOfsjWiKKfa5kyQB4
	 uwpMY5HtSXHzw==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:23 -0500
Subject: [PATCH 04/27] NFSD: Annotate nfsd4_unhash_cpntf_state() with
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
Message-Id: <20270102-nfsd-must-hold-v1-4-10e1aa1d514f@kernel.org>
References: <20270102-nfsd-must-hold-v1-0-10e1aa1d514f@kernel.org>
In-Reply-To: <20270102-nfsd-must-hold-v1-0-10e1aa1d514f@kernel.org>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: linux-nfs@vger.kernel.org, llvm@lists.linux.dev, 
 kernel test robot <lkp@intel.com>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=1152; i=cel@kernel.org;
 h=from:subject:message-id; bh=ro6WKmaOox0nkLDOwym3TyUO2hwCrY7yY0SC6ObfTcw=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNwqVGUy8cRpaGssyPDr5WGrQdLqkGn2qMH4
 V/OIhG0rz2JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l1MeEACs2R0bzalPTd1oEVoGD1tT/SKD014Zf9l3iWf/PVxRgJVhJM8UqrBm4B360w4Rvi55OiB
 ZtlHa327nlPmxKHDx27Qtyxk4AC8gPv0y4SsW4xu4DqS8U9t7uguNkHXdB6afB9ZqoioZf63mDs
 5TM3rHsde5PYHnccTbTkIKVTp/jL+dbDsVrpLL4A8ot9ZMrpnHKCPzpu6zVPCiSOV0JnGbGPkHd
 ghBbmA242BrIKKGP47gxcOdBT8KKkLlACFotnrBfEoGaDrpzhlEmlPpaOHluuQCjv7YyjnB5pbh
 9sUlYQjYfWezM3pirgT60Lm9QLAG5x7LcGObBTRpEgnUWaFCgmosjMRJ5pbD27Ch+73Y/VNr9SY
 IJZ6lAmcSfuyeNJ5n7VsSeeub7LiZlcm22v7IvPGyfkqvKcFVXWvDB/REBG9Y78+aYn2VR018Ij
 suip1fsVw7wpiSjBAkg36lvjD7z3uNqU95s52JCBs1O8DRiDiaXhkf4kX+P1V+XJ+ZgMv8Fw6Ni
 e/s9akGVlbC7RKNdNEvcHexcgYCFFzkd8D6HZUwEzIk5VeTDhMOAheQ4ohz2P/xNgZJR3hXxjUP
 7tZ2GG3aSmYKDcEzAR0svJTwSHCLXXOukMNkKYgCAMyx6iaWAS6HPd37K8IkihKzcr9kL/LQR44
 yx3MO5ek/gVV44A==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

nfsd4_unhash_cpntf_state() asserts with lockdep that its caller
holds nn->s2s_cp_lock. Lockdep checks the assertion only on a
kernel built with CONFIG_LOCKDEP, and only at call sites that run.
Clang's context analysis can check every call site at build time,
but only for a function annotated with __must_hold().

Add the annotation. Keep the lockdep assertion, which still covers
builds that do not run context analysis.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261231222310.krc0NxJh-lkp@intel.com/
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4state.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 53ea4bd4807f..b71593037a2e 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1123,6 +1123,7 @@ static void put_cpntf_state_unlinked_locked(struct nfs4_cpntf_state *cps)
  * evicting a recycled so_id.
  */
 static void nfsd4_unhash_cpntf_state(struct nfsd_net *nn, struct nfs4_cpntf_state *cps)
+	__must_hold(&nn->s2s_cp_lock)
 {
 	lockdep_assert_held(&nn->s2s_cp_lock);
 

-- 
2.98.0

