Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796864393;
	b=HBmwHcvqRazh98yiYfF/uN9nXjfzikS5sYxUWU5eroVDrpl0SqXxcVOhxCU3kXqM5EL1
	 XKKz96VXka5HmhnB0+H9ajwD/ovTgCJeSR8NnkvnqTZk+DoH8xvURoFNYlnkkzNbrBchS
	 K8WnHL2D+lbyeUG4NsP4cdnXzZ+OumSZD3dXypXsj3SvIYm6OIurtGCYDkPTI/I6Ui/yn
	 vxB7adltA4bA6vmX4NOyOfP6VZiPdLxhlkL9YLDj7qNLUoAXdw0MY7xo8EsW9L1/IBfyp
	 RsjLN2aECWlRb58ZaKgMts5ogmSLWyiYTw50yy5AHEE7rXwqcHFsHMZkCtA5g/k94Sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xejAZHOop9pfdKvsbe498xV13RA3mlWEOfjDxZL8Upo=;
	b=De8wbm7uBbQYjpZDTsTBM0CDPKCUW1WLlE46mQIKUYV3H/EQ8ObsUX31KFZBg7Yra87E
	 JvKYnvKVlyxgI+k7vxQki+NGuDVyNhGQOprKBm587q5tFRKCItu4XCPx0V++iBJUhGRy4
	 ZMolouYsOzKsvzv+v/lU9Rgw7kJR2IG1yq0Fux895ZE2r4Ou9Dt2ZzznGJJfTLuibDzXo
	 waGhuHDLx3p7M0vaR5jB611peC2ygq3YNQDdfAX/d6FAmc9uois/cPwCrgJj6/tl3uyR9
	 0tb6lnHIsdMxjNVFLjnJIvMN69jlVS3vfbQ0lzYkVyzz24NaLbYT+XS3r6wFAmZPbDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s9cd4iUC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74336606A327
	for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 00:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74336606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s9cd4iUC
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so9754205e9.0
        for <llvm@lists.linux.dev>; Wed, 09 Dec 2026 16:59:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796864391; cv=none;
        d=google.com; s=arc-20260327;
        b=Ogtk5xoa0mkjk7waocNQIqVfprzSGS1SAgmIz/Y8TYuBIi3bOzrLwgWLipRTJuRdDt
         gxVy5SMfahL1kbYeA67ZxkfoX3fM2C6A4gojC4ooXVZ+n8K9+zAPisMfgmWpzO2FabkQ
         pPpILDrtBfNAFGJBfWsLVQ5aq1ml8nxY8e0h23rtccKbPQ5A2rBIcQc1WgN0j/ayu+rf
         L8S1rbefTbR32sQ4+3qZwjKZQbGbc5CbljCB0LSZblvMovJY3mIYAD3xmh/145UAYPF+
         6TLfva+eLAfOWnWEAOz2srrNJzXSpv4/Tm2MCI7W0ikg290DfaWBVewyAT22kxglxI2W
         jewQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xejAZHOop9pfdKvsbe498xV13RA3mlWEOfjDxZL8Upo=;
        fh=f8LU0Rd5nHWdkhWQC78hrYDiakvvdLnk38wJrJFl9dY=;
        b=F2V948Bz6RxaVZuj173YhnJLyKtjUZHcpAtT3LfACNPqeCVe0OoSKcRQ0r+b+5Rh12
         DJI4V2IvJJLS+EervTjG53j1kcTgpfrSKRdkGHcYze4jw94ivH+FLMRlBjiZ+5vAF2io
         YvaG4Foq0idViXnpT7iFCxp+kAvPjJmTGq8zQO7RNQ/pm2MW26OJSymkXcl91L+/vsFd
         FtPbh0lZMSxDs6ycFegOiQMkuw9H4XLUOd1R91k0LZZSUEqCCbWT3YuA+rfY7cs+ukq0
         d/RdUzL0QbBpE2G0Gv/1Wfa97WXWTbXUtthwt0S4C5XIunPm+hQfo9wP7ZcyCaIaaqos
         uyKw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864391; x=1797469191; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xejAZHOop9pfdKvsbe498xV13RA3mlWEOfjDxZL8Upo=;
        b=s9cd4iUCclcDEIau16fBvfvQCxE+XZH3qLZ2lXxp2rlZB+fjE0q0S5wlAf2H0ZzQt1
         PItKAashOM/J30fIVtjcibgRJawV3YJgH0XhWusYcqT7sSPL1H1Sa2DVC6Y+vk1vTMx1
         zZx412P5jxycCfYirC7VU0DK6SWPhKHPh1JJISfe90tgF7Rm/ejlo7jDJaOutzeiM/Kf
         pILCtvR2ew06iTePZkoC+E9+9Ai0BDzwn9UxT6g3pacpX+d01LPMlWHMRUGi3yBZcmkI
         FMN9sl3qFb1e1OIWivRQQqJVHU7lVg9Ty7V1ebQb7/1twv62tYDhHyQ2pT8IdPfR0tSZ
         aDBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864391; x=1797469191;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xejAZHOop9pfdKvsbe498xV13RA3mlWEOfjDxZL8Upo=;
        b=jB0OK9YyT0+v2zein9PBjNUpuyMn1oRWQwYYqWBXUMqFHcovtP0LxiO9XVLy6Ox7s8
         gqGRvqBYe6g6jcac2527QVbjauXFObslrSG68PfMDtHLVzCVjiwS/b2dCFkQb8GK2dgf
         Pk1B80bomiNU3xuTEcORHsS4figMwWir0fjzX/mD94Z+VVSU5q7dtuPpTRN6ArN7Y8v7
         7zZqVkpA9x1OTWtDW714CM99lF5CehITldsDhakDAVX1gwQ22O3VbQeVzmVH04a0algy
         41yA1XXx1ZvzeMb+PuDLA2klIUlJzC9ZvtotgRCoWntbkLAg7dP0qTD2+a2QEMtc3kD0
         2VGA==
