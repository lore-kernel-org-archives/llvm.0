Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797800597;
	b=qVGv7gNzCqHzetfGvJ/4nTwylkKMEv0AJYeeoQ9arptslLNwqiq1jWESHYjNm5QsVmzV
	 JmcQb5WiiYW8SOm2dmuoZyE77N8/JbliIVll0jfMK6NTz5e0OFbm0Uvnmow/DyZJ+tf8n
	 hgLbYjsxNidKEn4rx0yAOHnu29ocadl4e5vqWYEST00zlzWAEm9o6feAMgaDry3wCpQk2
	 owRB1GdbkbT4C8p1LH/GXOM2GOcY0CyAVBdwXINs9oDf1jI/WDj3dD/MBStCKpNX00tsz
	 HuUaF3gmmN+uiFjD65hjHfzsnrZBuxmt+4TI51URMcqd0j7eHZ7vGu87Nt3X/cM9Adw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797800597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mW4lAwWJ0s81vVpJ7f0AmwRcArI3tNZfGKF+6t0FFEk=;
	b=V0cGV4Qu7lS9jHD9PWmrxWkg1MYl26WoRWUD2zqm4DfxjovBU5+noT3KhM3rIa9AYspP
	 2oBfpUyiGXCmKpMOHeK4y3ev7qCfFSaUYruM+/frGvmNRcxLYU+WjfefQy3dgbRc/mpy2
	 qMeLOnNPJnmlCw58DM6bIYj3iOECt9/uORiZBTfOaSDcaHyNZwO/j5Tl6dHu2SmZP8pYI
	 siQdpZbw23RriqgFjXRErBRpbifTAf1eA79fvG+tpdQI86FDV1cg1ftWGyuCaW6lGsBBc
	 CcPftz0uF2O+k4KQRXNZxQRYhEf53+/RMLlaIbFegy2qA/gxBBpXmE/J21Z0CGFGO1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHBX13Sx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB9F606A332
	for <llvm@lists.linux.dev>; Sun, 20 Dec 2026 21:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB9F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHBX13Sx
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-89d6bd67045so1109777b3a.0
        for <llvm@lists.linux.dev>; Sun, 20 Dec 2026 13:03:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797800596; cv=none;
        d=google.com; s=arc-20260327;
        b=e2Nrnfx21Dq57wQVwsKEd2sydiQlRLpuXc+iuWgYgJ64nqiq87Of5zH/yFXutGftfV
         gD2fIjk+gcsyYXLhZQBp0z+yNtE+bDjN7SAAewI134SeTnn4YpCHXW8J6cq22AqTsybD
         FSWQgpGjUbrm8weh2IBmF5l3ouXnkJv/rAuqoOaPX5rcwIuZjx58Wj01sGLH46BrM3m8
         HrK2T2uZKlZ//t2xTgoUQLDrBVS8M1W7/ol6/3GDKJuqJ1zdms0mJfehxXuusPCVXrxF
         mxAC5HOG+4hWo9el2BNqzZn4z2jHKuOh/vltbHp7iRut50NdvDocFcdvTz+/s/QZ7li0
         y06g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mW4lAwWJ0s81vVpJ7f0AmwRcArI3tNZfGKF+6t0FFEk=;
        fh=8W6nUh9NggAH5tdPummzoCmN41jcyLmmtryTkRim+ng=;
        b=pxOer8nLaYI/praL4DHSXKkuiula0dzkc5Mu90YEDqb1Z2ww9mRLTHqDCT51zcwlbN
         1HcLBU/crMyk5QTDvXYW9CR78JvXvh88PcHvfeh7Gq2rMYpG0Rih7ag9DXKOghOs8+5f
         Kea17fKDMsp0fhs6T6vk9T1F7rzCMlBkh9w1RSDxAyY1YIkjkyz3lFFUhIa3wqJVRXsR
         VVSmX9pzjYKS3bZeCYAeMnVsriNKjJvgFa0zVjTzmSMASMVKkZ7J/d7hN9pK2jN8zKUQ
         vl7++dW0gqkWomwJPJtQ+3aFpnBCrD1MKE+Mp6DqKmvcYrafaLmB/QyMCxfi9NhifoNe
         x/sQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797800596; x=1798405396; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mW4lAwWJ0s81vVpJ7f0AmwRcArI3tNZfGKF+6t0FFEk=;
        b=pHBX13Sx8OQf0tew2WhDHNk8Y+b/dNBfxoZhZxRjKXVyM1oe0s2mb/q4DUd/a2wlb5
         HCXJpHyqmGd66AEWSdFNA1BggFH+ncoFHrY8NJxQ7r+4JzufkfRshYpJI94G5vW5VbH+
         SpqUvLWvJzpFiim9z5TN2kAiClfPNF7f1swY7PrC50wpAJrqRRi7V4yTIz+2EBzvfzgQ
         RKBBaGmvXMp2sUXPLxUZ3YJBFe3KD7jDn4zrnTMYYN5478Zp3fSNgxYITs3dFWhlPsDB
         1vsugwmymGYzB2XRdGxws0zQ8aRi9Hh4ZQJtl12vT7qSYMr7NVYRTgj8deduNNUjNtNm
         vZOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797800596; x=1798405396;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mW4lAwWJ0s81vVpJ7f0AmwRcArI3tNZfGKF+6t0FFEk=;
        b=VL+goT3fQA1Ew2w4Wh7FS8IGWhZTGCkAjGkkPHaBXCarKBVvw7jOdhdbwSctfJMnq1
         29Barcr9HXt+1fd9rk4BWvYKYFH1bXaMwo1cLjnfw1wwzVkOJigwvsTPcc4x7jASryNV
         9c1ZDz+lzuZv1582HwNdNxJ6qelREeSOZqKKIisbnHfezTsKK62mwuW69qcoXdduQgUi
         +D78bW2GCOQkMwp7qM0QGpGMpgvN63W66ueN89tV+BhFiUW8+K/Pi7G5VPJAO0goqcSq
         rnVk9i0CZCaYz/3DNmSurOqwAik5i4x03r1WDlv6QOV+9guyvBt5kMIKQ07o60sJSbZX
         AkyQ==
