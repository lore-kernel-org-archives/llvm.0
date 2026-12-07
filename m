Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796662772;
	b=J2RKdK5cBJwVWUoe1qEh4uVizunpyFfixwg7CpzjA0J2L4yHlgjtR5IHtKPWbjTLSnq8
	 EAihPQzdzhFt2TISmCQygFW/UJDAQTiV66UYBJU/EmO3G4eG8WFwq53GLfYBOfvhQKn9I
	 kAc6XiRHX9PB2HggqN/42oMx1BsXHL5kjyFrbRJHc9PzWXq9pnikWatxLIIBwGmoIlzkj
	 vcjK+ED0JebvJtieFYPAsCXnfCgwTpHBf3wKeA+nbTl7BmtseKii9yhna2swgZM/0kc9k
	 WXmPnpTaEN9Sb2QZrUcQbkd5Ujz0aGF0cIy+XStewXHbqdZoT2RqXacbN80QTJ4EcDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FzxEzSoEoEiowV7iE1lqga+CV7uH2QEwCIehQLR1Lw4=;
	b=ViGxfcf/lktS7CCAfWJOLVX0jX+1P2v4bt8I7zFV/XsQnsoOKxJmjqZLGRBbJWHDU5PV
	 BjmZaQwLIEVoERzFAtIJ24CFRTFZFR5hOfYf6fox1Uvg5pb8ICCYSk/IDAYWnk812gZ5b
	 cUVOXv9kGdzvVsgeTzmf3GFCaQOsYOJU2JSuKXOfdE77B6q0csvaJv/SBi1FEIPSSmXH9
	 97vIJNlFa6IrGigRarZbBjkGxvLZem5sFHRyum1x99H3lSH3/TEBMQVkBgry4F8B4GbPl
	 Lo465reAtg4pmDLVHukDkFIj2kIymopgxxXeWByosa/F1dNOwXDQrsykhx84HG0QhkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t5Gw/ENk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4569606A68C
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 16:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4569606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5Gw/ENk
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce150734d53so530698a12.0
        for <llvm@lists.linux.dev>; Mon, 07 Dec 2026 08:59:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796662770; cv=none;
        d=google.com; s=arc-20260327;
        b=W3poqZEU4BoBNRbdpyoTgSoRwxykrlH1F3Fme/UNWpebyntFmTiMDQVABF8S3nWJ5S
         HzhwvxISsbjYcMPwo0k2oAOOCx0jX+rI7NbZHg/rFzA6kNYmmimGTLREzR+CW2OgqNPL
         Lh9mPg6y1ANNZ425EMtP2bs2VuoNUaf14OFLNiV2KttpPy5F4rOO6RNGc4hux4jUPMlh
         gDKPGdtmm3n02pGRA/x6SaVj9a+KbQWlokWIiogX5NuDzoPrlBx4bMVxDF09i8FktLQ2
         AgaZGS30FzP+mMWIrmuQKjBgoAVnGAxU9swskefH3ORwu/U8ig9Ni5k/7bHbrtTb9P9W
         bTug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FzxEzSoEoEiowV7iE1lqga+CV7uH2QEwCIehQLR1Lw4=;
        fh=ncNsV1/TginxGAftcWDr8h47L99n0qjg19GR8vbc530=;
        b=O7J9uqGnSnekihmwCubSh7PW8/FncYsLV6aasHHMLj//NO+RDhmHx8NPrsMCtA7Gpr
         EJ5rxNGRP65PvU4WR77c5bI5iYH3kQyahTINsjdnge6nUBzB/bF3aUH8UGH2UKtSmqcF
         vVcJ6ePE39DWVdijEOoej+/RlRFL7dyQ1FbViwTVCaomQl1QnOh9c5D+yGKntr0yuth0
         6NwHQpmOTJzaL9ona2jUx8dUJUcrExJ07KB2KYz9uVX+xw7GoSIYuLLIwZAd5vFQrXwf
         rAFzTknrqe5evbpsHqa2hw/ckbpfe9cWibBOjWJ0rUpJnFopxi/rIa5CWCA9Og6edNvC
         Zitw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662770; x=1797267570; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FzxEzSoEoEiowV7iE1lqga+CV7uH2QEwCIehQLR1Lw4=;
        b=t5Gw/ENkNsSooh/kzqBRDeIWh469e2Ej9nt3IQp2e8FP+8eTIJNMyT7oLB/ayAw3Mm
         QqerL3znhOFftC0j3pLTwFTLn/lsLy5BlccMNV7Qx/Jpa4PC2mj7f/tqSNZrVw5dR+Z4
         RLlORhlFmESVXRYjee9dR5hDDNGnu46oQpCQj12PI2HfAIN1U41QYd7gnX/rm96K6lFE
         DUw6v55tlGZn9e1lmtHlkyW2ij8zFCniN7pvIQlb6WEz3BKQQIQe2k/E+T2Zw/9PLq+T
         22av5d9BgYySv8TL3ceH3kmIYxtY2CSSQnlz+tFKHZmWt2NAe1D4k/e+ecpqPWd/DibF
         SpSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662770; x=1797267570;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FzxEzSoEoEiowV7iE1lqga+CV7uH2QEwCIehQLR1Lw4=;
        b=W5pw5x8L3pJ0OXUzy0zKd38jgs193QMt3dDsCmJI/tumJqlET/y+yGQdtTMwBDEvZL
         L2Q2Hf+Skft8jfpZ1gE3EIt0guOpPPhPIoVMoiJICl6nYF8fqhmY51xQju1r5GL1IWzG
         z6+kUjKa85++F14hxy6h98N82jr6muTE//nldW3175B0SAQIDGO3YZ9d5qQhhQq6UBC/
         HYj79iwNP2y16Zd+/uawzpkLuh4kFKTyqvhXxVH8bcaL1m6JVVpzdu+NpnZGimt/XaIL
         net1tKzStB9hLwMOU55nJSY/eJy23ks0KJ4UgAWzrSXmOlbkdnOkuDXTSvirD6Aav826
         v8zQ==
