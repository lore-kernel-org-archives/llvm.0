Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013665;
	b=lyq5tvr+RC4XqHcjAQkam2RAJZAHCHq0/B7RuGyEaP0ynA0CiooZwNCRAna4Q9iCu+Oy
	 D0sq6dtaCtUQrnI56g3uGTsbeTsyguUMTmcHJG7DgHVx5wGRG4Xq8lMw7AKlTt6BmVd0L
	 Ozyma+0cbuzOY+/VqlmRT+lNOtwciEmWS/ZqQwpPOnp/Uc9KKnipkl2ct02byyZANhwl9
	 uAnWw3zQYLAA1WzTMXlrzjM/kb+yu19DpKhyss7LZYuDIZYq1tslT+r3T9j/wIfQesFNc
	 SDXD6/9S4IqDYpbrfibF1URgUecoFvcmy08vjZZW4uMH2BkujyuW4gbD1BZ/IxaGclw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
	b=ftmZmw0NpcGQmdCS32ZSx/iWFRcn1itZT98q6HJ9pXHdLOU3RSGmeuRB4+hYPf/mWcwI
	 KIad0rTWA90Xqacb9+I/fub7dQ49102jaJIOdu/zzJeSsXwS5RKC6RQp/onyso98bEFRZ
	 NgkrcLL+Eo+jlkRkwYQEnuP+/tr2en2QJBsMb7jwBFTKeCuHQwCl96Y9e7/8X1xVq2u1C
	 2C2upn6JwRy+XAWsC/tM8vwXNjgYX9QqvRttJJMQnO+zFscCnKtJKWZ3I3/gnAepm96x8
	 siVwmarpVj1eZt8gi08CMi+KTtRaQzQlg3GuaNYhUEKDTvKDaDXaNC0kM88A4w2QDTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJy1dFv5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 679B0606A329
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 18:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 679B0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJy1dFv5
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc309cb7afso2668085e9.2
        for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 10:27:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013664; cv=none;
        d=google.com; s=arc-20260327;
        b=H2TFDB/hDm7OaqNPtLwwtF73W49kvmVht9TmiBEjY3F2Ar0c+p3+j872Trt23GwUgu
         Xgd8WS6MODJMnQ1kzZTblC+iZ8a/iADw1c00mFMhSPDiuqd93DSV9tamV1htsI2MMpF3
         4UtEktOhka4gpNuHLWAfYYRMTdL7Mo88gK/MtoZbui/JRwBHfXgir/K1p6/OoqfXxn0S
         6FPXa6WVw7g4sge7+kqmov7Fetax9uCE/xpPore2xUKR4+0NfA/DH9SG50s9u+ljeEq7
         h7EBOLlx8hkI05J3GRSNAUTqDkDr43QN2mbJjYm0I0SR7GVmZJShOn+irUDG5nYVCziV
         jNHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        fh=AyYMOsdJg9JJWc0pPiwrV+uniY48s4yw7UbW4cII7PI=;
        b=ZkeW5bxspRSBh7wwcq1I6X2nnaf9Zl+3YVEXVlet6d8trMElJWzWjcGsOcXfQjAYfe
         aq1a4JpXHkLjXF2mc5RgReugj/iVyfTYwNXkUHkSvlv/8NNcwuXYODp6uJ3HZxKP9o3G
         q7Y9mpYxJxCZHOIm2IP6WuBYxvAYQbFMrNxKS/qo6ukSEgHbY5WNLf52e0mEgfBOhSi+
         zBpvmKmEt6j8lcZ1I/24WY45ZWorJyLSWrKV73eErAc2CrzJ1jwr9eAfLg+hiDG8CnU8
         sqfYUzVahMNCBXasSTO4sX2ibt+Y2dT27XqO3eUPV8fCBHIvT+vKrwIZiEuqOZVjNmhh
         b+Ow==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013664; x=1797618464; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        b=RJy1dFv5kjl3czxVdatXV1J3RInVNcAz96LIuw+0CeEWXJn6YSLtdU4QlItE5iV+Tw
         ZFA1k1BfaJdFFqYLM/tD3Lp1iOxm3hZmDiAxl6N5aXjSXlJwTkcjsJjpR8kmrlTIpGKG
         hbF3gw3tFKDx0l2uux4NsIOELdZvipNbtaIAcI7PfrcouitgGLzl36iMK6g9SSiKpvgX
         R0DuMt99kiIr4jy4tTyjG0woDMiqQUuvGeFWFYhK5/IR6yf3WyDGSGHB2f7xHW2UVUvV
         eAqVUbY0U8K/Qb/o40XMpA6iQB3UOAZ/aLPUQ/FfGZMnf6gfdyJdTV5hKMZh2W6xFdcO
         m5Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013664; x=1797618464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        b=a5tk/aqBaKBDGw0hxOm7IvK3YK1p5mck1EIoQUszSdF4nzhSqiAUJtHrcuG/IdvHBL
         56CN6FJRUXGLJLz3Q9HEE1FJVUeP2Xl8zqHsg1vUWlJtffC6BgBWNqihax45bBPlV1Iw
         wYja2G5O0Md3MibonTQe+OOW6KFM+c6+NhC6BtqsQuRHIs1s1n9DGazaax/P/8R8bFTX
         NYYmSOaRHr7ioK1rKgFznLA4E+21Hz9NC60s50wP+y0McOxDnABVN5WzdyJXdMlLuWIC
         xC3EHUm/1/onH/dv/ZO4ZHIVwsYBJz+Nhels1sjWoqKyW9QsNmbzgwmTpa2xiEKxiiKL
         jvYQ==
