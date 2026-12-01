Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131765;
	b=e169hbsF9lFUFp1U17rsTmo8oyxvXqExUf/6RuoB0yhxx5olB3eR1tvsNKaMvm6cUR5J
	 zTFL+u51q4OETLzyAMNCSWmk6ittIzLEFIDHA7AYNLne26iej2bBrL9MhGD6klKQSWZxF
	 8Xg71RWmQQR81qU0ZZ64qwLnAHuW+5RltjwnI4NhICQP82xy9PeDJdOAoUCYWMACGS8e8
	 1IYIwgLL6OZkuu3UduwFSnwPN7pnwlRFLB8a426WGMfxrIEAIARan1oF//YlwwoCAf8mR
	 y6zw15b/uqfcIE/yForwnWzWrN9Q0h1B/LWHFAyAfp9TSSSZ9BzyGCL6mdisk4O/elg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131765;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=TWbCt1GyS7jbV/+pSSnQQUw2fn6Oz2WuyN9/1nEuFjk=;
	b=z0ecy9NDN7gB3d+lNIFr1SFGXxMWwpUqV03uvm4W0sMTHWrw5660gi5X8knC3PJ7I/a8
	 ySndx/DCK1DfxaJoDAMX2haot5YsKUD5oDcDxCfl3hfUg3aEAAaAZhgdx/dWizasL1Sbo
	 1wIfVh85780qvyZIxkAI4ejnUQ+/mNWA8hbUxoUh4B2pqYS4uanniBcFHxuzzI555JyWu
	 f+Zzk59QT33G4279B+rQBCTWVbgctGTCkVSxHKUkGNY7kKc6O9/FFEEyLImxL09eFrUg0
	 170nxWp6mkOtUIr7GH1Wz1Wye3LchtNMif1NMubpA4lPfPRjCdGWm5JSAUPD8hNsNQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iW3RCXw0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D0A606A327
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 13:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iW3RCXw0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6A4E1F00897;
	Tue,  1 Dec 2026 13:29:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131765;
	bh=TWbCt1GyS7jbV/+pSSnQQUw2fn6Oz2WuyN9/1nEuFjk=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=iW3RCXw0dB0f/Eiu2OKIX2vZ4AWPDYX0dEGqPhmiqyfUMWbgOytA90tEiut/WYg79
	 m4rBOgmWaiQKhGIHBD67CaMFGr4D7zgRE3ZB70rUkLR0uXMtp9r81c4iBSCyPPuFrl
	 IDSWXXKQJMz9dMdI5uJ3my7WLLElUBuMNThAMIyQ+Xu1W4ia88c6VLXrQ3IKSjX10h
	 p/31Gta2UXQE374inTgBgz1BdpmLwoG2S3pd+IwQxXLWC0wHVx/EB+kHaLlXbAAIV7
	 BhIwZGu3ygB2jyODs9fqrFzZkI7MB9eSOox05K0TvrzI8YK4eUI35Ie3NsY2HGHFY9
	 tii7xpUrC4drg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id E637B198003A;
	Tue,  1 Dec 2026 08:29:22 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Tue, 01 Dec 2026 08:29:22 -0500
X-ME-Sender: <xms:scsOa7n6J_-NRlbtAfndmX6TwrmN07Gjez93DMn4l4vhPWk6yfVV0A>
    <xme:scsOa5rKYvtLmkP7_cprK5MilLYUcMxo0xU45zkuk1lFcdyWjG5t99IW1ytBaJ-TU
    dmpWCk4T37TVgmYTAb_GKSlJ74XDZMn6G45HYKNCVasD3YH4c7Ze89F>