X-Forwarded-Encrypted: i=1; AL+hErHAVjq4ZJWaUAsRSpfYyS85cRimgJtssEAxTOwXCBILtmsoNTq9f7kMaJTixqTDKLK5kZkC@lists.linux.dev
X-Gm-Message-State: APuU4Z/HcSlyqeEZDlOnLYWvn9JQNKziDy1LMcgThm6bSpjNAEorADdC
	D1mx9SyxthlKI9UzmiK8VsqQZz8EKpPpp0upSlRRPlFi5m+Wk4TbzWUO6l7DxEBzTdIxO709OCV
	q2mCjNaHYLHXmPJhXuqnvkc/f7l0OSg0=
X-Gm-Gg: AZFdTZfMQH7ZAhZfmgkgcnLnqSTUA7Qa8TbXiF2sxW5EtsoRCSTA4ajb42ggUvsLDuu
	5oEh2qeYU14iuYbJjWrAeud1kpAOIQcNgmdPR1788aOeA8VeNPx4e8tCYUTTaMR1PUW8duiefEv
	EggsS15111y1yDzLgWxDWop34yOiBZixjQ2taQtYyeP2HaLOyuf10fbLT4Jz6pIzVElYFnnqP2D
	UWKs0+7inqikLJK+w0Z1+/iTiGsVLcSroZXPWBe0fh2P5iUDNpDa6AkA0Lmcwg7TSKpkOlXkE+T
	Dip4/FSCprxzd3SxMzgUisbNlb3j5rDajWwcoAl3lf7q+X3lvpIIarKfgAaNbaZk0DJCCjI8Q5M
	41mituSHXmZUmYxu4KMzsppG9f86+beMLmKHKShtLkWZZsEhib+vH+5sETTYSLcOl9eo8xqcJwz
	+JPTfsiVSpPFIticnLzEBwLWkxZRaxMG/prbqKqHBWWblRuIqU86QRigUjzQ==
X-Received: by 2002:a05:6a21:3a46:b0:3f9:ceaa:90e with SMTP id
 adf61e73a8af0-41561744046mr11360651637.23.1796662769798; Mon, 07 Dec 2026
 08:59:29 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201174440.1437470-1-irogers@google.com>
