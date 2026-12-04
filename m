Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395212;
	b=J3GkVh4jKONTl2nT+VKjr4WnSoKKeSigwA7ow3UFKwcohXwpRHMFEGZXcS8GTwhq9YhF
	 vXAIzbubcreUWK4BQnyHyoYBCCA5YIPijHujLfqrP4ygYJCf3DO9/zuChC1Y/GisrtBfy
	 jk9UEudu5emS8fCnEPyaLdYBxuORBBxldOKsxklLvXdlTgZdajCgDg3RKze2ei9TXVO/0
	 HRcH0SJVWiFQT+d2djxFpUzCx5ls4a0V9/zErTSTXlZAJw5ciW7tXaH6Fjx8VyhtDDAQr
	 f2XfH4t5pCs+V1oNyQ7e1mX2HigvdcJW9tuvudtl5u+ovaAmnD2xATBoBMepWgnRYng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395212;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=thWmOKjbplA7emEtDPjuzNuiGeWDJF5h2pvVOU7U94Y=;
	b=mLiC8r5lXsfDbQSlXw96AN80GUfL4mCTBlCOn5rF6Ijf51LPK886bdyyiT7R8Y8fb9Vt
	 t3ijrGUYr4wsJ2tsLtoDDLEdyikVTdw6bCMX9JxdzPbgaUxgSUQz/VHu/0KsD+B4r5utk
	 A9zY4v8bmmyXIHzGayGCYLso2Yif14R9HHd0BAfZemEYbyWRXWHqMJVHPeQm5RUZezxRi
	 ILA9p3SZCPKmJ7oMEHxf/ElV07THue1hlBAd2I1sjYuNW2B131TI1ZU2cOift71SHmJNU
	 OCIZtYe5P83xK2CwqgSxtdTOnbe/3/CbceJR3LU5DjlFn2kPS0PaPq7kUROP41UpLiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=qM6+o1uh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="kWP1/Jmq";
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0729F606A335
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 14:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0729F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=qM6+o1uh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kWP1/Jmq
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id CED261D00154
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 09:40:10 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 04 Dec 2026 09:40:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796395202;
	 x=1796481602; bh=thWmOKjbplA7emEtDPjuzNuiGeWDJF5h2pvVOU7U94Y=; b=
	qM6+o1uhTBo/2ADrgg8ks1xXc1XThVe6v0CuxjouARyfx27tgZ6w4fqv4elMeIt7
	ioNtVy59W5llvPMMxyOGexxJCMYcMKQiFP2Hs3lGrFAJTGUoRjGtkFWatbXR+sTh
	4pERxZWCRTYfXxP+YKoqvQmBjCvcdT/kpzuGMwPPWXbAPuOpLCxHjoM51a0KHLZ/
	Wx+i8Axw0t2PdVzQHJCcxwvNhLxq8hgnLcZNZ1zI4IY+Drf3SRs6naUbYGKQaGbd
	ZC/kx1Vm4tkosm2bvpaNhk5eAjN21vUhovP/kMSr+4Bx8Q/jxUSZ7gavoreocxXd
	6wcaGwK8ktTEbRqUEy/6qw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796395202; x=
	1796481602; bh=thWmOKjbplA7emEtDPjuzNuiGeWDJF5h2pvVOU7U94Y=; b=k
	WP1/JmqN8SRjCXnOGPqhS+6Fb+ISzgRpQXbTXEJtSCJsaSgAA4yBKMYPx6f+Xn52
	URwlQ8fIJjaXOyeUwa1MNSMyvsYNdQok8WEuHiJ4WB70yRBjS7JzR6Fj5rHYqLQ8
	vRi+eBObAeINAFGDYHGtrIKSjZm1IPfd2wevtwMvNgQSxLakY1CnDoVAo5fiAfAc
	QwejjedqsBNJPOztPaciixIq8cwCySYQKqDzQCyIOqAmXD1KT88gNKupxYALvLz1
	Z7NCLE4my+LbjiI9RfSU1sDlR2QwBRSgBZ00e2fF05Qovf7+NWufjS+lgcT9Gw3N
	StRjKwukM40+Qgj5Gi2gw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796395202; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+; rt=PGxsdm1AbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:WyrPPimMtcMvzBnrvRq/llgdreUWYNwKPOtLQUezEqi/gGS
	zFjWHNIRkI3eF5paLgtHoZRhUx4OQWbJOWUft+aZo9jU9WB5dYYRWJSygojWJQxl
	N4fon14On0PZOUuERP0lBK9ZdMmjY08yTLUWQxEEcB0qo/418jBZG8W0q2Gehx+/
	bX93yjfihpuKH+AJU4wpXC619MTKCWBo5CGCpMNauzz8SNdPw6KsXKzqj6KwDSIa
	xGjwDzyllTfL7bVoTT2lywSK0QZ69+WidI0rvfKWIWPZHx2k/lfDqLa92QhuNHAQ
	GJXqXvOxRo6By9XNvrZSIifesbKM6f6tSF5gTOg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:pjGu1AATFgNhC0RreNfKTsa8p9TfUbL0amnuMv4g5ZY=:9csFLOVxzClpHE3JGvaFbFg9StWa50aoeAMQtPMl/QA=;
