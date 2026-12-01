Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146690;
	b=KyWALDLU7o6yayDIg99yAoSUlAaL0U2ssxUa+uS9NYBVNs0H5ynzMlly1L4qYu665EfM
	 ExZ992wekLAZ7zXxrBfoOaM4t4kEML/Ie3BSpBGCziBd5H20pB8U3Y9r8VidK1dhy56NC
	 fxFFnE7IprrFAsr+809LUyPqKChnymWk/WJuptfMonWkCTMxOnX5s3Gq/QvWApBcw6Sme
	 P6YZTcW69jwbwgZbHtpgQACqSAUBpGGv4dPm+H1AtasUv+MoyO3pgMWh40N31rzYpRnFu
	 5QajZMDEfr80eE99VuWb45bHzFSQp21MVanDMgsDopQnbCBR7giL+Q/SxFNm+B4iM6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0AL6ZQCUH/L2jkVoV52AoYh+4rhxJBENMyCAlZbVPBs=;
	b=oWBXKDSYWdEM7tA1GLGXTf9dQf25Ke1k92VQe7ZdYUR5tkt6U39EFXN7gD+c4pQwPuP2
	 Uhd7PihXZzs3kJqrdspUkoclCCwG4auJD27V5Rcs69TfhLvayssAYQrSpnHpo4a6a6K+L
	 343AYDl6GE6MvCUhtxotifrPzbwiegi+nKAbNbXBiUwYbRogTBGkKDPZPIsl8WN/7rCe2
	 /Hz5Kd02wyy93+1u/PGSf+rLAaIkto78F4dVb4gypVpUCWJGjmgceEPNTOd7wPCRgCm6r
	 4OzNB5KXO1i7MHcRjvuDvaQDrSIEUhPCwAKItRSXzrT4clsDO8dUDCec6ia2fH9ir0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X61cKXw+;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A451606A338
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 17:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A451606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X61cKXw+
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3846d5f54c1so13076873eec.1
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 09:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796146690; x=1796751490; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0AL6ZQCUH/L2jkVoV52AoYh+4rhxJBENMyCAlZbVPBs=;
        b=X61cKXw+1RSmkFGUC2LMb23BDbY6RlHXYt+R64Z9/dh0OyQfeay2qOAT9QlEDT9x74
         8rpEzU0YRVAK9j4pJgHByJ8tz3WF4c0tUldqjZVziGqCPRB7HT6YzmEfgeWcPkb8kjwg
         aIHr81QhxTbhI3LpY0Z8IkVjPjk/x4MhVZUMrDIPsf0hlPfGpTs0HNiYJnvGrrFk+DRu
         8RFKpmTqFrC3f/wt84D3J1rRMuLTrtR3gNGPB5oKU2y/Zq4nTLe1uDkrkohhA0kC1cU/
         7FRQ7W/46fGxGxrTWpZwhm7ufJEXaMXCvCzjc9V5fa4tAtxk0qQjiW4U3+TpFXOHd619
         S1Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146690; x=1796751490;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0AL6ZQCUH/L2jkVoV52AoYh+4rhxJBENMyCAlZbVPBs=;
        b=RZgQbhjCle+GsWL9ATBQb/zEvcpvnGOdQg1Y4u3b682hPF1TSZCEd6ieGhuDxz4CEW
         mw3PrXpWoP8D/0JhsOPF5aRPZHjZoov/dUYLM4j7VpcR/S/3UKXi4qmRtRc/flwqsicK
         0mRmQRIIrTS5ctEWHdQx7eCHPjtbU7Frj+MMcgs75QLCYi0yjKxVx6bkE+aAhsnF4gME
         17ExMjBgI69FjNptACxPi3fHTyBB/Ee2KnkHDExyt6PJ+F1fbhvbMt5TJCiD2FDbsoZW
         r7FeZyE0mqN9eDjk4revYl33OexKgJ+vxFezWaah1VyhXiUV12GUjRRDmyE4cKZMApm0
         wRjw==
