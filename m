Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206414;
	b=XEY/KysY8Rl2NWEvSrnaAycmFplKKH7p9rNEaGSZYs+IpQv3l5QKc9b9Z+xK0DkFTRA5
	 1KnGlLwFh6Ngx6puHiiVoKT1h1lyoLjKA333qdVXivcJOnFSc73IDnM5cdbNXb4adyWXa
	 yNpi2FH01RmjF+whVAwNUcv6NXOapPbw3BXhDSvI14kqGfiW8ppfnRMbAQxbs2BMeswYO
	 M5lPJvzGxStXjkkhxWRyb53ea30vn4Y/g2ZpN3xcjZk3eVTYC0cLNMtIkClR9iciV+JYp
	 fVHf/tS2Ri2Xlg61eBovyV5ZeK/czulXmYOkQTTiJ/vvLcgQNhJ5nS0njd7FvLHRqXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206414;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=m4zARjV4/V9PIAQS1o2ZbWGM986/Y+KkFtJPsWJGhdY=;
	b=NDOxpj+An52DyuvdYq5L/C8hi8pPkkkcm+2z1TS/f4ARUMHA+SUL88CJZ6DHRQ83z69A
	 +BOqjIU4i54/tSDRch0fMcAMGVKVn8pkqR3JxJVlo1ghzAygR032mR+CGdo5gcOmvAjzA
	 zX7m0mTE8VWLHIfhDT7qV1SwkCd7J/Giz7I/9sDS82hxSZtC+Px613pFgBPyGcbaPkKsT
	 qu+2v8qV3wIaC5ou7jiGUuFjWYsl093xeDXmAlVj1FXWTp60dhdgrmiuMkEWE1zK81Alz
	 ERa0JMi6U9PuWNh+HBbnPNMWclq5zI9XAFEBiFZ19iROIp14vr8BEuNjpLnfxcLOMgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJ4r6yM0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30003606A31A;
	Wed,  2 Dec 2026 10:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJ4r6yM0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38B681F000C1;
	Wed,  2 Dec 2026 10:13:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206413;
	bh=m4zARjV4/V9PIAQS1o2ZbWGM986/Y+KkFtJPsWJGhdY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=EJ4r6yM0h6u+JLFbzCPJ3katf6heuOgZmzpX2/iXRjSwsq0+fgBn8uDJZ/RyB8WxV
	 AAv8FzhoUiQgeAsxAnoOPZL2ZOxe++VZ5MrDRsQ8eb4o619pJ+Sf7zZNoaa+OHuj5x
	 rt9ogM4bk+3sJDVWELD7wkZKy9pAg88zlKx3ucRSjhZWAAqAP13QWezGHXNaVSKAH0
	 lU6RRNShbND6a1LMte/luODBS5WKrWS3OYbWbsJuLL3zfxN7oPP/kDLBp/DJhZ4cOX
	 D/svjuzO21UWxI1M9UKEhA8i3RRVpu1Fk99FQuJooMGpNZlZJGt1ND48WF0WW1LqYU
	 FragwhxP3Cx/g==
Message-ID: <2b03573f-da09-479c-a87d-6ac41737caa8@kernel.org>
Date: Wed, 2 Dec 2026 11:13:24 +0100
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
Subject: Re: [PATCH 1/3] powerpc: Add support for 128-bit cmpxchg
To: David Laight <david.laight.linux@gmail.com>
Cc: "Nysal Jan K.A." <nysal@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
 Jeevitha Palanisamy <jeevitha@linux.ibm.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Ryan Roberts <ryan.roberts@arm.com>, Andreas Larsson <andreas@gaisler.com>,
 Usama Arif <usama.arif@linux.dev>, Kevin Brodsky <kevin.brodsky@arm.com>,
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
 <20261125174035.1412724-2-nysal@linux.ibm.com>
 <82516881-5ffa-40f6-9d6a-549fcbb0ab00@kernel.org>
 <20261202095747.0009eb79@pumpkin>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261202095747.0009eb79@pumpkin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 02/12/2026 à 10:57, David Laight a écrit :
> On Mon, 30 Nov 2026 18:58:11 +0100
> "Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:
> 
>> Why a memory clobber ? Is it to get a barrier ? Otherwise I see no
>> direct hidden memory modification in the sequence.
> 
> I found something horrid during testing:
> The compiler (gcc) will spill the value of a memory operand to stack.
> So:
> long f(long *p)
> {
>      register long x asm("r3");
> 
>      asm( "opcode %[x],%[p]" : [x] "=&r" (x) : [p] "m" (*p));
>      return x;
> }
> compiles to:
> f:
>          ld 9,0(3)
>          std 9,-16(1)
>          ori 2,2,0
>          opcode 3,-16(1)
>          blr

What 'opcode' is that ? Because powerpc is a RISC processor, there is no 
way ALU operation can operate on something else than registers.

With xor as opcode I get:

   11              		.previous
   12              		.type	f, @function
   13              	.L.f:
   14              	.LFB0:
   15 ???? 00000010 		.cfi_startproc
   15      00000000
   15      017A5200
   15      04784101
   15      1B0C0100
   16 ???? E9230000 		ld 9,0(3)
   17 ???? F921FFF0 		std 9,-16(1)
   18 ???? 60420000 		ori 2,2,0
   19              	#APP
   20              	 # 5 "toto.c" 1
   21 ???? 7E030278 		xor 3,-16(1)
****  Error: operand out of range (-16 is not between 0 and 31)
****  Error: syntax error; found `(', expected `,'
   22              	 # 0 "" 2
   23              	#NO_APP
   24 ???? 4E800020 		blr


> That really isn't what was intended.
> (I suspect it can also to the same for an output.)
> The only way I can see to avoid that is to explicitly pass the address
> in a register and use a memory clobber.
> 
> I wonder how much asm assumes a "m" operand references the
> 'obvious' memory area.
> 
> I'm not sure what the 'ori 2,2,0' is for.
> I also tried casting the pointer to a struct with a 'char x[]'
> member - that generated an ICE when it tried to copy it.
> Using volatile makes no difference.
> 
> David
> 
> 

Christophe
