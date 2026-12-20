Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797800562;
	b=sKKawyYgPwV1H76dt58LrbgWyeVAHxpYhSHFQnv101OrGem7QTxH9Uuoil1lJVk7Fxp4
	 Tb+4cJ6B5Nj68+LfD2DvFg6cYQ0Z/6ztujuyoxI15I1oH1uTUGWpOxgIlWSjxEvKjOpOI
	 nSD85WNVgVJPgT3Frolf0w3dYSkMM4WTrdFyD7etoaitA7bjqUv2HHoXxTESWIqH/JGN9
	 xRhtP67GNouRVc+iZpqqtFJ0NJN6BgQfzYhpGxIIROT6gML0RlbP/n4bbsDvNb6M4443G
	 SSGl3GkoPaZc06lcieu35oy/YXBePFxB8Kl0BbAsKWl23Y59G5A/wQmdOfda+DYsIoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797800562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1Ur5jG6inSKeetRVg9hXoGlP6Kx7sG0wxLQb8unCL2s=;
	b=GS65YBAwbuq3H8zRswzHdgsbzOYZ9I+9cTGz1doMwLVW6enYxXwY16fyj1a1c6XauYEl
	 GyyALR3FaZHn5iA30r334Lpgse6qLHQC+ZhJKJatHRB+xyKTdFWUQqmLB97HTAeQpr6j9
	 PGgPF+6E8GBuMHAOGtzPrbNq6h9GIXF/TS6XCQssE2p+TPrGP+Ixaf+jCfMr4OcYlUFHK
	 r7aG709hdDGiZtmfF7bii/Z7EGEnKfp44tYP6bY597GMs9LFZSyznH+cvOnaa5PUHbDX4
	 9kEQ9D8h+FWYfUYQsuJH1ThCQwqpcRE5ZYD3gUb4J2xCQz16x9eWNX38ZKPR/N973Qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejROPZMC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE52606A332
	for <llvm@lists.linux.dev>; Sun, 20 Dec 2026 21:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BE52606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejROPZMC
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so2453858b3a.0
        for <llvm@lists.linux.dev>; Sun, 20 Dec 2026 13:02:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797800561; cv=none;
        d=google.com; s=arc-20260327;
        b=AgTHETzUjfBKGN8O19HDpKhayKqxd6z+3doGIv7XyqSo0vtnGCyOgIpQRJnqjIe9P6
         Gunc7ffQrqkjde8Q+Nq+UJ1ESAnCEus9BWMpsL50fb+Vs/KceMxUbOFmbkJA44gVtd9u
         7CQDDAzFXugByCqXeUS3VOcdydNwDEupuwzJaQ2/XpO1bztBwz8dVwZKBN3HkdS2Bj/E
         UdZVKpXngBTDeXPs6k+tgJtbPuF65pegIOy04p3LJTQ4oobxxCvATq6OI32cAhzNivM2
         FWY2vFkdXImi4lXbNk9WWRX5c8KbUKzuvbLLZq/cEzlcXnRAanXjbUgMkzxi4x/AVOan
         kWYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1Ur5jG6inSKeetRVg9hXoGlP6Kx7sG0wxLQb8unCL2s=;
        fh=kZemg86Nr75WdZB0tTwOH1/SBAM8HGboE5dtGaRX4wY=;
        b=fuzZ6RmaBTKkebTJcTvrc02XmCCHx5oWcMR1LJOSgikFTWXReBogjYheRxxXuMB9B2
         +drS2S1m+klhVxxFCUs9Jn+HRxrYIm0BzY1OHp6/C+Ij913C1xyDOpuMcu3+8e8J/rF2
         np9nq8OOB6pnCSoaQGtzxX3QP7x7sJfXF6O9z0Fc8Kf7WYAk0VqcCKXHaISU2ALlx68O
         prjs5GwtLD41PVMgKtHL+Vdxdvkcic0itgWfZIETIX86dJuET3nWnhrdVTL1LAXZ/5h6
         M5/LmsykskfiVHGjaBS50itpegcS9zxTYC1wDuRO+EabM/H7Q0gFJIcWTwDu7YW5My5D
         Ax2A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797800561; x=1798405361; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Ur5jG6inSKeetRVg9hXoGlP6Kx7sG0wxLQb8unCL2s=;
        b=ejROPZMCi3jRrci246DJXuJ36T23GBUQtEslQ91kbgu3GjwezZXgwM0OD2lMjdexF4
         zhSYvPnprgQpo45Bx25Gjqlhx9xepxc1Tmn1LxQzjaAAyShvnQDLkLX1MNIkmwjXRRF1
         nfmu68g+GYLoiGfgRL6sPvRLzufquNUomaamhZz0zJGrg68Knf7pYeYdIO7XGvGh+Oyv
         TGmUfOeBWdwfsC123zuO1uB0lwKGnI25Qa3bZS+BkvPvXCTW+2806zKn3kmIK83mi11C
         3c+fHkwNutKnJ/x7AkxGeePKY2djdRvZvNj9dGPtic77boHEFGwOGwFOt5+A1RP8dgfA
         9s3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797800561; x=1798405361;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Ur5jG6inSKeetRVg9hXoGlP6Kx7sG0wxLQb8unCL2s=;
        b=0acSZFsQGn6ix9wadz7QHfhxA2IOItPieRW045ZSMiKfmtwE3iowYA5l75aB7xr9dQ
         jzr0gRjRo3ZhYJd5TqnNyqWo9llz7iO6rBjWvOt4tLMX4Rs9DuM7TbJMBUPAQLHrE6A/
         3ORUTJ9nUxpwA+OPq/EUH6mcoiLPciae/GP76q7HJncaHeNPiBZMFZLqkiXOmgWsC5mE
         jSLXWb578QcKc/Zs3AEQk5l+9kU5rl3hilnPBTUM9mF2+7a2lLNNpsy9tl2jKdGwVmXD
         YPMA7/gva0Mth7DOambrV2/RjsJ3EJ/vOAAeRzyrI/hywc2mw/n9/0IEIm7iOIi3P8Tm
         BDPg==