X-ME-Proxy-Cause: dmFkZTE+KJnhYrUZWMa6wu0my1ZZVj2EnHnP8ziaHMfHtZsk9Y3cc4+nweV7zC78uIMCCg
    MB5uvzqylT7VqEfmD01hR+7rMQm3Gtdtqfgv58AMDgO1Jtf6XeySizuFY17BqDaJCgSltK
    1dJatL4ss9aZWKCiFVrvyiSg/hAMnyxT6pRRTMBkXML5rAHWDGfSwmmxXSdiblMbdfgTuB
    yXysg5Q7z8FHuXmJsVKlTTrZ62Dn20pyaYOUUdAv0CMLV2dSSZTiVRt5OydkIlXUtJk+Vv
    GLgyXr9efYf23zQBegRhHnflZOJR7q7hI6aN7BNnEWVasMEgFbbA9+I+LxHvFc3msCMGZJ
    T0nnt5OmO/qh1JFBupCzyb+49zddLh8uYNLzAJRLA8eLClRVGwUM9cyilnJPOKn5u0J0s8
    mOB/ecnKwtWc0O2zCHHop7F3vJc5CibrN8Y4JDu3qCL0dJSNdkIBl69oRrRD1UOm/Bk+gi
    53jgU8Rw+nkRczpP0OM5sY4GSogQysI0FrtLnn1yoR0OwFdy3yoTfnDkLnfi9Qvu3cde8W
    Z+NG76oqYWxSfj+4fnx6pdCcHtV0Jd6Z9mAC62Tak0Kv0Cay5DscIXDKWG5ApSBC5Kj6cp
    Ml1TVjvKPZ35Glznv5tJiQ5g/7a7GxFShq7QSsGH4QnIWbg03ANi2PQJIo6A
X-ME-Proxy: <xmx:sssOa9PNIW86tfdZXd021ydAwHtRnnLmMJogJyVc8hHX16RiCmL3DA>
    <xmx:sssOa6CUIbs8wmknNNoAkzWJ3RlxE2etJtPpPZDe6zx7R9ZavJm60w>
    <xmx:sssOa8JjLhBRh5OwPaLU3F4e4IdeGsllt1eOGnN-x7ehqgLyHPeCbg>
    <xmx:sssOa7PAoVKEGFFJor9hhLV3_EU8ICrW-F2yrJYrvOnjDPWpp0KGaA>
    <xmx:sssOay6ckPS2r98Tf7hNl-J8F-wJ4PubsDmKX64uQtBlpVY38yooM6lD>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 181A4F80093; Tue,  1 Dec 2026 08:29:21 -0500 (EST)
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
Date: Tue, 01 Dec 2026 14:29:00 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Catalin Marinas" <catalin.marinas@arm.com>,
 "Ard Biesheuvel" <ardb+git@google.com>
Cc: linux-arm-kernel@lists.infradead.org, "Will Deacon" <will@kernel.org>,
 llvm@lists.linux.dev, "Arnd Bergmann" <arnd@arndb.de>,
 "kernel test robot" <lkp@intel.com>
Message-Id: <7ef4ec68-6fee-477c-a270-a3a0eae7bf50@app.fastmail.com>
In-Reply-To: <aw7IrcvlNbqt9Lem@arm.com>
References: <20261130175121.1358891-2-ardb+git@google.com>
 <aw7IrcvlNbqt9Lem@arm.com>