X-Forwarded-Encrypted: i=1; AL+hErEiTJGAg/TPzYMf+XqTbNEatv3iQSNDfWPkXm3a25fi9SgIPcsrw4YqLmIrkCQ5TOnq1jRr@lists.linux.dev
X-Gm-Message-State: APuU4Z/YS76GNX1Vi7MKNVU9Wu1RwcYTOUjLnmLZD4Et3IkXgmbVqsxE
	t67r1dNepWitYdvR3kd2wBmlBatr6bdpEwbAM3+C8W3dgufKVUBlVxBHZc/YYimBaCfCmFpFlrz
	48QBdAXAxx2dxPVb7SYzta5HBp6uTjfw=
X-Gm-Gg: AZFdTZfoljiIUWwgPKT7v5oN9Ekmuzc3rlNNpqyHNUMoTp5svuh66Z5SB93JihiWGYM
	2HD2GU85q32iAOEJ3MtViadub++YlKE+yEJH7Qb3x8mNXUOcvCQKQSh1U7dLvq2OaBAFtsOnPU2
	LtNcatho81TcoQuMMlyi7nzipWr66cgFPb5kmKcnkuAfaXOH7VyUCVKb6SzXYlrl9w0vWAggUEd
	oE4XoJdANxsDJ9j750RInFueMSBce8tS3tu9pq6ckcLEU1qXqBAWWDtTW8rQtnfsR5NuGmQDmJH
	OIexmTmOFWsHzucJzNQ4RAMp7IrNO16y2F+66mxM5zlQCtPq1vABHVfGOTrEC2r2lGcSoHsWfuO
	7hjc0oizBfvgsOBTO+y3a+MYYr3MOhPMvtGsoeWqcxpsvqcXKw4wzfmRc533H7jViAkXa9ztxN6
	Zj5tHMQZJhVxX5aFb0j1a6Sa3VY7t2dZj6yoA00ej1ngQO5rcW9Nn442YONW+Y
X-Received: by 2002:a05:600c:8010:b0:4bc:2553:87af with SMTP id
 5b1f17b1804b1-4bc27a4d92amr68946435e9.33.1797013663689; Fri, 11 Dec 2026
 10:27:43 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
 <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
 <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com> <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner>
In-Reply-To: <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 10:27:32 -0800
X-Gm-Features: Aa3M54p__EgNFNCAsHF2U11xt8-pkK9VikJwdJMFLnCFsEB1SIxgQHjE-QY2Z0I
Message-ID: <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Christian Brauner <brauner@kernel.org>
Cc: Samuel Wu <wusamuel@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	pmladek@suse.com, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:35=E2=80=AFPM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Wed, Dec 09, 2026 at 05:56:35PM -0800, Samuel Wu wrote:
> > Christian, Andrew: with Reviewed-by from Randy on patch 1 and Petr on
> > patch 2, would you be okay with the remaining non-bpf patches (patches
> > 4-6, 8; fs.h, kallsyms.c, selftests/proc) going through bpf-next with
> > your ack?
>
> That won't work. vfs-7.5.procfs gives /proc/kallsyms its own
> file_operations for exactly these ioctls and drops ->proc_ioctl() and
> ->proc_compat_ioctl() completely:
>
>   7627a0f7e81b ("kallsyms: give /proc/kallsyms its own file_operations")
>   340f92d82f0f ("proc: drop ->proc_ioctl() and ->proc_compat_ioctl()")
>
> So 4 and 5 don't build on top of it. Both commits are in the middle of
> the procfs conversion so there's no small stable branch I could hand
> out either.
>
> Let's split it instead. Please rebase 1-6 and 8 onto vfs-7.5.procfs and
> I'll take them through the vfs tree. The rest can go via bpf-next once
> the kernel side is in mainline.

yeah, works for me, thanks!