X-Forwarded-Encrypted: i=1; AL+hErHaMvSggQVN1SpKe1BnPEtty5zEc83/oW8KnzlEAS0dTbKNYJMcRAjHxaBJ//3KnZeqJMB8@lists.linux.dev
X-Gm-Message-State: AB4q+uGPPpV/79WDFVmBbFldH2yacicK778z71ovAdaWPt4U0Q38yROk
	5VTnrV1rn7Oi/WzzTh71pkyxLFkIhlfSlsMS08ilkbLUE+LGwbvm0IEG2kjWOOgDDpxzB7DEKJr
	4Fuh8kckWoRNGgg0zK90FB1VoXvWdg9c=
X-Gm-Gg: AZFdTZdyi9Wdnq8s4qqM9i0THNulpjuEWDGL3KGZ0j3q+86ewzC9vOzJ2Dpp6+gFADS
	HxAxq8Vf5Jy3sVhNgyGl4pBBsuWvQ5bVd4Fd3o8gIW92P0GuZs63Nwq1hWrVnxmm35g8Kj5VWXs
	nekzKyh3TMo/gSFiQkjUeGzVhF29XV6fdKQziO0GzYD7ol8ye+PZrYUSPJ2YwZmRpmxKOtUbAxt
	cxpPIsI1C0CFBAbj+CSvcN1LLVdIvQxb9mEv1CSzfSmqiadbmwI+ecKsad/K8ghZOtarQqB5dhM
	uVu1BU/4bhSdV1y3JGMBiRwbd8mPpdDq0lawmJbCi7dpPMEHFgFQ0nk+ZAMtuU52wzdrB/5VkJK
	a2SU7YAq2KcXQl9bOQSI9Qi1U9aYRBXVaa4R3uTJE5MR2mud6euO9mMsH+tHQCS1FNnoh2zX04j
	zvddFIMCO6V28LYX7GuFIzWbGE6Xaeja/6XOowwrRHYzeNV+tkhigSsU46GA==
X-Received: by 2002:a05:6a00:22d6:b0:8f2:3b60:ff69 with SMTP id
 d2e1a72fcca58-8f246112f12mr3518646b3a.58.1797800560525; Sun, 20 Dec 2026
 13:02:40 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211171106.2775243-1-irogers@google.com> <179735577218.3136.8749780307737485830@kernel.org>