Subject: Re: [PATCH] arm64: Fix transient negative image size observed by the linker
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Tue, 1 Dec 2026, at 14:17, Catalin Marinas wrote:
> Hi Ard,
>
> On Mon, Nov 30, 2026 at 06:51:22PM +0100, Ard Biesheuvel wrote:
>> From: Ard Biesheuvel <ardb@kernel.org>
>> 
>> LLD occasionally errors out with a mysterious 'assignment to symbol foo
>> does not converge', usually with a 16k page size kernel config.
>> 
>> This turns out to be caused by the evaluation of the SPAN_NR_ENTRIES()
>> macro using a preliminary value for _end that is below KIMAGE_VADDR,
>> resulting in the difference to become negative. Subsequent passes
>> usually recover from this, but not always, hence the config-dependent
>> error.
>> 
>> So ensure that SPAN_NR_ENTRIES() returns 1 for spans where the end
>> address is smaller than or equal to the start address. This never
>> occurs on the linker passes that matter, but prevents the iterative
>> algorithm that LLD implements from diverging.
>> 
>> This reverts commit dc0a08394804 ("arm64: Work around convergence
>> issue with LLD linker"), which is superseded by this change.
>> 
>> Reported-by: kernel test robot <lkp@intel.com>
>> Closes: https://lore.kernel.org/oe-kbuild-all/20261129124345.eiR8unSx-lkp@intel.com/
>
> Is this happening with your efi-zboot-elf branch only or mainline as
> well? If the latter, we'd need a Fixes tag and cc stable. I'm not sure
> what Arnd tested on.
>
> Your branch moves the INIT_IDMAP_DIR_SIZE and INIT_DIR_SIZE reservations
> inside the sections and they depend on _end. IIUC, they become part of
> the section size and moving '.' backwards is an error. I found another
> report on your branch, not sure it's related but it looks like it's
> caused by wrapped values:
>
> https://lore.kernel.org/all/20261120005637.8iy6yHZU-lkp@intel.com/
>

That just happens to be the branch where it was found this time, but
it is not related to any of those changes.

Arnd's testing should be entirely unrelated to any of this.

>> diff --git a/arch/arm64/include/asm/kernel-pgtable.h b/arch/arm64/include/asm/kernel-pgtable.h
>> index 229ee7976f69..929b5ac39981 100644
>> --- a/arch/arm64/include/asm/kernel-pgtable.h
>> +++ b/arch/arm64/include/asm/kernel-pgtable.h
>> @@ -42,8 +42,17 @@
>>   */
>>  #define EXTRA_PAGE	__is_defined(CONFIG_RELOCATABLE)
>>  
>> +/*
>> + * LLD may evaluate SPAN_NR_ENTRIES() before _end has assumed its final value,
>> + * and if the chosen preliminary value happens to be below KIMAGE_VADDR, the
>> + * linker may go off into the weeds due to the negative result, ultimately
>> + * leading to a 'assignment to symbol foo does not converge' error.
>
> Nit: it's probably implied but the negative result is actually a very
> big uint64_t number. Not sure it needs any clarification.
>

Essentially, yes.

>> + *
>> + * Work around this by ensuring that SPAN_NR_ENTRIES() returns '1' in such
>> + * transient cases. The final pass will observe the correct result.
>> + */
>>  #define SPAN_NR_ENTRIES(vstart, vend, shift) \
>> -	((((vend) - 1) >> (shift)) - ((vstart) >> (shift)) + 1)
>> +	((vend) <= (vstart) ? 1 : (((vend) - 1) >> (shift)) - ((vstart) >> (shift)) + 1)
>
> This looks correct.
>
>> diff --git a/arch/arm64/kernel/image-vars.h b/arch/arm64/kernel/image-vars.h
>> index 19d602e45523..7fc1417aab14 100644
>> --- a/arch/arm64/kernel/image-vars.h
>> +++ b/arch/arm64/kernel/image-vars.h
>> @@ -154,17 +154,6 @@ KVM_NVHE_ALIAS(kvm_protected_mode_initialized);
>>  _kernel_codesize = ABSOLUTE(__inittext_end - _text);
>>  #endif
>>  
>> -/*
>> - * LLD will occasionally error out with a '__init_end does not converge' error
>> - * if INIT_IDMAP_DIR_SIZE is defined in terms of _end, as this results in a
>> - * circular dependency. Counter this by dimensioning the initial IDMAP page
>> - * tables based on kimage_limit, which is defined such that its value should
>> - * not change as a result of the initdata segment being pushed over a 64k
>> - * segment boundary due to changes in INIT_IDMAP_DIR_SIZE, provided that its
>> - * value doesn't change by more than 2M between linker passes.
>> - */
>> -kimage_limit = ALIGN(ABSOLUTE(_end + SZ_64K), SZ_2M);
>
> dc0a08394804 ("arm64: Work around convergence issue with LLD linker")
> was about the circular dependency (_end -> INIT_IDMAP_DIR_SIZE -> _end).
> Does that earlier problem go away with your patch here?
>

Yes. The earlier problem was not as well understood as it is today :-)

dc0a08394804 failed to update both occurrences of _end (it missed INIT_DIR_SIZE)
or the issue wouldn't have happened again, as far as I can tell. But simply
avoiding the wraparound in SPAN_NR_ENTRIES() is sufficient.


