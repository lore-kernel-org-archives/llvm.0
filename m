Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914960;
	b=xT3tzXtM3w9C3D0vuWkxuNMcqRa6eH5J2uMMgTU2g2xpsKiG1yD1dHSs2zj+li+i0YhI
	 QQJprtl3hSlSTGH9bvIqmWpqNJZtU4k3Rd3hRrrktR6nD0bt8OVwA4XuccJm86pt4APLf
	 pJtXEg0ZFiTet/oJ9w3cpbtqY8auJZl6htKfeyBE84bv+dcC2lyz4x4+05SBWl/XIuEk0
	 jAEqd+ubdVAirE+C0X/49nO++4XPQSiF156Vt3EeSH8dlZ6qyeEw6a1YgLes+5nzICWfp
	 6hchQBEc9qNzE8p90JUbtnoNk/7euSH0CxF3+R3NGBOcx4A4HjwrEqh9STAnJm5Yl4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914960;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=q7cqXMIwCka7nALr4HFBIRJmIwoMzQySh8Wu+zhhkIs=;
	b=4N/JiV+q/83nGnvtdCkOeBfxBaBk+vFy+C8AgZL4pVwgfAb3UOgEmKg94uKHOZQ7SS94
	 j6hMQAGAHX2wNnwhoDpM7a+0ljuuvGBltgb/WQjLpHhTyzw/WvZfOokUFYapQ4tqbnbg5
	 MMqgc2wlNGw6LXKSQX+xVemCNG8ZhnAiNWckMzvoJOLxNPPmcb8NkHwc0qypwx2T1+6es
	 5ePUW2lF1qX33tdczgNRmQ36NN19jQpHwMnsKM+GWLmYQe9WlEzuixhTpLakBzdyfJrNV
	 bdRjyxhHPnq54x7WvR9FUYWXfeH2JZ9VV560YojAwkJprmSwmtJLbinYMvuUMRAVUAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIKy7Ipf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1AD606A31F;
	Sat,  2 Jan 2027 18:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIKy7Ipf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0312B1F000E6;
	Sat,  2 Jan 2027 18:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914960;
	bh=q7cqXMIwCka7nALr4HFBIRJmIwoMzQySh8Wu+zhhkIs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=OIKy7IpfdLoB68dwxS3ceG6/JeHeNxhFdt4OpVZZ96ZWGh/gFgtakKp2L5nxJGjio
	 9uqimwm3A8vmQvaQAmx4CSt9bxOpu4dy3kofXvuqEbwu0xPKIoNfhamNAWBT28Wieo
	 SUTeI6n9NMIsn78myORcPNMIEwN+pY54Ys4JpT4kr5GKsuyQvkK0ZnH3wjg+0HvkXF
	 zY9Ej/NoA/SCI/bQE07hAOp/AkFVJUw3WKDjjsLSl4Ss8mN3XoHcl41ZdHd6GAZ56B
	 zzNvwDly6GM9ZvfcNisHzfl1oR7WmKHFzJqR8diNd2aQz15/hLukGUeqFTyDirMHlT
	 SWQFetChm9bhA==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:38 -0500
Subject: [PATCH 19/27] NFSD: Annotate nfsd_file_cond_queue() as holding RCU
 shared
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
Message-Id: <20270102-nfsd-must-hold-v1-19-10e1aa1d514f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=907; i=cel@kernel.org;
 h=from:subject:message-id; bh=JO+K24d7ivfSEN9z1S7jGSVCVQFsCtDzh3IS98LwJ+w=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNwFAkxh8/Z76DzUau2+HJWuqf7fSaOioYrk
 KMgjjmKK2aJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l8tiD/9k8Ic3qM+yvlFB94AqD9SiBeCblNkv0wiCS7Fzn6CbDRj96AF57R/Y3WZP9+pZcV2oGyT
 v3BsVKlwmbGUbP4ZhbUtO4ojxmE9Bm4nnr0A8JdDxdORO9PVp0+vjATwzxH6u1xbxYBjAtO5YPP
 FiTrqCNphyC+d8HVMMnoGqXwh6k+7fqy0z9Lf8loHGBn73Fg8J04APUbIWyGxXDBiojYNvP4ryY
 BRK0pSdVnvFmdWK5FG4UFLb2JAKoSlmYzbgiRydRQ14S8mq3Vnkr7sGCf+ByWIKRjNM/vhhrEgj
 8CV9w0Qzf6LJCXjx7YWzGcsqyhYgp0BdI90maaiFFjYm3o5Yhv/4pUIY63mzWJcHNIdH92CC0Sr
 skQSfBnz9tXr9mlZKP0Zap+PwhPgC7447ovTi9t1mY8nEGuo4wwfmfZ70Dr0kNO4Z5TnezbMyM/
 5ol/t3OODoUhqfeeU9ygwX1smyWK9cFLKnNZWsAb9ejaXsIdnS940Kt0Pdo1/PZjSgeDfhOs4wr
 NCHu82twLdv/Ptih/7XdRy4nzcCTssqb99rKqFmul1Vrwzn+QbXfrU5UdRFbKR0xY9Aje9Np+91
 bZxm5ekPcA0ahUAut3Hf9Y6w4eAgCVBiCEYvrJHtnTfccz0cmjBWwmb23vogguddu9UWKghetbI
 2bDV885Q7K1gxkw==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

nfsd_file_cond_queue() is annotated with __must_hold(RCU), which
Clang's context analysis reads as a requirement to hold RCU
exclusively. rcu_read_lock() and rhashtable_walk_start() acquire
RCU shared, so context analysis warns at all three call sites even
though each one holds the RCU read lock.

Annotate nfsd_file_cond_queue() with __must_hold_shared(RCU)
instead.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/filecache.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/nfsd/filecache.c b/fs/nfsd/filecache.c
index f233173ad4b4..8b5a1e31b9ba 100644
--- a/fs/nfsd/filecache.c
+++ b/fs/nfsd/filecache.c
@@ -661,7 +661,7 @@ static struct shrinker *nfsd_file_shrinker;
  */
 static void
 nfsd_file_cond_queue(struct nfsd_file *nf, struct list_head *dispose)
-	__must_hold(RCU)
+	__must_hold_shared(RCU)
 {
 	int decrement = 1;
 

-- 
2.98.0