In-Reply-To: <179735577218.3136.8749780307737485830@kernel.org>
From: Xin Long <lucien.xin@gmail.com>
Date: Sun, 20 Dec 2026 16:02:29 -0500
X-Gm-Features: Aa3M54pLywqvPZ4C3PPIasFX0wfidWiJi482v8RnvipePq0f_QmP4Dq_EbjgDrg
Message-ID: <CADvbK_cXEga9xeAfqeatXwwKChsQpJ6ZZJw2BOKvT3YyKWc24w@mail.gmail.com>
Subject: Re: [PATCH net v4] sctp: Fix uninitialized new_value in custom sysctl handlers
To: netdev-bot+sashiko@kernel.org
Cc: irogers@google.com, marcelo.leitner@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, daniel@iogearbox.net, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	elkin@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 12:29=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] In net/sctp/sysctl.c, proc_sctp_do_auth() still parses
>   net.sctp.auth_enable with plain proc_dointvec() and no bounds, so it=E2=
=80=A6
>
> --
>
> sctp: Fix uninitialized new_value in custom sysctl handlers
>
> This patch fixes five SCTP sysctl handlers that pointed tbl.data at an
> uninitialized stack variable before calling proc_dointvec() on writes.
> rto_min and rto_max now use proc_dointvec_minmax(). The auth_enable,
> udp_port and probe_interval handlers now set new_value from the current
> setting and return early on reads, and the auth_enable and udp_port
> writes are serialized with sctp_sysctl_mutex.
>
> > diff --git a/net/sctp/sysctl.c b/net/sctp/sysctl.c
> > index 2b94c211427de..1d89cb786be90 100644
> > --- a/net/sctp/sysctl.c
> > +++ b/net/sctp/sysctl.c
>
> [ ... ]
>
> > @@ -492,30 +434,30 @@ static int proc_sctp_do_auth(const struct ctl_tab=
le *ctl, int write,
> >       struct ctl_table tbl;
> >       int new_value, ret;
> >
> > +     if (!write)
> > +             return proc_dointvec(ctl, write, buffer, lenp, ppos);
> > +
> >       memset(&tbl, 0, sizeof(struct ctl_table));
> >       tbl.maxlen =3D sizeof(unsigned int);
> > +     tbl.data =3D &new_value;
> >
> > -     if (write)
> > -             tbl.data =3D &new_value;
> > -     else
> > -             tbl.data =3D &net->sctp.auth_enable;
> > -
> > +     mutex_lock(&sctp_sysctl_mutex);
> > +     new_value =3D net->sctp.auth_enable;
> >       ret =3D proc_dointvec(&tbl, write, buffer, lenp, ppos);
> > -     if (write && ret =3D=3D 0) {
> > +     if (ret =3D=3D 0 && new_value !=3D net->sctp.auth_enable) {
> >               struct sock *sk =3D net->sctp.ctl_sock;
> >
> > -             net->sctp.auth_enable =3D new_value;
> > +             WRITE_ONCE(net->sctp.auth_enable, new_value);
> >               /* Update the value in the control socket */
> >               lock_sock(sk);
> >               sctp_sk(sk)->ep->auth_enable =3D new_value;
> >               release_sock(sk);
> >       }
>
> [Severity: Medium]
> Since proc_sctp_do_auth() is being rewritten anyway, should the parsed
> value be limited to 0 or 1 here?
>
> proc_dointvec() accepts any int. The auth_enable entry in sctp_net_table
> has no extra1/extra2, so values such as 2, -1 or INT_MAX are stored
> unchanged in net->sctp.auth_enable. Documentation/networking/ip-sysctl.rs=
t
> describes auth_enable as a BOOLEAN that only takes 0 or 1.
>
This is a pre-existing issue.

We can improve it in a separate patch.

> The endpoint field is a 1-bit bitfield:
>
> include/net/sctp/structs.h:struct sctp_endpoint {
>     ...
>         __u8  ecn_enable:1,
>               auth_enable:1,
>     ...
> }
>
> So after "echo 2 > /proc/sys/net/sctp/auth_enable", the sysctl reads back
> as 2, but the control socket gets ep->auth_enable =3D 0.
>
> sctp_endpoint_init() copies the value into every new endpoint the same
> way, so sctp_auth_init() is skipped:
>
> net/sctp/endpointola.c:sctp_endpoint_init() {
>     ...
>         ep->auth_enable =3D net->sctp.auth_enable;
>         if (ep->auth_enable) {
>                 if (sctp_auth_init(ep, gfp))
>     ...
> }
>
> sctp_auth_chunk_verify() still checks the untruncated value:
>
>         if (!net->sctp.auth_enable || !asoc->peer.auth_capable)
>
> As a result, the netns-level and endpoint-level views of AUTH disagree.
> For comparison, sctp_setsockopt_auth_supported() normalises its input
> with !!params->assoc_value.
>
> The unbounded parse predates this patch. However, the commit message
> says the sysctls:
>
>     reject out-of-range and negative inputs
>
> Is that accurate for auth_enable? A write of -1 appears to succeed and
> read back as -1.
>
> Would parsing with proc_dointvec_minmax() and SYSCTL_ZERO/SYSCTL_ONE
> bounds on the temporary tbl, or storing !!new_value, fix this?
>
> >       mutex_unlock(&sctp_sysctl_mutex);
> >
> >       return ret;
> >  }
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261211171106.2775243-1-irogers%40google.com
