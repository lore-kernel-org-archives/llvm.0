Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165130;
	b=YgKNOlIk+ocBYTslxC47+JbYnv97Pti32DGaq0+izfI70MopyItY9gdzvPFiVYLpeWab
	 6zTjtoy9HnbVQ9kwyC4NOBQNSlgy+e0eQUF9yQvw4Rf7ROI6HvnXNt+7rkbc4K8PyjdYM
	 mVXmaUSCa82zkAhd3MDmoZ2jWb/RHMLIyUIyiwwjrysXgA+ugDQzwJF6rtk9bw/6Lf1e4
	 O5sWfeKnIKWbaXI7TA92/xcP9/ipKzoUozCrdXIyyjm/RtvGX1LB1ohiKFR0mo/N0Xgqx
	 ijHxdGxrQNWueQ5lH+EjjWsqV1JxO8frwTbGcvEFLRERBEEXufm524pu4zBrqXokqBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165130;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=TU2MSkSyu96Z8dienjaYjWEIieM7vElbFTwxKgLqbj8=;
	b=oe8EC8+rnx24IQ9qqtVxyOBgqVL632A6nemauCChBQkEzQSk0mSfZaazt1WxJhTF2XzU
	 tCOkpZ2at/DleS1r6WgLPMrEfVgjK2sX4pGilbpeYcxjySJOO0UwdiY44pfywEK69Hslg
	 Imcnv82t5rmNZmQn+yMaIKlxVctKj4t/Kex50bW/8zAZiKYySjAnmtqg6WQ+kvg3PqPKl
	 eMv2W69eDpGfoYmK75r47Fk3/Yx17askzAfHi7IQJmEXCLCdEFegfMEO0htmXUK8xakcx
	 m0bT91vaGWgABiB5SShy/a/e25692CZlqsBHqHMbw7JirXJ5cyq2X5k0YE7xX4n26QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4pP2Ibt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E34C2606A32A;
	Tue,  1 Dec 2026 22:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4pP2Ibt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA9AD1F000C1;
	Tue,  1 Dec 2026 22:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796165129;
	bh=TU2MSkSyu96Z8dienjaYjWEIieM7vElbFTwxKgLqbj8=;
	h=Date:From:To:Cc:Subject;
	b=U4pP2IbtqS+i3MfPdOzewz4FX/Co61i3U8nLd0B39oQCdfE/JGPfOUVu40uDvscGA
	 SlRBpgKXvWTbcqUtNugR6EFC0WK/qHypdAQidcCN9h/bpnKaYfMTOMZUf7+d1gkE3+
	 K2VjkBeKpJcp0q6YsPcMQKdkmFe27jj8wDXZ4nsUX6bEyHygU/D5ahDbGZKPUq+4FY
	 A20ebzdSMlw+fgKxL5ovkbxvvxtVGBzOaatAW+aihHc5rUMSvPQqvP2r3Qb51rfjl7
	 ouigv3l6eF0dqPnZmS6nby698D/fL5UqlEhM4QyPpO9BqfPqvttLSQ4T98kyuQyRrg
	 4TsmYc5pd52nw==
Date: Tue, 1 Dec 2026 15:45:26 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Cc: ojeda@kernel.org
Subject: Prebuilt LLVM 23.1.7 uploaded
Message-ID: <20261201224526.GA2131629@ax162>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

I have built and uploaded LLVM 23.1.7 to
https://mirrors.edge.kernel.org/pub/tools/llvm/.

If there are any issues found, please let us know via email or
https://github.com/ClangBuiltLinux/linux/issues/new, so that we have an
opportunity to get them fixed in main and backported before the 23.x
series is no longer supported.

Cheers,
Nathan