X-ME-Sender: <xms:vtASa5vzMsEMQ49TRpJu_lIkkquRlbDhhh9GtVgcAr6t8eAPDxc-XA>
    <xme:vtASa9TOAeJlUFoLN787a-iiO-jLa_Poag-EaJR70T2rB_UltFELKd-Px2FrUoWA6
    BvflWDAo6OGH6gllVLhrJb47jQ6zNb2MlelQPksWAP1FxgkK10SKMjb>
X-ME-Proxy-Cause: dmFkZTGZDxB7e+/IXcsML9xsbR9b55f0YYHiVXfsZ62iFJROaOCXp5yu3XE0GEBK2HIlF0
    X9h2OkYpvDLo4ntoEi/e8SQ0XUC7Hfs8DjHCTPJfhpmDLZv1qrN+qh+HGrRgNsGLemW2vR
    JUimyZGF05tiEZ0jKbJ0jctg9a9r13lX5fHd2+tMOrrArUJEmtzBHhRykZNCIxnEW0CNX6
    XiofKfk2pm3Az5Kyd/s05CYIXLqUgoUKGOvOOP6KIxwGPePcdA+jSHcTn6cY4nTxr6An/e
    SJi9E3yc4L96D5ZpeVUwGWl5BCHvTcDvzikM42tBZapihQYnUBPeVnF1KuZpi4qMz6XgeP
    KpX7VTpyIfgR9oxm+NB2v/AbjVOm5qXvMr5H9j8w9FIoW5La5GiZgOucPJNj4O/5RJ7rWR
    83hlHGedpUA+zB6sJkLbd/zGMJfqDZuct8kFi/Qd5HPxQCsM1TnQl8bECQ+zvGgjZ3T8NI
    Oan9kCV4F5ps5xmQcp6+5hCkyIUbLi7Eu3RYjYEc1ArISurpU2AVRMq5p4VJq90+uh+1E3
    /K0mHzAnhbcT/X+wc2TmDYowoIdwODrdMh4VU6lmdtox4faZ9L1d1EsebrduZE7P7kQzFu
    Ldtupmp8MMS/uCsMS3v32yFnKZKCueL2YjHC9RLQbQy6lAZul1rGu4P7DuwQ
X-ME-Proxy: <xmx:wNASawEDfC2zRD3ElbwhSXC-EquYOjwaCzOzLWb8i1spNlipguwPLA>
    <xmx:wNASaxf_apbja7S4sIw7w_FK5EfGJ0pGxoFlgK7is8t1kRS0LcFEUw>
    <xmx:wNASa5pUihGiBtZj0oW50Ied3_Cp-hxSrTPNlJtMcQszOzphTkUDfA>
    <xmx:wNASayDgSpxw7ihRbfhxWcIPWs_1887J8AVvKkNGwNIeqKH7ARJUwA>
    <xmx:wtASa6kmiqi2tbGfH6nHeTx0xvKQRTIkns8XzMULqao0pYgsfNPUJ3tC>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id AA61F32A0099; Fri,  4 Dec 2026 09:39:58 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AjPFRoS68oYN
Date: Fri, 04 Dec 2026 15:39:38 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Nick Desaulniers" <ndesaulniers@google.com>,
 "Arnd Bergmann" <arnd@kernel.org>