X-Forwarded-Encrypted: i=1; AL+hErGcLVYFbmxRCCD0nRVbcE3zmxrD6a1itbYyGq7ukdoLRQiPCk2Vq5BMjSR8KmGSkrmKbbSk@lists.linux.dev
X-Gm-Message-State: APuU4Z/pNk9ZQEIZJGaDZGZChGWX2TjPB7asf6tZj/WmUc5k2tVG/z3Z
	+Hom9Xmb2bY46XotckzyU5e03xV7dw2qVOgnwUoD0sAOxFSR8A2/WYolQ1Zzl/h6t5+5UXz+5rj
	yJD4JZwOxUw==
X-Received: from dyjk39.prod.google.com ([2002:a05:7300:2727:b0:386:f19c:18bb])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:69d4:b0:386:5adb:ac25
 with SMTP id 5a478bee46e88-3865adbb1d2mr29745323eec.22.1796146689394; Tue, 01
 Dec 2026 09:38:09 -0800 (PST)
Date: Tue,  1 Dec 2026 09:38:07 -0800
In-Reply-To: <CADvbK_dWxgqXMjEpAO420-E=d=0HH=jGpef0XL3GHSq0By5dmg@mail.gmail.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261119170342.1508789-1-irogers@google.com> <CADvbK_fM=xmwthLnz=j7YqRghc6ncDo8ESVYgWYeR0t_Byubhg@mail.gmail.com>
 <willemb.10dbd5ae83053@google.com> <CADvbK_dWxgqXMjEpAO420-E=d=0HH=jGpef0XL3GHSq0By5dmg@mail.gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201173807.1423448-1-irogers@google.com>
Subject: Re: [PATCH net] sctp: initialize new_value in custom proc_dointvec
 sysctl handlers
From: Ian Rogers <irogers@google.com>
To: Xin Long <lucien.xin@gmail.com>
Cc: willemb@google.com, Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, Nov 26, 2026 at 2:17 PM Xin Long <lucien.xin@gmail.com> wrote:
>
> On Wed, Nov 25, 2026 at 8:43 PM <willemb@google.com> wrote:
> >
> > Returning early on reads (`if (!write) return proc_dointvec(ctl, write,
> > buffer, lenp, ppos);`), initializing `old_value = READ_ONCE(...)` /
> > `new_value = old_value` unconditionally on the write path (keeping Clang's
> > -Wconditional-uninitialized happy), and gating the commit block on
> > `new_value != old_value` with WRITE_ONCE() avoids both the data race and
> > stale writebacks on ignored writes.
> Right.
>
> I think you can replace proc_sctp_do_rto_min() and proc_sctp_do_rto_max()
> with proc_dointvec_minmax().
>
> Then apply Willem's suggestion only to proc_sctp_do_auth() and
> proc_sctp_do_probe_interval().
[...]
> With sctp_sysctl_mutex, we don't need the extra old_value variable, unlike
> in proc_sctp_do_auth() and proc_sctp_do_probe_interval() above.

Thanks both for the thorough review! I've updated the patch to replace
proc_sctp_do_rto_min() and proc_sctp_do_rto_max() with
proc_dointvec_minmax(), apply the early !write return + READ_ONCE() /
WRITE_ONCE() + new_value != old_value check to proc_sctp_do_auth() and
proc_sctp_do_probe_interval(), and hold sctp_sysctl_mutex across
new_value initialization and proc_dointvec() in proc_sctp_do_udp_port().

I also reproduced the unpatched stack corruption/-EINVAL in QEMU with
CONFIG_INIT_STACK_NONE=y and verified the fix under
CONFIG_KCSAN_STRICT=y, CONFIG_PROVE_LOCKING=y, and
tools/testing/selftests/net/sctp_vrf.sh. I'll send v2 shortly.

Thanks,
Ian

pw-bot: cr