X-Forwarded-Encrypted: i=1; AL+hErEEuZVB2aVw3opBvEourrVDl/MYe718nRbuDrXxczmghAP7Mo3A7S2GvsjfVROecMzpCUu4@lists.linux.dev
X-Gm-Message-State: APuU4Z/jrlaHUuSbwv5Ub2+ntxUcMRloeTwNNs2ZJVheTO0/EiLG9DjY
	qW19PCOm0KdnvxsYXH+vVJA5yC5uJvlUFUp5eGzv8MuW8P78NkVsvLLPOisue3NpmvXJobhOZcH
	Jbb0VB9uNLJkRWLf385JZIZtJ7TKMFgc=
X-Gm-Gg: AZFdTZdueXIX6CYhMcMC8EuE6u6QNVi82tlvZ5ELleqc2bbXC9iSMbgNZ7nc495ILNf
	StKix0dDgQAoC5X5Q2DNalWKLVzjCgqfQVb15kyiwpLteElKPByMeN12OLHgh1udzp9//8+HZBs
	YbFQMpCpPNipVGCtGiOdHRVeiXuH3qUqxXtWD/Gb/buozpL9G0eNSvxf+ew1+g03M4yGNg/Fupv
	pN4UutadYQE+REBMQOKpy3oZgpu2lv9X93v2YpwUtET4XaJMnQ/TUZX6Hx5oAVlANyFdLGYGWO6
	5ctFkVW81cVaij8/bNmJ0Tpbb36WbHasf65WXrJYl1Yx3bAXW1Nb6glinAPc/Ej5YsVfWjP2wI5
	dfQ0llSCTJhuBPJZ9TWGyG/Ni0x0PPJYnyigZ7kcbyJaUhbjnUYqFeHD9fw9TWNzFeB8aMG6GCM
	fF1ZD69yW3OSs1wqtro0Flg/Pjc9isAp7+k1zSEaM=