X-Forwarded-Encrypted: i=1; AL+hErGJwhmMD0eObv030HAmXgprOA+yyQbJcVLsFyiQVwOmILXvlPHpL7m4mm4teRwDl/UTTgNa@lists.linux.dev
X-Gm-Message-State: AB4q+uFdxI8rcJ3BHDDiJrOZEyLrHvbe118ff0rvSAC6ViSFX9vUsao5
	1+H3jdY6VTggjWbeAxfnce+FD/x2KcfOXShAr+ayB6BP/WLnbEeWKu52yg/ukAgC79angszcElF
	5gPz9CrQ4r/Lc3j9Aly9D3w1HLzc76Cc=
X-Gm-Gg: AZFdTZdwvI2AnLrE2evVg6VtJUSBPR9I/649Nq34fB4DPuzyTdZ1OpiXMk2lvUAt8gA
	iS7CrgsCFaHQvHdX7hbM/uM01hmep3xJbHATkeamTlJjgwolLokViK/zWte2DQHnGPooPcSYuW2
	zBfJarWhzZYO79QsawqHUI82K6RMVVNjkBdieLs4heLwisO3xXqRkpf0kEAu5HidLvpHKS3WiRi
	y0p9B5DtDWV0oGGZtH4fhWkizk2xu11UBvChfvpIqACIJj28UNb0WQqMO00xtfWVHXBiXt1R44z
	1jMuwMciEFDsRPb5mWHeAYlfxdetMVt5MjvN7ImaYDk6fLiLa72e5H0MVbRmZDvpiq+XEOdy1Qk
	RKky/2voA5HeiaaQmxHw3gzK01rimRNsmEEVDloms4LIoI8Yzu7T1diYGLmtx3pduddQMerhjX3
	t7xxMFTwHoF4uuLDpAR6HF+NCF+KFQe/XzTyrSTtBng97k1vsNQFsrU5IgLw==
X-Received: by 2002:a05:6a00:189c:b0:8f2:2d23:345e with SMTP id
 d2e1a72fcca58-8f240bd8b38mr3718307b3a.44.1797800596127; Sun, 20 Dec 2026
 13:03:16 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211171106.2775243-1-irogers@google.com>
