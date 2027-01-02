Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914941;
	b=If0d1ogXUO11k2lVYN8VX827frk65HVKJBkFv/CkajajvshcvNBdm5hIm4Snu2+I0BSD
	 AD+KB3d9sCeJziSHrE2EdfRQkngLGu0KNwGpmPT1EHEkEvHaV95IX7Mh5zRSDrIinhFrf
	 F54QvCOLk3vxO/nZeYVEoYbrIqoBz61p1iGSGRqFaSGKvLcHJZtwrmimHGn1otGCWvJwb
	 KUFncqKuXuG2z/PNLDqEPZl+UCHA/LuyYuHthJBnARo4gZqElvV1OKE2EKZOBCSMI+2ew
	 zxKJ5DEo1i4Ae3VQSixLjVkk3pARs3Jfbi3qf+D1HI6jm/EPeWWRg4MBWEMvdyksu1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914941;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jK7gMqZ4qZIRXR0PRZ0Cc+JJZziI7wHDoxD+ItYSsD0=;
	b=rNYIAbx8ETGAo7zRwe1ZI7WKaviGf/wAS2hpSMkVSoTWt4XFNM6yKu6zuDdAyE4S5nSR
	 GN/pOPTZZrIGRuQ1WiC/3Q8SrPVUgWLD/R9pAYbxTTFMqsmsp17Ge0SXCo0JvdhX2hp8Y
	 PT4Uqn9aHwmcrc2fiXvYNRlTU3U/b1oR3ot7qfP8Y+QtytX/EZpLW+Ds9vOLxQkdlgr0T
	 MDlNhDhT4gAei3pWb/TJNK/joMLS7n5EhU1vpwLGJ6AyavNIePcafqGyCc/jvZGELREgy
	 2GqmmrhZSFR5u6OX7aVMzRdjCvN8Rt7IVCZnRsssdJ74WZXyVbqwZJZ5TETSg3jCLWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVNbUdtH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A25606A31F;
	Sat,  2 Jan 2027 18:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVNbUdtH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CB111F000D0;
	Sat,  2 Jan 2027 18:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914941;
	bh=jK7gMqZ4qZIRXR0PRZ0Cc+JJZziI7wHDoxD+ItYSsD0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cVNbUdtHfT8wxJal02x5Yub8BzIwnSVMJLqI+kq9jChByg+DRZWk5JFsY6YVWp95l
	 0I94NMOf0EW1ujJqK1NIZ9/ViNHOZTxgZIqDDxAV54y1tv2ugN11om8zQqe1ZX2+QC
	 tZJ1BoWD8Q28N4/EU7m4M6XHrec8laByIaEk2bbvVoEwtLgeW89YnYV6hah2UnwS6/
	 GynQWDD8JXu+wh2Y5pIHZ/8DrN+hswOv7E+mVAmu5nfj5GauIcYpuH5WPO1AuwpNww
	 wqi7rMtkVJysv8BLzpLaqzjyx5S4fke6hd4DnDh0ymT0r07jsJ632fIz02+Kgs8ObA
	 xLbOUW3z2rctw==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:25 -0500
Subject: [PATCH 06/27] NFSD: Annotate nfsd4_fence_backoff() with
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
Message-Id: <20270102-nfsd-must-hold-v1-6-10e1aa1d514f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1110; i=cel@kernel.org;
 h=from:subject:message-id; bh=Sri0TzKgwuV1gnmKbgS3sBSTZtuwKbYt0t3H/lL/voM=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNwaglHfLn+TEVxB5/DCEh1X4T9MXUwesNrv
 zhidCMiLc+JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l5nQD/9rACuay+Y7I/8JJNQKLn90ISq6j1uQxGd6eH/pXiBQ3fPG7T7aqYaSeTX9ZmSeVD5MvT/
 zo/zhBPZI5mfSDCePTeajZIXz6vhMIVmOdU0U2UM8N1U0NtA9QvTX2ySH243WFDUbc6Wb2j6UjY
 hJS6Kl7gqoaUdICNQsPyoTRgNmsjSFYVRvTnjNnTSmF8Wt5NX+ZCL3FH3SzLHAn6CaLhbzt4Tr9
 hV87zIyonBo5fEvFm4NiRzoAGKuF3wRpRBJbPXCAIJZ76UH1zrO8f6nwSKv4m1pPfFMBmYi70Kq
 kSIO8MB2tVL+q6nGSNg3J4Bmle/CWZcP0SRlriq4jscelVpVfvEXQok2/5FvsjFWu8vFSOEXXxC
 1GpAykEI3D05CSi/6xnNXrmy24vbGiv16+hqLHX401uIlRgl8DJEw+QQ80d32Qo/i6XXwR/ow/O
 xzmQz8zX6TMtTIWyyvSgXYXNeZkIM560es4gZ5aF6A+hCMGRrxKwFy5GAtXxBxgZu3VGgp823jj
 fjN/UoX9Ot1ewnkcIljtW3g3tjvphnUwrSs4hJSosiC8HX/whCINsM2/LFNJsfM6muOf3JpCrBH
 VCO/ASXoZGFFFZwRDVRCzwZX6Ylv77hs4h63U1U2hCk3oThjDaTAMOEq7RUtQF60aC9Ubc3rpG3
 /dRUZBe7pCALPHA==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

nfsd4_fence_backoff() asserts with lockdep that its caller holds
ls->ls_lock. Lockdep checks the assertion only on a kernel built
with CONFIG_LOCKDEP, and only at call sites that run. Clang's
context analysis can check every call site at build time, but only
for a function annotated with __must_hold().

Add the annotation. Keep the lockdep assertion, which still covers
builds that do not run context analysis.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20270101011652.OSE59Yrz-lkp@intel.com/
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4layouts.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/nfsd/nfs4layouts.c b/fs/nfsd/nfs4layouts.c
index a48fc7aedef1..6eeec0b3fe4e 100644
--- a/fs/nfsd/nfs4layouts.c
+++ b/fs/nfsd/nfs4layouts.c
@@ -1234,6 +1234,7 @@ void nfsd4_stop_layout_fence(struct nfs4_layout_stateid *ls)
 }
 
 static unsigned int nfsd4_fence_backoff(struct nfs4_layout_stateid *ls)
+	__must_hold(&ls->ls_lock)
 {
 	lockdep_assert_held(&ls->ls_lock);
 	if (!ls->ls_fence_delay)

-- 
2.98.0

