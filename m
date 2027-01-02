Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914959;
	b=lOxyKdIgzqv9y5F0/FgvRifIGeXLRM0qWdwolNNNxoQvmpUGp0pX5cCS12439zOLTxuP
	 yL2lEJHxr1ekusITYrm1nzILnL6FMLGBe9C7orAqsfgu+6jnRO/xQt4xEdN3nPoGKZ/+9
	 jN6HjRw9a3XnHN5XrTTmika8lus5R31+9cv9gBDb0JDPtARxOGmQn9F0mh6ZuRaOhaWvt
	 i25FDMphEjFRKw67dJ0BAdiFhQwQiXbkfO8dSqDLU4PVeDQbznpR4xZf+XC8CGXpn9kE6
	 HKt2fPDpeaDZJHVL4b0jBLmt4+YqktTTnORLS/tcF20IPguJNxW+M/Kg/GxaQd42I7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914959;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ejCKwuvmnrZDxLmEPulVkY7BPgnv9MAsVSmKa4MAdTo=;
	b=be1UqmR1xWZSjBijjx+us0+GBZAlKiz4j9IxVjfxOT3zitkKnIkp3jx20xvYl4PTRTMP
	 BSOcwQez8hVcliyP2HXsA0daOS58dpvaRzyYnvnI8u3UqLK0AdomzzIHbXsDVDjrPyJL9
	 V93q8sNf4VdreGYP71BZN5DeK+2BapjS1tSf0ZGvs7Xu8KFMnakKL2f6KcBiVDehIMrXL
	 NjP6l3gVwUEHSI2tNpxcf2JhdaC+tdl3tYj2jy8XcnbUt7ifowrhLYFxmIP4I4k1nwv5E
	 AwzfLxxVmiTFsJTfZKIjyjdIUUoSWrML+/FxqPWoGYjCWj8DMx3q5QVny2AnRxjd9QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EV1y7NB1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175C8606A31F;
	Sat,  2 Jan 2027 18:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EV1y7NB1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D505D1F000CA;
	Sat,  2 Jan 2027 18:35:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914958;
	bh=ejCKwuvmnrZDxLmEPulVkY7BPgnv9MAsVSmKa4MAdTo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EV1y7NB1rS8xLsVU47rmqL0YCmccyIutDvLOVlr1+tmoOG5mdL8gsqYwlxRLZZ/Zk
	 BJERCFcFMBYJUoI5sc5/cS7wBhvhuDCvHOTSU6pw5kuTU5i8Oxs2RGorJA0D3MHMVC
	 vzGoKZRk3lWLLlpJ8+uKMO/f6IsvcTD8PAW6s2VTCWeAKLlawAAwtjctin9f/hJYHX
	 mX0QBaWcbOBvoxOgX+a9DE9sGDyrmQm465gKR1VcXLHhVACPYFVfy5d7tXeN2a7JLo
	 BMYzb9DxPp8F8989MP9PKwtQNYfGSWb8xldrg6L994YEa0h8XvJa3thFQFpuYD6jp6
	 1S/W0UUg8RGpQ==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:37 -0500
Subject: [PATCH 18/27] NFSD: Name the seq_file in the states_start() lock
 annotations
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
Message-Id: <20270102-nfsd-must-hold-v1-18-10e1aa1d514f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1449; i=cel@kernel.org;
 h=from:subject:message-id; bh=yi2IpobsmCF54LLhbo3Zt4c9yuKDu6avxAMSkwefjnk=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNwY9qbhxYnjDTTAYL7MaGVB1SNMHvIk4Z49
 EvYaDB0N0qJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l7H9EAC3VTDgS8PA/K86MNcBgNqaAwWZ5MmZhtYUzp+2W9dqACf3kBTyRi4ZnCrfCsbjwQ/cDRM
 PWItJXdSuK5W+6EPNLqdS0xIRema4oxY3evGY2JOoEASWVH1KkC2oSp9LmdaR+Ag/HxXVRoTa8k
 3YtD3zIpTfk+NlicSWYWzk4sMfZN57l5/BCRFlEN/snAI+322WHpI41BT5JcxU0nQVgNYWBmqny
 AJ14w/uoBUJPiavxGVmnHhZ1Ar+wWlB+usJ8NdRyzqpZVcD/XlpLhmr+ah7H5ia/hE8LKxtwPOi
 CbTlFuFA4VXQqtDnnsJHEpotor2VGZQkUkAvSYmzqUOnkcr6C2PWAhyz/hRRXh2RL8bQRC1h/Cx
 aQFWroMrTRIj7y6MxorPlk/5JFh01yd4b61UDni4a6OHmZfLtTKfqFE+5/o3RWqVlch9HTTzR0r
 Sx8vkhqN7gkqJwPIbTuBBPyT0jgaA5U+PCPOG/FUDsrbfDvlSewcTdc0j+HmTKLNd3or665wggu
 r7cfMm79P7WrAliUwHouBSCnlVabjq3kT5/7W9pO3xba4rxvwds74S7bWdg3OY+fzyRkxnoHnxQ
 8KF/F5pI5p91DZHFmVx6Q/1iERRguDPomkI04jThYKllqCOLRrhsY+1h93Ix0nr4te0cv0tiRmW
 iBaNPgRwXJ/o10Q==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

states_start() and states_stop() are annotated with __acquires()
and __releases() of clp->cl_lock, but clp is a local variable of
each function and is not in scope where the annotation sits. A
build without context analysis discards the argument, so nothing
has reported the mistake. Clang's context analysis evaluates the
argument and fails to compile nfs4state.c with "use of undeclared
identifier 'clp'".

Name the lock through the seq_file parameter, the same way both
functions find the nfs4_client.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4state.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index fe8ee6d97763..0c3f3c9b625a 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -3421,7 +3421,7 @@ static int client_info_show(struct seq_file *m, void *v)
 DEFINE_SHOW_ATTRIBUTE(client_info);
 
 static void *states_start(struct seq_file *s, loff_t *pos)
-	__acquires(&clp->cl_lock)
+	__acquires(&((struct nfs4_client *)s->private)->cl_lock)
 {
 	struct nfs4_client *clp = s->private;
 	unsigned long id = *pos;
@@ -3447,7 +3447,7 @@ static void *states_next(struct seq_file *s, void *v, loff_t *pos)
 }
 
 static void states_stop(struct seq_file *s, void *v)
-	__releases(&clp->cl_lock)
+	__releases(&((struct nfs4_client *)s->private)->cl_lock)
 {
 	struct nfs4_client *clp = s->private;
 

-- 
2.98.0