In-Reply-To: <20261211171106.2775243-1-irogers@google.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Sun, 20 Dec 2026 16:03:04 -0500
X-Gm-Features: Aa3M54qcJIvVJLzmvuC0KAHRk6gECdW2U9UM2PZhYgn1CSHoCkpL2SajMZSF6ZM
Message-ID: <CADvbK_dnLKzjrNqTk++CDsw__s0YhJ3dBG6zgD+DzVLqf-QiAA@mail.gmail.com>
Subject: Re: [PATCH net v4] sctp: Fix uninitialized new_value in custom sysctl handlers
To: Ian Rogers <irogers@google.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 12:11=E2=80=AFPM Ian Rogers <irogers@google.com> wr=
ote:
>
> proc_sctp_do_rto_min(), proc_sctp_do_rto_max(), proc_sctp_do_auth(),
> proc_sctp_do_udp_port(), and proc_sctp_do_probe_interval() point
> tbl.data at an uninitialized stack variable new_value before calling
> proc_dointvec() on writes.
>
> proc_dointvec() can return 0 without writing to tbl.data, for example on
> a zero-length write (*lenp =3D=3D 0) or a write at a non-zero file offset
> ignored by proc_first_pos_non_zero_ignore(). What happens next depends
> on stack auto-initialization:
>
> - With the default CONFIG_INIT_STACK_ALL_ZERO=3Dy, new_value is 0, so a
>   zero-length or non-zero-offset write silently resets settings to 0:
>   proc_sctp_do_auth() sets auth_enable to 0 (disabling SCTP-AUTH),
>   proc_sctp_do_udp_port() passes its SYSCTL_ZERO lower bound, sets
>   udp_port to 0, and calls sctp_udp_sock_stop() (tearing down active
>   SCTP-over-UDP tunnel sockets), and proc_sctp_do_probe_interval() sets
>   probe_interval to 0 (disabling PLPMTUD probing). rto_min and rto_max
>   return -EINVAL because 0 is below their lower bound.
> - With CONFIG_INIT_STACK_NONE=3Dy, proc_sctp_do_auth() stores
>   uninitialized stack bytes into net->sctp.auth_enable and
>   sctp_sk(sk)->ep->auth_enable (leaking them on the next read), while
>   the other four handlers return -EINVAL or apply stack garbage if it
>   happens to fall in range.
>
> Address all five handlers without introducing data races or stale
> writebacks on ignored writes:
> - Replace proc_sctp_do_rto_min() and proc_sctp_do_rto_max() with
>   proc_dointvec_minmax(), which validates against extra1/extra2 and
>   leaves the target unchanged on ignored writes.
> - In proc_sctp_do_auth() and proc_sctp_do_udp_port(), return early on
>   reads (!write) and hold sctp_sysctl_mutex across new_value
>   initialization, proc_dointvec(), and the conditional WRITE_ONCE() and
>   control-socket update so concurrent writers cannot desynchronize
>   net->sctp.{auth_enable,udp_port} from net->sctp.ctl_sock.
> - In proc_sctp_do_probe_interval(), return early on reads (!write),
>   initialize old_value and new_value via READ_ONCE(), and only update
>   the sysctl with WRITE_ONCE() when new_value !=3D old_value.
>
> Converting other readers of these net->sctp fields outside sysctl.c to
> READ_ONCE() is left for a separate change.
>
> Discovered via Clang's -Wconditional-uninitialized on an x86_64
> allyesconfig build; Gemini assisted with triaging the warning, drafting
> the fix and commit message, and writing the QEMU test scripts. Without
> this patch on an unmodified kernel booted in QEMU (built with
> CONFIG_INIT_STACK_NONE=3Dy, no kernel modifications or error injection), =
a
> zero-length write:
>
>   fd =3D os.open("/proc/sys/net/sctp/auth_enable", os.O_WRONLY)
>   os.write(fd, b"")
>
> corrupted auth_enable from 0 to -29894, and the same zero-length write
> or os.pwrite(fd, b"1\n", 1) returned -EINVAL on rto_min, rto_max,
> udp_port, and plpmtud_probe_interval.
>
> Build-tested with LLVM=3D1 W=3D1 (-Werror) and -Wconditional-uninitialize=
d.
> Runtime-tested in QEMU with CONFIG_INIT_STACK_NONE=3Dy,
> CONFIG_KCSAN_STRICT=3Dy, and CONFIG_PROVE_LOCKING=3Dy: all five sysctls
> preserve their values across zero-length and non-zero-offset writes,
> reject out-of-range and negative inputs, and pass concurrent
> read/write/ignored-write stress (including multi-writer contention on
> sctp_sysctl_mutex across auth_enable and udp_port) with no KCSAN or
> lockdep reports in SCTP. Also ran tools/testing/selftests/net/sctp_vrf.sh
> (all 24 IPv4 and IPv6 tests passed).
>
> Fixes: 4f3fdf3bc59c ("sctp: add check rto_min and rto_max in sysctl")
> Fixes: b14878ccb7fa ("net: sctp: cache auth_enable per endpoint")
> Fixes: 046c052b475e ("sctp: enable udp tunneling socks")
> Fixes: d1e462a7a5f3 ("sctp: add probe_interval in sysctl and sock/asoc/tr=
ansport")
> Signed-off-by: Ian Rogers <irogers@google.com>

Acked-by: Xin Long <lucien.xin@gmail.com>
