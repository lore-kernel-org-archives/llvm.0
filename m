Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133040;
	b=NbxZhLImCUmZLa1dzI4JAoQV6cEe76t+e9cfirrrfOJa/ylvGUpRCp+8QvPyG4zlpTE0
	 ofEpPlDPIt6dwJjKqQUDVqryT1Lcd4W4iVn37W3J8d1D0B2qTm8pSKiD8/8WQgKDxn1XM
	 XLjqLX8UyqOzLRryRXJxAdtXBIXVh1rz9cvDfDZT3HOCJfc2Qe3V7/Ju8NE1AmIURMEwp
	 OSwueWO9ErXVBhQ/on7OjBlAqo8STxqDG/b/bNM1waA01TCHfX8tRclKc17F9XjNkjUsu
	 RjxTx68Mmhc9WOys1W5luM6ZdriepKnLYEPNmQ5OcMn/bATP6zdd/q7lr0Hd3gaNUIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133040;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=KRIo37vU5LDa3GaDdop35Ye5VQ7+xkVF0xJV4EQUyJc=;
	b=vGG0NGTiUaM3uxiQwxPES0OrotL/oNLfKBCZxVXcRBYTUWlwt7S93y2cIS9LI4JPHcBf
	 34gPVto9KC9aAmNChu96B6TQ5dog2qBHBbcWtJXZP/2mZpf+QpetTHCaNfn8RLqy2jiVU
	 eAEgLXIkkrGEcqeVYUTW2EyVT/y8emTObA5rPgRLLzMHTWIBaTKJnGiOxR1NwDORUjxat
	 5I9Z10Md0XyW6IQXL1eO6v8Fho4TqaWSpsiPxBg91MOP4Uh1xJt0YDdanQD5Oukdcs+2b
	 nhp9sHU8ZQz9vYHmvN3OIBej9bGdRpxZ+ES/APzYd5dvTzEJuJt1SEu3a9v6JrgItPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTF2iTcV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECCA606A31A
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 13:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTF2iTcV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82CD71F00897;
	Tue,  1 Dec 2026 13:50:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796133040;
	bh=KRIo37vU5LDa3GaDdop35Ye5VQ7+xkVF0xJV4EQUyJc=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=KTF2iTcVmFdJqFqiMQzmhcaEoqEz81OLFoQvViN+LKGADh1oYtW9r5xpx/gw1vv+W
	 +C91MLDgTD1HItgkMY3ea8DJALrgUZv/haF3ig2hV7wA2/0F6VMqnnHbaPvCSX5Pbr
	 7xs/M+TkTEr2ns3NDhjQKhG7QyefpoxkplM/BAq9ld++dDvaBFT7s/MZuVP58dTZKJ
	 f/VsLs0NJmDOUcZEM3nEpbszzcT06juoNLfau8Q0oCW5d0KKTTzfWQ91u9ceKJzZwq
	 B3JD1tsiuhplKM4oaZdJkDulh8RzP1bFSvGvgjwTLxotn6tTp6L4q2iOA1SePO0zl5
	 fBQsh7ENVoPkg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id D463F198003A;
	Tue,  1 Dec 2026 08:50:37 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Tue, 01 Dec 2026 08:50:37 -0500
X-ME-Sender: <xms:q9AOawy2PKVWeCBCIxBcaEj38_DEFPJAHXPKLbVGv2RbU-bbWW5TsQ>
    <xme:q9AOa_EeB_2YnLn0JOq2z3pfwx7NnkI81J9E1bqFZwxJujc0rW6bn8QHoQZZk25Xb
    nmZivuA-4VV97-XNc17jGmJz0CeDM2arePZlKQe_ASWq2nZ8mFCnkw>
X-ME-Proxy-Cause: dmFkZTFV5PTmfcAf5ixvgI6Oqp0XYPg0LNHwVtAEMyewWOTTzb7Ik2hAyO6laAPUGwyu5x
    fZOw0jcFmiBcXHXIvVl4qi7KbqjmVjiHivVLNcFr3che0feiE4SDmDE/upNCo//9zstCZF
    v2FtlDDEwlX8lQ08NK1+KDOWX64gpCSEthKwEWj6rHxUyH5fvo4Rb2WnM8aFcFpPm45OV8
    mEoU+CI4xn8lZuEMPa8f86UnvsZuGRoQurIHkIGVZ5tvjwssiqscfeA/7id/bRNLxeLqvn
    FBU6lqBXrNQm+IIP9MR89yvOT++caYJFkBm1EuYkj8S4nN53r4K+EB/m5kJeGcJ6Zq+8qW
    SNTz0AAJWE5HeZS6PIMQebWkPDJJXP45Qlzc5ngmyetaSFBYIgFrRBcokP5ayi8wbE1zOd
    GxUP+v2G5ZxfLVnfENu8EF9Dlwmv9uoHfpAT3HJVBMUObOffpm6Tlgb/XQWhvg5NHaDM2z
    XUGoj7QG0vg88pjcVLxy8y4OB+cHxfd/HWGGxve55trtxxFNdXjq3tjZs4aqvKhBc/uz5H
    e2gTAcLnFDZ8JGHqdJkOnq1WOyupsRCbMLWFqZI/XJomIIn054TRQIzKtu+0udR13IE6zj
    tCV0+hZthA/LRfS13T+SNRPOrPgXoCrTIQ514wnp9TjVm5csUttQ7Llmi7LA
