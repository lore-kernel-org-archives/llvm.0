Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914965;
	b=PKmmVJ0c7pxWKQ/mdRDqkCTlsrUHV3KM3t2iYSkrc4ewV/uquWVFO/Ht3KIOxJ5eBgYw
	 A6GiHABU9HGjCvtbVu5+S6oGAnfHytBJYLu2gXc+BfcNKkCrid9lkVEZcGMfSFb5GSo2L
	 zFZ/V798pGPPFMEsRXY5kQc1/jGPMb44e0whXxkgEg7ilvkKbB0l049Ivwn0Mn9smyN2R
	 /eE08/cj18w/IaWjbDBrjMRIz3vy60C4h2j1mXipDIQ/RBXRNKZy+85qSM5JidoUvSvqR
	 ySrvfZYIWi2SW1geyRz7GATzngMI7p/NHpZNmnxZhf25ezcBqDY0cSlUsEE8amh4zjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914965;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2SFwm6mEQnQIugrOOFNHPvhkLgUH+gip4PtvXWiq06k=;
	b=gdIL1sIK/K9vkqhdNfeak/xFn/dgbccjPQdibc1UHn628PumdWLObiITFpFrFP0SkJCG
	 XkM5iGP3weIUDqx7J958Kx8SjJGqUZYP1FOVXB6nT7GRzXBREO5qxumQlY0Kp5kVLEkzE
	 4n+yQGmcX5fn5x0P+KyGMcqQ6yGATKR7K78HmNSFeCYY5f4MoBFo/UHl4A0KABjNLfGkA
	 JP5/40rXKDsQbyvK9v4SBF/EGJX9W3UZYqWvCjNjepaheZHm9r7gv9Rdug3UhSFxSI1tY
	 yT5NO/iYdqPJEIY9SOzn8dj2CSeJ3U2L8yS58g9I0xMS45H5o2LC7nJkk1ZSgZp4N7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=edJIdO4z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0234606A68B;
	Sat,  2 Jan 2027 18:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=edJIdO4z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4F7F1F000C4;
	Sat,  2 Jan 2027 18:36:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914965;
	bh=2SFwm6mEQnQIugrOOFNHPvhkLgUH+gip4PtvXWiq06k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=edJIdO4zBf6Z9Sb53y0qApzaGFgxOMf5pJYZEloEOPYdNV8QrU4PSE8S07PLvP8GA
	 kf3RM+aURqLqnBZCFtq4RovYIwY3gGOlsXCIMk9+ERRJZN5Hs4W05wbzlaiCiRUj9m
	 95WXBrnN6GyLxW+A3b+0DHmoD3x8BosVFIJ/PIc6jtJxGSZQIOdPbu2ND58sWNC58/
	 V02YT/41PErt4zKeC4f5rRTPsO57WafjV6VFToha3WmULVASKsjrWdDxG+RIW3AUbR
	 OqNzRFr2uwqtEncdujIn/qF21otyxpqe3ujdjlUe8im0K7KhB/Rbtl22INXvhcwJO2
	 YDUOnAoqXbS6Q==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:41 -0500
Subject: [PATCH 22/27] NFSD: Annotate nfsd4_preprocess_layout_stateid()
 with __cond_acquires()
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
Message-Id: <20270102-nfsd-must-hold-v1-22-10e1aa1d514f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1304; i=cel@kernel.org;
 h=from:subject:message-id; bh=Cq6odygaADt7k4qpBFEeZTRD9vDsfgnnIoZ5YfTZEhE=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNw2Ahims6346csOZSFkymI7+CSKjMtQIlAJ
 ie+ERk/I6OJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l7nSD/9DSEiU301iIueBlBDGMn+Uomssd+VgWpyqknvgPdQWm/7+p0QARNtpUcMSabXhna9I7yY
 vzUIEK60dU5cM4NK5ZVmpft7fCUwtKkFrj0j5+Vv2Yim5OsXFnsnHFN5yPkKpj75YPvxclvd23Z
 CXvTGO07A9DXQNrfqo8DTpKVVs5fPOujn/nBir1Djg+UKxTyassPvsqx/aL0gL3gSws9qmXCk5n
 Acc6SMx/r0pVfLRMMRXwkX+7qrdXEVpeczlnlkLsSYJwLE4NiG8boGo3waiJ7VYv4TLrjV6KLv8
 vzgaAGg7pPUcqSaNwM0pgd0HLZWC1KkYUq9GcTphK8yvKzgmlN23ZW2Bj8rGbUxfUA9RveJfx4S
 9GTFRF1+7uO0q2lI2CbMoUPQo+5hsdqwNTo9kfv1iUJF/rauhN140iWJqr4eJbII1a1tHBd8ov8
 r7i7QeLKMosBNsJwx2TbGVIZ+tM8hQgwF/dTTCiHILu3GMn3Mc4/RG48n/wj7YYSbZunN0LHEuA
 ec2dISsjV5A/xRikubvKKV2Rt3QuA6AxAQRDbKDj6H6Nin5TArmZm9L87oPZ5G01R2uleBkf4Na
 dyzFZ8ysyJkTGZ/QPeiJAPUp8eeZl8Cx0haODaCqvJAxj4O19NyuW7f2UMklFzseHqHUc5dWiAK
 XbC62hllqwpmwWA==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

nfsd4_preprocess_layout_stateid() returns with the layout stateid's
ls_mutex held when it succeeds, and its three callers release the
mutex. The prototype does not record that. Clang's context analysis
therefore reports each caller's mutex_unlock() as releasing a mutex
that is not held, and reports nfsd4_preprocess_layout_stateid() for
holding ls_mutex on only some of its return paths.

Annotate the prototype with __cond_acquires(), naming ls_mutex
through the @lsp output parameter.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/pnfs.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/nfsd/pnfs.h b/fs/nfsd/pnfs.h
index 4438cf63053c..48ea805af0b5 100644
--- a/fs/nfsd/pnfs.h
+++ b/fs/nfsd/pnfs.h
@@ -57,7 +57,8 @@ extern const struct nfsd4_layout_ops ff_layout_ops;
 
 __be32 nfsd4_preprocess_layout_stateid(struct svc_rqst *rqstp,
 		struct nfsd4_compound_state *cstate, stateid_t *stateid,
-		bool create, u32 layout_type, struct nfs4_layout_stateid **lsp);
+		bool create, u32 layout_type, struct nfs4_layout_stateid **lsp)
+	__cond_acquires(0, &(*lsp)->ls_mutex);
 __be32 nfsd4_insert_layout(struct nfsd4_layoutget *lgp,
 		struct nfs4_layout_stateid *ls);
 __be32 nfsd4_return_file_layouts(struct svc_rqst *rqstp,

-- 
2.98.0