X-Received: by 2002:a05:600c:1986:b0:4bb:81b2:c801 with SMTP id
 5b1f17b1804b1-4bc0ed26b08mr80354955e9.20.1796864390708; Wed, 09 Dec 2026
 16:59:50 -0800 (PST)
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
In-Reply-To: <20261202001344.2721429-12-wusamuel@google.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 16:59:38 -0800
X-Gm-Features: Aa3M54r4I2TN8UU3IlkO4JVuTcNHwXpwXFIsLB8PzOmHk7aF0oy3rr9FisS3fJg
Message-ID: <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Samuel Wu <wusamuel@google.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	akpm@linux-foundation.org, pmladek@suse.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-doc@vger.kernel.org, bpf@vger.kernel.org, linux-modules@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 4:15=E2=80=AFPM Samuel Wu <wusamuel@google.com> wrot=
e:
>
> /proc/kallsyms is the primary interface for userspace to query the kernel
> symbol table. However, resolving even a handful of symbols or addresses
> requires reading and parsing the entire text file, which is often several
> megabytes and takes thousands of read() syscalls.
>
> This patchseries adds two ioctl() commands to interface /proc/kallsyms:
> 1. KALLSYMS_QUERY_BY_NAME: Finds a symbol by name, or by prefix with the
>    KALLSYMS_QUERY_NAME_PREFIX flag. The default is to search vmlinux
>    followed by modules, but userspace can specify a specific section with
>    the optional query_module. Each call returns one match along with the
>    match position, such that subsequent ioctl() calls can continue with a
>    (position + 1) call.
> 2. KALLSYMS_QUERY_BY_ADDR: Finds the symbol that covers query_addr. A
>    caller that needs an exact match can compare input, query_addr, with
>    the output, sym_addr.
>
> Both commands fill a shared struct kallsyms_query_sym, with fields:
> address, size, and optional name and module buffers. Buffer lengths are
> in/out; on -ENAMETOOLONG the required sizes are still returned. As with
> the text file, return values adhere to the same permissions (such as at
> open() time), otherwise the ioctls fails with -EPERM.
>
> For version compatibility, each struct carries its own size, so the
> command values do not change when the structs grow.
>
> libbpf uses KALLSYMS_QUERY_BY_NAME to resolve typeless ksyms. It matches
> exact names plus "<name>.llvm." prefixes, as well as indicates if there
> is name ambiguity; this keeps the semantics identical, while still
> getting the performance benefit.
>
> 1. libbpf typeless ksym (8CPU Cuttlefish VM, BPF):
>    Metric                      Text parse  KALLSYMS_QUERY   Change
>    --------------------------  ----------  ---------------  ------------
>    Resolve 11 typeless ksyms   152.6 ms    4.41 ms          ~35x
>
> 2. Perfetto symbolization (8CPU x86-64 VM, 175k-line):
>    Metric                      Text parse  KALLSYMS_QUERY   Change
>    --------------------------  ----------  ---------------  -------
>    Init                        131.0 ms    0.04 ms          ~3000x
>    50k symbolizations          28.6 ms     3.5 ms           ~8x
>    traced_probes VmRSS         15.0 MB     4.5 MB           -70%
>    traced_probes VmHWM         23.7 MB     4.5 MB           -81%
>

The series looks good to me and numbers are pretty great, looking
forward to be able to use this everywhere.

Not sure which tree this ought to go through, though?

Either way, for the series:

Acked-by: Andrii Nakryiko <andrii@kernel.org>

