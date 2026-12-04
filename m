Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342431;
	b=pvRrlP7lfIaHSx64A49C2X2yY+6DMg82KpdbJHNOfleEOEQxKJXe6RtkoFFHFsmtE5QC
	 UHSXzUr8m2FndESGa1QqV637ik2jcCsvOvcWeT16eopLIe/PpjZ/CQ2oddxbLVAIQm2bG
	 xOq6Gas5FuAlLD74UzGX/9Ohf7FXL3p3vfVC6zmVRl2l9bJagnI0KOmlSbStKZ0IItk3a
	 v9qBmn2S1bUnj6RCf+6ZyMBTWmTtXL3z0356Fg147fbM0EnLsWUaxcjIDeV7upumXPO+Y
	 8a0X8R/Ets9tfn9TLEHsqrzwd/4lojzUMM2cxV2VuTlAcpL1bs3CpzPlsrzTvRTj7ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342431;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=SnyPI8s3LaSNPkDyB0P1kuElGDCWTOCTb23k5NKDVOI=;
	b=tA+wg3Bcq1gXZcTGGqPLfm9nD8zi2drPFPqjTMfWdRci4/QBQnOPaMnCTHrrH1miDa2k
	 HFURiGxiRqFIEVu4N+NFzuAA7n8qQqPSFSBy56Wk2g8KQl6iMozV2pbmcTgiNoy25U83n
	 f/b5xVR7tim0u+DWFcipFdLOKbzAwCRN7EZWQljJxXe1in3Lm1mrVGSJiYqs464tnIvV9
	 M/7omtofnVKMzLMaRAOfPc+2k+pW59Tn4iAW+6leU7q0of3eVK7hZm70BjgSp2mtzzz0/
	 VULqDFKv6S4PI6u5DRAhyznhhCk1+bT5yYSa6MX59EawF/mHcVBNKIn3yvKwvJR4FyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dshU+CC1;
	arc=none smtp.remote-ip=91.218.175.43
Received: from mta0.migadu.com (out-43.mta0.migadu.com [91.218.175.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD621606A682
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 00:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD621606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dshU+CC1
X-Envelope-To: llvm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=9NGnF5mMRmmI0InvEsdJDOmTwv8WRfqqUyZn0zh3FpA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796342428; v=1; x=1796947228;
 b=dshU+CC1Q7mVeMH85j+CqiDWFFAA7bt06VPTBW2Q5R2HkqY6c0REmxaqW/KTpCpSyH26nTlF
 FAoqizfhCKAHKj2mdKuSUNbQ2EKgfoA5X0a7Tt+u2hInm5oF4sl3mE+UGFFnSseHvSN4PG5Shrx
 JvazPr7hFhTg2gZ5Lwo+S+ds=
X-Envelope-To: llvm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 15894db2aa4be1e2;
	Fri, 04 Dec 2026 00:00:22 +0000
X-Mizu-Trace-ID: 15894db2aa4be1e2
X-Migadu-Flow: FLOW_OUT
Message-ID: <c9a5f5ba-fa01-4dbb-a60c-f93abc5da909@linux.dev>
Date: Thu, 3 Dec 2026 17:00:17 -0700
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] percpu: do not put btf_type_tag on per-cpu variable
 declarations
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: dennis@kernel.org, tj@kernel.org, cl@gentwo.org, chris@chrisdown.name,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, bpf@vger.kernel.org,
 andrii@kernel.org, daniel@iogearbox.net, acme@kernel.org,
 yonghong.song@linux.dev, eddyz87@gmail.com, martin.lau@linux.dev,
 nathan@kernel.org, ndesaulniers@google.com, morbo@google.com,
 justinstitt@google.com, llvm@lists.linux.dev
References: <20261117220824.609017-1-vineet.gupta@linux.dev>
 <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org>
 <DNAI9O880A4Z.3AT1X3EJ6KHCM@gmail.com>
 <71419c88-4411-4962-946e-d01968e44cfe@linux.dev>
 <DNAPMU4HJ0JT.2GRZYJ1G9KU29@gmail.com>
Content-Language: en-US
From: Vineet Gupta <vineet.gupta@linux.dev>
In-Reply-To: <DNAPMU4HJ0JT.2GRZYJ1G9KU29@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/2/26 6:35 PM, Alexei Starovoitov wrote:
> On Wed, Dec 02, 2026 at 12:04 PM Vineet Gupta <vineet.gupta@linux.dev> wrote:
>>> It's really GCC behavior. clang does fine as-is.
>> Because clang ignores the construct GCC warns about.
> For the variable, yes.
> But clang keeps the tag in the type of &var.
> this_cpu_ptr(&var) gives PTR -> TYPE_TAG 'percpu' -> T.
> So this commit will remove 140 such valid tags?
> Doesn't seem fair to clang.
> I'm probably missing something.

TL;DR: those tags are worthless: nothing can reach them.

No variable, struct member or function parameter has that type, so no 
BTF record points at them.
The verifier would not use them anyway. It finds a per-cpu variable 
through the .data..percpu DATASEC, not through a tag, and it reads the 
percpu tag only on attach function arguments and struct members.

They come from typecasts: the accessor macros cast to the type of &var 
in __verify_pcpu_ptr():

     const void __percpu *__vpp_verify = (typeof((ptr) + 0))NULL;

clang records the type of each explicit cast in DWARF (GCC does not), 
and pahole turns it into BTF with nothing pointing at it.

A simplified example:

     #define __tag __attribute__((btf_type_tag("percpu")))
     struct S { int a; };
     extern __tag __typeof__(struct S) v;    /* before: tag on the 
declaration */
     extern __typeof__(struct S) w;        /* after: no tag */
     int f(void)
     {
         return (__typeof__((&v) + 0))0 != 0;    /* cast only */
     }
     int g(void)
     {
         return (__typeof__((&w) + 0))0 != 0;
     }

     $ clang -g -O2 -c t.c -o t.o && pahole -J t.o && bpftool btf dump 
file t.o format raw
     [1] TYPE_TAG 'percpu' type_id=3
     [2] PTR '(anon)' type_id=1
     [3] STRUCT 'S' size=4 vlen=1
         'a' type_id=4 bits_offset=0
     [4] INT 'int' size=4 bits_offset=0 nr_bits=32 encoding=SIGNED
     [5] PTR '(anon)' type_id=3
     [6] FUNC_PROTO '(anon)' ret_type_id=4 vlen=0
     [7] FUNC 'f' type_id=6 linkage=static
     [8] FUNC 'g' type_id=6 linkage=static

[2] -> [1] is the cast in f(), and nothing refers to [2]. With this 
patch the kernel looks like g(): its cast is the plain [5], which the 
kernel needs anyway.

> if not should we push/pop -Wno-attributes around that one construct?

This might be moot given above. Still it would be hard since there is no 
one place to put it.
The pragmas cannot go inside DECLARE_PER_CPU()/DEFINE_PER_CPU(), because 
the caller writes "static" before them and "= init;" after them, so the 
pop lands in the middle of the declaration, and GCC rejects that:

     error: expected '=', ',', ';', 'asm' or '__attribute__' before 
'#pragma'

So it would have to wrap each per-cpu declaration of a struct or union 
type, about 650 of them, at which point we might as well do 
-Wno-attributes for the whole kernel.

Thx,
-Vineet
