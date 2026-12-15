Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307374;
	b=1xCCV0GV70hf1OSm+Bkm9tixFxYiAds1kLCHGCk14sJeYpYus1y1AzTwCqDYMQ6bO/Iv
	 v9BzTzE943f6Sqhyo9Sbek4fMFCk9ygVHaLMjI40oN6PjScXvGgkquP8Ynq2UMKfd5Eme
	 TycqltbAbwlocde3oy58KCjI5Uagm/zRl556MIc+PosrC7V6o+36eJpI/yloFA6x4G6O5
	 pQCuKZXZnJeTBCehd8y3JZ6cUV+uQ48EUlvGux8+DGbJly5ZjGBrdYFFsXlkLf74GxtlW
	 +bDTt7aYOrEOf/6VDxukq2vNWPtbz4rb4qkHXgHovUEQeQUXdpMJL/yjxz+vUe62OkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307374;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pbhPUsVxj3TgLCCzQXTvtVmDTg0hpEXHLTo+mzpYras=;
	b=usv7HNBTXKgxMVRobe4kwRPukO+Z0S2bR/VsNabtvdcnwo/e1iOxM4wkkUwMp6sCWUxr
	 x+BpvIq4Am9+3NiMVZK8j6ChhCvOEvcBdc5AY5KP6IkhUnT14BFILOFcZeKw7m/0BVjNZ
	 S2OVmJICqBpR22Pc7ZMEbVuEUUdbpmsMi+WZAOASFdnAdg99+G8Ce44IO49Q5dDpkUy8W
	 Jz5ol2G962z5R3Sc3Ic3Tj+j2ZW2Gg9NItob2QE504JrZzTNt7ltW1hMTG7es8kxXi8/7
	 W4lEgWIrWyrDDhsqS1gpTQwpcZVeJJb0HpxhGKbEy6MEy+8c4FMIRXF/BvieDeffDcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtaFWFRX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC06C606A31D;
	Tue, 15 Dec 2026 04:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtaFWFRX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71BA31F00936;
	Tue, 15 Dec 2026 04:02:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797307374;
	bh=pbhPUsVxj3TgLCCzQXTvtVmDTg0hpEXHLTo+mzpYras=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XtaFWFRXQGYZjIeN3bfe8Yp319iRKCsdIsP5JqBGqJVA7WxGTPGMFDELxxpDBOHut
	 5oqyBFIqYpNNZppS0Jz4rxXgIzST84sabt1zNowWQStPbw6BhCoJ3+sXNDT0UYJXp3
	 MlUNph7BBZaF/aT+7OrtJaSsKn09PVlCm1ednWYr7hsT/vzojohu6/m0JmOLjCVpkV
	 otXEqe54E1j01g2jZTXuS4V0y9NRu3kEXzDSdrN39PRJ/+0zuDv9f0x43bMJz65yCh
	 jcy0Qf5lnNDw2/EcK9hf0LgsDUuf+lxWaSwlpIFHvReSW85yJ6wHVuewI5v4oyU1sC
	 xZyKJBItE+tdQ==
Date: Mon, 14 Dec 2026 20:02:54 -0800
From: Kees Cook <kees@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>,
	Arnd Bergmann <arnd@arndb.de>, Arnd Bergmann <arnd@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Alexei Starovoitov <ast@kernel.org>, linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev
Subject: Re: [PATCH] seq_buf: avoid clang section mismatch from
 seq_buf_terminate optimization
Message-ID: <20261215040247.dd7813-kees@kernel.org>
References: <20261201090627.699022-1-arnd@kernel.org>
 <20261201101314.233335f6@gandalf.local.home>
 <23f85d0b-5d9e-4728-a969-5c083a1b33f2@app.fastmail.com>
 <CAKwvOd=iZDq83GPddPLQSf6nxOaDORnAtrkxzn-BA_Nyv-3S-Q@mail.gmail.com>
 <20261201171753.575cd2ee@gandalf.local.home>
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
In-Reply-To: <20261201171753.575cd2ee@gandalf.local.home>

On Tue, Dec 01, 2026 at 05:17:53PM -0500, Steven Rostedt wrote:
> I'm OK if we take this patch to convert to always_inline, but I do not see
> it as a kernel fix but simply a workaround to the section matching issue,
> as it appears to be as side effect of optimizations and nothing more.

I've applied Sasha's v2[1] to for-linus/hardening. It marks these
three and the other helpers under them, seq_buf_buffer_left(),
seq_buf_has_overflowed(), and seq_buf_used(), so that nothing that
trace_events.c reaches with bootup_event_seq is left to the inliner. With
the build robot's mips, arm64, and um configs, 7b8cd26b6aab8 has the
warnings and the v2 on top fixes all of them.

I kept the Fixes tag. Whatever we call it (I feel like the inline issue
has always held a weird place in the nebulous area between kernel and
toolchain), 7b8cd26b6aab8 is what made the mismatch appear, so anything
that backports that commit should pick this up with it.

Thank you all for poking at this and sorry I was OoO so long!

-Kees

[1] https://lore.kernel.org/all/20261116022004.2373108-1-sashal@kernel.org/

-- 
Kees Cook
