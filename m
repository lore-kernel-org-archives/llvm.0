Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310006;
	b=BfeuAubnm1s647ZkAhEXYcUrCCWtRHN6/A8PZtvv6Itdbsvix63mmBIENw161Z9smjk9
	 AE+MgL8G3s3eb1Bd8gIrtN6aKrN+YIrMq3sOdhWs8QfYVq02SugRXfyLOmK/Z4LK0Vk1N
	 qq8Xv2H98smE2DrqDlyNpBkDvPDUeMa7YZWMvUsuyd8NE+zA3jNOTrtLTxr7i40Xviqit
	 FeVd7ob7TeCuVTD+oAzG/8gXkzcfbDm0CVxT3D8IDHA6Chiw0QZxL7tBLRFLmCHzO4Lc2
	 YbNxyKJb6lbS6XnG3JxPQi/GCkIM5JKf5gZXCCqR46Jfi9Dp5oTV8AiFYOY/Ekb23OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310006;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=A5yKQXWMwht1oU54NaFnAA+e2o/fnmLyLfGpM9SVLII=;
	b=pxqI4bg0HLknqoTdcr73fgZBOtWS5CPXToWB6wKnzixmYdmVUnjBO973H6LAPRsLDm5N
	 fEjilQu8hO0chgBYedmp5i1FesQH/Hl0YdVuJ8BMhQ8Qnremt8XwFqRchV5EN4nbHvCXe
	 NN5ZGtXb6AP7EDVTbs6OeGDl3ZDk0JD6AUEZRcM8wj6p0Jt5nynDbJUVX78O7w87pLSfe
	 RV+o+jbMqzphM2YK0laSIESPwDUIP5uzqGoaPMwJxoAh40N6fGL8E1Cng0EHs3kGK4h1X
	 7WYcPYpkiVD2q5v+J8moXj0ruT0kblGuYAE4W7KkshjiTAs5zMYL4iCBekiMQvRe+EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJTzPVlC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814446070AAF;
	Thu,  3 Dec 2026 15:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJTzPVlC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B5251F00931;
	Thu,  3 Dec 2026 15:00:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310006;
	bh=A5yKQXWMwht1oU54NaFnAA+e2o/fnmLyLfGpM9SVLII=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mJTzPVlCVkopKFKE7tZu7n2xlwONKy9DGOVWJqpdX4owhi7FmVJdN+MQ4FeQLmvUf
	 CxOB3x9AuZ5weLirv2gB/eFgrc2gSvTkUIDAW5+nDdwpM6ibA5wvy1no4jP0xH314m
	 gdF4qEB/+wzNXb5Dv9kic92jV9oEEZeRR65L/QfI89S1gUPZjBTVFUHRAbJRqPrj9N
	 kn2yNia4twS/edxqFBC9mH3ZYenU5dUuJOVZ46ef3lbQIaxlyV05OYameikPjpcBTf
	 1+yo7A/FLReotR8MiAHWZ05Ux2LzndQ2Pq150MiXyZjgQkiGXTEgQIm0/fFJFzUkMl
	 74URz3MyufckQ==
From: Mike Rapoport <rppt@kernel.org>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Yao Zi <me@ziyao.cc>,
	Han Gao <gaohan@iscas.ac.cn>
Cc: Mike Rapoport <rppt@kernel.org>,
	Han Gao <rabenda.cn@gmail.com>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	kexec@lists.infradead.org
Subject: Re: (subset) [PATCH 0/5] riscv: kexec: fix kexec_file with CMA-backed segments
Date: Thu,  3 Dec 2026 16:59:53 +0200
Message-ID: <179630992111.2072530.6357324258898333104.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
References: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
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
Content-Transfer-Encoding: 8bit

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Fri, 23 Oct 2026 15:33:13 +0800, Han Gao wrote:
> I ran into these while doing kexec_file reboots in a loop on a Zhihe
> A210 board. Things mostly worked, but every few rounds the next kernel
> would hang or purgatory would spin, depending on where the segments and
> the DTB happened to land. Most of it goes back to segments now being
> allocated from CMA, which exposed a few assumptions that no longer hold.
> They are separate bugs, so each one gets its own patch.
> 
> [...]

I'm taking kexec fixes via the kexec tree, they are relevant for !riscv too.

Applied to kexec-7.5 branch of liveupdate/linux.git tree, thanks!

[3/5] kexec_file: Honor the segment alignment for CMA allocations
      commit: 36a58e95fd36c4cf6b052210df5c7c20cb045b8f
[4/5] kexec_core: Clear the unused part of CMA segments
      commit: f37797b0fc77d9813bf935495bd5d9c025f54b9f

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: kexec-7.5

--
Sincerely yours,
Mike.