In-Reply-To: <20261201174440.1437470-1-irogers@google.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 7 Dec 2026 11:59:18 -0500
X-Gm-Features: Aa3M54rMBebVMQT_6uuDv9VxTkiUKxQ4wdtoPRexuC_ayMAbU_SxFth3C5j-BdQ
Message-ID: <CADvbK_eZiJ5jLQa=hrrcu7=9pgg2m_QKiniV+nbEcCJ+4FTAng@mail.gmail.com>
Subject: Re: [PATCH net v2] sctp: Fix uninitialized new_value in custom sysctl handlers
To: Ian Rogers <irogers@google.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:46=E2=80=AFPM Ian Rogers <irogers@google.com> wro=
te:
>
> proc_sctp_do_rto_min(), proc_sctp_do_rto_max(), proc_sctp_do_auth(),
> proc_sctp_do_udp_port(), and proc_sctp_do_probe_interval() point
> tbl.data at an uninitialized stack variable new_value before calling
> proc_dointvec() on writes.
>
> proc_dointvec() can return 0 without writing to tbl.data, for example on
> a zero-length write (*lenp =3D=3D 0) or a write at a non-zero file offset
> ignored by proc_first_pos_non_zero_ignore(). When that happens,
> proc_sctp_do_auth() stores uninitialized stack bytes into
> net->sctp.auth_enable and sctp_sk(sk)->ep->auth_enable (leaking them on
> the next read), while the remaining handlers validate and apply
> uninitialized stack bytes if they happen to fall in range.
>
> Address all five handlers without introducing data races or stale
> writebacks on ignored writes:
> - Replace proc_sctp_do_rto_min() and proc_sctp_do_rto_max() with
>   proc_dointvec_minmax(), which validates against extra1/extra2 and
>   leaves the target unchanged on ignored writes.
> - In proc_sctp_do_auth() and proc_sctp_do_probe_interval(), return early
>   on reads (!write), initialize old_value and new_value via READ_ONCE(),
>   and only update the sysctl with WRITE_ONCE() when new_value !=3D
>   old_value.
> - In proc_sctp_do_udp_port(), return early on reads (!write) and hold
>   sctp_sysctl_mutex across new_value =3D net->sctp.udp_port and
>   proc_dointvec(), writing back with WRITE_ONCE() only when new_value
>   changed.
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
> read/write/ignored-write stress with no KCSAN or lockdep reports in
> SCTP. Also ran tools/testing/selftests/net/sctp_vrf.sh (all 24 IPv4 and
> IPv6 tests passed).
>
> Fixes: 4f3fdf3bc59c ("sctp: add check rto_min and rto_max in sysctl")
> Fixes: b14878ccb7fa ("net: sctp: cache auth_enable per endpoint")
> Fixes: 046c052b475e ("sctp: enable udp tunneling socks")
> Fixes: d1e462a7a5f3 ("sctp: add probe_interval in sysctl and sock/asoc/tr=
ansport")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
>
> Notes:
>     v2:
>       - Replace proc_sctp_do_rto_min() and proc_sctp_do_rto_max() with
>         proc_dointvec_minmax() (Xin Long).
>       - Return early on reads (!write), use READ_ONCE()/WRITE_ONCE() with
>         new_value !=3D old_value gating in proc_sctp_do_auth() and
>         proc_sctp_do_probe_interval(), and hold sctp_sysctl_mutex across
>         new_value initialization and proc_dointvec() in
>         proc_sctp_do_udp_port() (Willem de Bruijn, Xin Long).
>       - Reproduced the unpatched stack leak/-EINVAL in QEMU with
>         CONFIG_INIT_STACK_NONE=3Dy and verified the fix under
>         CONFIG_KCSAN_STRICT=3Dy, CONFIG_PROVE_LOCKING=3Dy, and
>         tools/testing/selftests/net/sctp_vrf.sh.
>
>     v1: https://lore.kernel.org/r/20261119170342.1508789-1-irogers@google=
.com
>
>  net/sctp/sysctl.c | 150 +++++++++++++++-------------------------------
>  1 file changed, 48 insertions(+), 102 deletions(-)
>
> diff --git a/net/sctp/sysctl.c b/net/sctp/sysctl.c
> index 2b94c211427d..51ab1df526d9 100644
> --- a/net/sctp/sysctl.c
> +++ b/net/sctp/sysctl.c
> @@ -45,10 +45,6 @@ static unsigned long max_autoclose_max =3D
>
>  static int proc_sctp_do_hmac_alg(const struct ctl_table *ctl, int write,
>                                  void *buffer, size_t *lenp, loff_t *ppos=
);
> -static int proc_sctp_do_rto_min(const struct ctl_table *ctl, int write,
> -                               void *buffer, size_t *lenp, loff_t *ppos)=
;
> -static int proc_sctp_do_rto_max(const struct ctl_table *ctl, int write, =
void *buffer,
> -                               size_t *lenp, loff_t *ppos);
>  static int proc_sctp_do_udp_port(const struct ctl_table *ctl, int write,=
 void *buffer,
>                                  size_t *lenp, loff_t *ppos);
>  static int proc_sctp_do_alpha_beta(const struct ctl_table *ctl, int writ=
e,
> @@ -98,7 +94,7 @@ static const struct ctl_table sctp_net_table[] =3D {
>                 .data           =3D &init_net.sctp.rto_min,
>                 .maxlen         =3D sizeof(unsigned int),
>                 .mode           =3D 0644,
> -               .proc_handler   =3D proc_sctp_do_rto_min,
> +               .proc_handler   =3D proc_dointvec_minmax,
>                 .extra1         =3D SYSCTL_ONE,
>                 .extra2         =3D &init_net.sctp.rto_max
>         },
> @@ -107,7 +103,7 @@ static const struct ctl_table sctp_net_table[] =3D {
>                 .data           =3D &init_net.sctp.rto_max,
>                 .maxlen         =3D sizeof(unsigned int),
>                 .mode           =3D 0644,
> -               .proc_handler   =3D proc_sctp_do_rto_max,
> +               .proc_handler   =3D proc_dointvec_minmax,
>                 .extra1         =3D &init_net.sctp.rto_min,
>                 .extra2         =3D &timer_max
>         },
> @@ -419,62 +415,6 @@ static int proc_sctp_do_hmac_alg(const struct ctl_ta=
ble *ctl, int write,
>         return proc_dostring(&tbl, 0, buffer, lenp, ppos);
>  }
>
> -static int proc_sctp_do_rto_min(const struct ctl_table *ctl, int write,
> -                               void *buffer, size_t *lenp, loff_t *ppos)
> -{
> -       struct net *net =3D container_of(ctl->data, struct net, sctp.rto_=
min);
> -       unsigned int min =3D *(unsigned int *) ctl->extra1;
> -       unsigned int max =3D *(unsigned int *) ctl->extra2;
> -       struct ctl_table tbl;
> -       int ret, new_value;
> -
> -       memset(&tbl, 0, sizeof(struct ctl_table));
> -       tbl.maxlen =3D sizeof(unsigned int);
> -
> -       if (write)
> -               tbl.data =3D &new_value;
> -       else
> -               tbl.data =3D &net->sctp.rto_min;
> -
> -       ret =3D proc_dointvec(&tbl, write, buffer, lenp, ppos);
> -       if (write && ret =3D=3D 0) {
> -               if (new_value > max || new_value < min)
> -                       return -EINVAL;
> -
> -               net->sctp.rto_min =3D new_value;
> -       }
> -
> -       return ret;
> -}
> -
> -static int proc_sctp_do_rto_max(const struct ctl_table *ctl, int write,
> -                               void *buffer, size_t *lenp, loff_t *ppos)
> -{
> -       struct net *net =3D container_of(ctl->data, struct net, sctp.rto_=
max);
> -       unsigned int min =3D *(unsigned int *) ctl->extra1;
> -       unsigned int max =3D *(unsigned int *) ctl->extra2;
> -       struct ctl_table tbl;
> -       int ret, new_value;
> -
> -       memset(&tbl, 0, sizeof(struct ctl_table));
> -       tbl.maxlen =3D sizeof(unsigned int);
> -
> -       if (write)
> -               tbl.data =3D &new_value;
> -       else
> -               tbl.data =3D &net->sctp.rto_max;
> -
> -       ret =3D proc_dointvec(&tbl, write, buffer, lenp, ppos);
> -       if (write && ret =3D=3D 0) {
> -               if (new_value > max || new_value < min)
> -                       return -EINVAL;
> -
> -               net->sctp.rto_max =3D new_value;
> -       }
> -
> -       return ret;
> -}
> -
>  static int proc_sctp_do_alpha_beta(const struct ctl_table *ctl, int writ=
e,
>                                    void *buffer, size_t *lenp, loff_t *pp=
os)
>  {
> @@ -489,22 +429,24 @@ static int proc_sctp_do_auth(const struct ctl_table=
 *ctl, int write,
>                              void *buffer, size_t *lenp, loff_t *ppos)
>  {
>         struct net *net =3D container_of(ctl->data, struct net, sctp.auth=
_enable);
> +       int old_value, new_value, ret;
>         struct ctl_table tbl;
> -       int new_value, ret;
> +
> +       if (!write)
> +               return proc_dointvec(ctl, write, buffer, lenp, ppos);
> +
> +       old_value =3D READ_ONCE(net->sctp.auth_enable);
> +       new_value =3D old_value;
>
>         memset(&tbl, 0, sizeof(struct ctl_table));
>         tbl.maxlen =3D sizeof(unsigned int);
> -
> -       if (write)
> -               tbl.data =3D &new_value;
> -       else
> -               tbl.data =3D &net->sctp.auth_enable;
> +       tbl.data =3D &new_value;
>
>         ret =3D proc_dointvec(&tbl, write, buffer, lenp, ppos);
> -       if (write && ret =3D=3D 0) {
> +       if (ret =3D=3D 0 && new_value !=3D old_value) {
>                 struct sock *sk =3D net->sctp.ctl_sock;
>
> -               net->sctp.auth_enable =3D new_value;
> +               WRITE_ONCE(net->sctp.auth_enable, new_value);
>                 /* Update the value in the control socket */
>                 lock_sock(sk);
>                 sctp_sk(sk)->ep->auth_enable =3D new_value;
> @@ -525,36 +467,37 @@ static int proc_sctp_do_udp_port(const struct ctl_t=
able *ctl, int write,
>         struct ctl_table tbl;
>         int ret, new_value;
>
> +       if (!write)
> +               return proc_dointvec(ctl, write, buffer, lenp, ppos);
> +
>         memset(&tbl, 0, sizeof(struct ctl_table));
>         tbl.maxlen =3D sizeof(unsigned int);
> +       tbl.data =3D &new_value;
>
> -       if (write)
> -               tbl.data =3D &new_value;
> -       else
> -               tbl.data =3D &net->sctp.udp_port;
> -
> +       mutex_lock(&sctp_sysctl_mutex);
> +       new_value =3D net->sctp.udp_port;
>         ret =3D proc_dointvec(&tbl, write, buffer, lenp, ppos);
> -       if (write && ret =3D=3D 0) {
> -               struct sock *sk =3D net->sctp.ctl_sock;
> -
> -               if (new_value > max || new_value < min)
> -                       return -EINVAL;
> -
> -               mutex_lock(&sctp_sysctl_mutex);
> -               net->sctp.udp_port =3D new_value;
> -               sctp_udp_sock_stop(net);
> -               if (new_value) {
> -                       ret =3D sctp_udp_sock_start(net);
> -                       if (ret)
> -                               net->sctp.udp_port =3D 0;
> +       if (ret =3D=3D 0) {
> +               if (new_value > max || new_value < min) {
> +                       ret =3D -EINVAL;
> +               } else if (new_value !=3D net->sctp.udp_port) {
> +                       struct sock *sk =3D net->sctp.ctl_sock;
> +
> +                       WRITE_ONCE(net->sctp.udp_port, new_value);
> +                       sctp_udp_sock_stop(net);
> +                       if (new_value) {
> +                               ret =3D sctp_udp_sock_start(net);
> +                               if (ret)
> +                                       WRITE_ONCE(net->sctp.udp_port, 0)=
;
> +                       }
> +
> +                       /* Update the value in the control socket */
> +                       lock_sock(sk);
> +                       sctp_sk(sk)->udp_port =3D htons(net->sctp.udp_por=
t);
> +                       release_sock(sk);
>                 }
> -
> -               /* Update the value in the control socket */
> -               lock_sock(sk);
> -               sctp_sk(sk)->udp_port =3D htons(net->sctp.udp_port);
> -               release_sock(sk);
> -               mutex_unlock(&sctp_sysctl_mutex);
>         }
> +       mutex_unlock(&sctp_sysctl_mutex);
>
>         return ret;
>  }
> @@ -564,23 +507,26 @@ static int proc_sctp_do_probe_interval(const struct=
 ctl_table *ctl, int write,
>  {
>         struct net *net =3D container_of(ctl->data, struct net,
>                                        sctp.probe_interval);
> +       int old_value, new_value, ret;
>         struct ctl_table tbl;
> -       int ret, new_value;
> +
> +       if (!write)
> +               return proc_dointvec(ctl, write, buffer, lenp, ppos);
> +
> +       old_value =3D READ_ONCE(net->sctp.probe_interval);
> +       new_value =3D old_value;
>
>         memset(&tbl, 0, sizeof(struct ctl_table));
>         tbl.maxlen =3D sizeof(unsigned int);
> -
> -       if (write)
> -               tbl.data =3D &new_value;
> -       else
> -               tbl.data =3D &net->sctp.probe_interval;
> +       tbl.data =3D &new_value;
>
>         ret =3D proc_dointvec(&tbl, write, buffer, lenp, ppos);
> -       if (write && ret =3D=3D 0) {
> +       if (ret =3D=3D 0) {
>                 if (new_value && new_value < SCTP_PROBE_TIMER_MIN)
>                         return -EINVAL;
>
> -               net->sctp.probe_interval =3D new_value;
> +               if (new_value !=3D old_value)
> +                       WRITE_ONCE(net->sctp.probe_interval, new_value);
>         }
>
>         return ret;
> --
> 2.56.1.839.g22a8290db9-goog
>

Acked-by: Xin Long <lucien.xin@gmail.com>