X-ME-Proxy: <xmx:rdAOa2aJY7rRA3JkPkDR08gjfbfFA3CLaRrqjMuxcGBJPxZAIRdToA>
    <xmx:rdAOazeEKDr4aS_j_PNUobeAohfODGvb7aLWPaDEthNmPBF8iz3vtw>
    <xmx:rdAOaw0RmDLh_spzMIRGbzDCTITmgmwssRoqaSXLjUpo14iYHuLfyQ>
    <xmx:rdAOa6LrdbZYJ6ie1mzqt8SjHoo0eD2qIyOj9S-GgzM8DeF1_iJvBg>
    <xmx:rdAOa_GdzeoUSqViWOcsS425yifpAB-LAgjPLmdyJMlRE8di1NYGx1Bn>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 4AA72F80093; Tue,  1 Dec 2026 08:50:35 -0500 (EST)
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
Date: Tue, 01 Dec 2026 14:50:15 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Catalin Marinas" <catalin.marinas@arm.com>,
 "Ard Biesheuvel" <ardb+git@google.com>
Cc: linux-arm-kernel@lists.infradead.org, "Will Deacon" <will@kernel.org>,
 llvm@lists.linux.dev, "Arnd Bergmann" <arnd@arndb.de>,
 "kernel test robot" <lkp@intel.com>
Message-Id: <638a6732-47e1-4efd-868d-53e13eaec4ec@app.fastmail.com>
In-Reply-To: <7ef4ec68-6fee-477c-a270-a3a0eae7bf50@app.fastmail.com>
References: <20261130175121.1358891-2-ardb+git@google.com>
 <aw7IrcvlNbqt9Lem@arm.com>
 <7ef4ec68-6fee-477c-a270-a3a0eae7bf50@app.fastmail.com>
Subject: Re: [PATCH] arm64: Fix transient negative image size observed by the linker
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Tue, 1 Dec 2026, at 14:29, Ard Biesheuvel wrote:
> On Tue, 1 Dec 2026, at 14:17, Catalin Marinas wrote:
>> Hi Ard,
>>
>> On Mon, Nov 30, 2026 at 06:51:22PM +0100, Ard Biesheuvel wrote:
>>> From: Ard Biesheuvel <ardb@kernel.org>
>>> 
>>> LLD occasionally errors out with a mysterious 'assignment to symbol foo
>>> does not converge', usually with a 16k page size kernel config.
>>> 
>>> This turns out to be caused by the evaluation of the SPAN_NR_ENTRIES()
>>> macro using a preliminary value for _end that is below KIMAGE_VADDR,
>>> resulting in the difference to become negative. Subsequent passes
>>> usually recover from this, but not always, hence the config-dependent
>>> error.
>>> 
>>> So ensure that SPAN_NR_ENTRIES() returns 1 for spans where the end
>>> address is smaller than or equal to the start address. This never
>>> occurs on the linker passes that matter, but prevents the iterative
>>> algorithm that LLD implements from diverging.
>>> 
>>> This reverts commit dc0a08394804 ("arm64: Work around convergence
>>> issue with LLD linker"), which is superseded by this change.
>>> 
>>> Reported-by: kernel test robot <lkp@intel.com>
>>> Closes: https://lore.kernel.org/oe-kbuild-all/20261129124345.eiR8unSx-lkp@intel.com/
>>
>> Is this happening with your efi-zboot-elf branch only or mainline as
>> well? If the latter, we'd need a Fixes tag and cc stable. I'm not sure
>> what Arnd tested on.
>>
>> Your branch moves the INIT_IDMAP_DIR_SIZE and INIT_DIR_SIZE reservations
>> inside the sections and they depend on _end. IIUC, they become part of
>> the section size and moving '.' backwards is an error. I found another
>> report on your branch, not sure it's related but it looks like it's
>> caused by wrapped values:
>>
>> https://lore.kernel.org/all/20261120005637.8iy6yHZU-lkp@intel.com/
>>
>
> That just happens to be the branch where it was found this time, but
> it is not related to any of those changes.
>
> Arnd's testing should be entirely unrelated to any of this.
>

I double checked: the randconfig from the linked report fails in a
similar way with v7.4-rc1 (but on a different symbol)

ld.lld-22: error: address (0xfffffff882fb4000) of section '.init.data' does not converge
ld.lld-22: error: assignment to symbol __init_end does not converge