Cc: "Catalin Marinas" <catalin.marinas@arm.com>,
 "Will Deacon" <will@kernel.org>, "Nathan Chancellor" <nathan@kernel.org>,
 "Mark Rutland" <mark.rutland@arm.com>, "Bill Wendling" <morbo@google.com>,
 "Justin Stitt" <justinstitt@google.com>, "Mark Brown" <broonie@kernel.org>,
 "Kevin Brodsky" <kevin.brodsky@arm.com>,
 linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev
Message-Id: <727c25d5-753d-42ac-852d-d1ec5267f20f@app.fastmail.com>
In-Reply-To: 
 <CAKwvOdmryn156ps9+kES_DrASVEdNcLJrCSBVRM6yTYjzBXcfA@mail.gmail.com>
References: <20261201090907.718820-1-arnd@kernel.org>
 <CAKwvOdmryn156ps9+kES_DrASVEdNcLJrCSBVRM6yTYjzBXcfA@mail.gmail.com>
Subject: Re: [PATCH] arm64: signal: reduce stack usage in rt_sigreturn
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026, at 23:33, Nick Desaulniers wrote:
>
> Moving struct user_fpsimd_state fpsimd; in restore_sve_fpsimd_context
> below the if (fpsimd_only) return would let those two 528 B slots
> share stack space even when inlined.

Ah, good catch!

> $ make LLVM=3D1 ARCH=3Darm64 defconfig arch/arm64/kernel/signal.o
> $ llvm-objdump -dr --disassemble-symbols=3D__arm64_sys_rt_sigreturn
> arch/arm64/kernel/signal.o | grep sub | grep sp
>       20: d11303ff     sub sp, sp, #0x4c0
>
> ```
> diff --git a/arch/arm64/kernel/signal.c b/arch/arm64/kernel/signal.c
> index 6a06a4e352b1..916a8aa8bb64 100644
> --- a/arch/arm64/kernel/signal.c
> +++ b/arch/arm64/kernel/signal.c
> @@ -431,7 +431,6 @@ static int restore_sve_fpsimd_context(struct
> user_ctxs *user)
>  {
>         int err =3D 0;
>         unsigned int vl, vq;
> -       struct user_fpsimd_state fpsimd;
>         u16 user_vl, flags;
>         bool fpsimd_only;
>         bool sm;
> @@ -516,6 +515,7 @@ static int restore_sve_fpsimd_context(struct
> user_ctxs *user)
>         if (err)
>                 return -EFAULT;
>
> +       struct user_fpsimd_state fpsimd;
>         err =3D read_fpsimd_context(&fpsimd, user);
>         if (err)
>                 return err;

This looks like it is basically another copy of restore_fpsimd_context().
We could also avoid the duplication by just having one copy of
it and open-coding the rest:

--- a/arch/arm64/kernel/signal.c
+++ b/arch/arm64/kernel/signal.c
@@ -479,8 +479,13 @@ static noinline_for_stack int restore_sve_fpsimd_co=
ntext(struct user_ctxs *user)
        if (user_vl !=3D vl)
                return -EINVAL;
=20
-       if (fpsimd_only)
-               return restore_fpsimd_context(user);
+       if (fpsimd_only) {
+               clear_thread_flag(TIF_SVE);
+               current->thread.svcr &=3D ~SVCR_SM_MASK;
+               current->thread.fp_type =3D FP_STATE_FPSIMD;
+               goto restore_fpsimd;
+       }
+
=20
        vq =3D sve_vq_from_vl(vl);
=20
@@ -516,6 +521,7 @@ static noinline_for_stack int restore_sve_fpsimd_con=
text(struct user_ctxs *user)
        if (err)
                return -EFAULT;
=20
+restore_fpsimd:
        err =3D read_fpsimd_context(&fpsimd, user);
        if (err)
                return err;

> $ make LLVM=3D1 ARCH=3Darm64 defconfig arch/arm64/kernel/signal.o
> $ llvm-objdump -dr --disassemble-symbols=3D__arm64_sys_rt_sigreturn
> arch/arm64/kernel/signal.o | grep sub | grep sp
>       20: d10ac3ff     sub sp, sp, #0x2b0
>
> (scripts/checkstack.pl is _so broken_ at this point, I honestly think
> we should delete it. It is totally useless for looking at actual stack
> usage. It's also written in perl...)

That is probably a good idea, yes. I even forgot that it's still there
despite working on it originally with J=C3=B6rn.

     Arnd