> Note: Main reason v4 numbers are slower than v2 is that ambiguity
> resolution in libbpf requires extra ioctl() calls.
>
> Patch overview:
> - Patch 1: register existing PROCFS_IOCTL range in ioctl-number.rst
> - Patch 2-3: Add linear scan for modules and BPF JIT symbols
> - Patch 4-5: Add ioctls to QUERY_BY_NAME and QUERY_BY_ADDR
> - Patch 6: Document new ioctls
> - Patch 7: Sync new ioctl UAPI definitions into tools
> - Patch 8: Add proc selftest for both ioctls
> - Patch 9-10: Use QUERY_BY_NAME in libbpf and add BPF selftest
>
> Changes in v4:
> - Added linear scan in bpf_kallsyms_query_name() and cond_resched() in
>   kprobe loop (per bpf-ci)
> - Renaming few functions and variables for consistency with existing
>   convention (per Andrii and Petr)
> - Return first error in kallsyms_copy_sym_to_user() (per Andrii)
> - libbpf: dropped the local #ifndef (per Andrii)
> - Rebase patchseries on bpf-next
> - v3 link: https://lore.kernel.org/all/20261113221248.3535369-11-wusamuel=
@google.com/
>
> Changes in v3:
> - Add new and missing ioctls in ioctl-number.rst (Randy)
> - Split into two ioctls() BY_NAME and BY_ADDR (Andrii, David)
> - Add shared struct for both commands (Andrii)
> - Add optional name and module inputs (Andrii)
> - Encode size 0 in commands and keep the sizes in structs (Andrii)
> - Add an optional module_filter (Andrii)
> - BY_NAME searches vmlinux, modules, ftrace, BPF JIT and kprobes (Andrii)
> - Add one-by-one pagination for BY_NAME (Andrii, David)
> - Add prefix matching (David)
> - Do not return hidden BPF JIT symbols (bpf-ci)
> - libbpf: retain semantics (match ".llvm", fail on ambiguous matches) and
>   fall back to text parser on error (bpf-ci, Andrii)
> - Added module_kallsyms_find_name() as a separate patch
> - Selftests: report skips with a reason (sashiko)
> - v2 link: https://lore.kernel.org/all/20261023001603.560210-8-wusamuel@g=
oogle.com/
>
> Changes in v2:
> - Replaced the BPF syscall approach in libbpf with the more generalizable
>   KALLSYMS_QUERY ioctl() on /proc/kallsyms, per Andrii
> - Added KALLSYMS_QUERY_BY_ADDR for address-to-symbol lookup
> - Added proc and bpf selftests and procfs documentation
> - v1 link: https://lore.kernel.org/all/20261009130708.1370675-1-wusamuel@=
google.com/
>
> Samuel Wu (10):
>   Documentation: ioctl-number: Add PROCFS_IOCTL_MAGIC range 0x10-0x11
>   module: Add module_kallsyms_query_name()
>   bpf: Add bpf_kallsyms_query_name()
>   kallsyms: Add KALLSYMS_QUERY_BY_NAME ioctl to /proc/kallsyms
>   kallsyms: Add KALLSYMS_QUERY_BY_ADDR ioctl to /proc/kallsyms
>   docs/procfs: Document KALLSYMS_QUERY_* ioctls on /proc/kallsyms
>   tools: Copy KALLSYMS_QUERY_* definitions to linux/fs.h
>   selftests/proc: Add KALLSYMS_QUERY_* ioctl tests
>   libbpf: Resolve typeless ksyms via KALLSYMS_QUERY_BY_NAME ioctl
>   selftests/bpf: Test typeless module ksym resolution
>
>  Documentation/filesystems/proc.rst            |   9 +
>  .../userspace-api/ioctl/ioctl-number.rst      |   2 +
>  include/linux/filter.h                        |  11 +
>  include/linux/kallsyms.h                      |  10 +
>  include/linux/module.h                        |  13 +
>  include/uapi/linux/fs.h                       |  58 +++
>  kernel/bpf/core.c                             |  25 ++
>  kernel/kallsyms.c                             | 357 ++++++++++++++++++
>  kernel/module/kallsyms.c                      |  57 +++
>  tools/include/uapi/linux/fs.h                 |  58 +++
>  tools/lib/bpf/libbpf.c                        |  69 +++-
>  .../testing/selftests/bpf/prog_tests/ksyms.c  |   9 +
>  .../testing/selftests/bpf/progs/test_ksyms.c  |   4 +
>  tools/testing/selftests/proc/.gitignore       |   1 +
>  tools/testing/selftests/proc/Makefile         |   1 +
>  .../selftests/proc/proc-kallsyms-query.c      | 248 ++++++++++++
>  16 files changed, 930 insertions(+), 2 deletions(-)
>  create mode 100644 tools/testing/selftests/proc/proc-kallsyms-query.c
>
> base-commit: 595782f6799a3eeed50b3dd1fb954cc8ce3689ac
> --
> 2.56.1.911.g883d8bcb20-goog
>
