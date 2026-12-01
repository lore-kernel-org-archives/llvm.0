Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162045;
	b=CP8rR8Ajt5spAOqY45azx21JquLt0o205Gw2d8lfskhAIQAsgD4EJTeT0487kEFEmlSE
	 jr/fAaC7pYJWqKADWhDL2QKJ6rdsA3zcAa8mD87wUZm5vLKhFpiqJpt96B9EQRoTRbw+D
	 6Zisl+3e50RZi53ezdU9kjvSRGKFfFPIKTWmcUgzyI8ZhrcQWhT5ygR9umIP6SU9+grrP
	 CXMxvcvkmvafx+GMyrlr0+8MXZA+MjjaHMgwu7mAOXxPSAchQ1WrW5RVEgX3FiV70sCkV
	 dxlyvXQkgOUwD7qv+hcG1vhje0d39Qh2264zq4DvBjbbkJ4Ma/IQMtkMkf9BOaK+BLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162045;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=5IvAO+vGispgW0G4pEoK73fj1cyvYHMznTr63ToipCY=;
	b=c1Hk31wsKe03GLhnxwYk5TI/dadJxZo/X7tWbrxL2Smrt/5xCx0APRaM3s3UlzQCnvrn
	 KbAVbUGfDzySUac+NzFiLPBwNsFJymO0ipfmYsYXbtXgM5Lr5l1U15y+HRVz2fnskPo8g
	 fF9pkm/+TDFTVARmF0AZWNdcpZti57dSYiw2iKZSCv1T2iGBSwfdlMHjBhXS/96sKgwpM
	 CM1+j7X1HCQ85HGUwx1Tj2maULWs1VTqkWZMARt0KCpNrjPAxonUmeFfW37xi03Gb2WOp
	 9tE1T1F/NUPpyTr5ghNcF6tbU2d1dXsgEpllAylBbo4jFsSNPA6juoLpvqMwoMoxpYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=e8qptpAO;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=sr2eg+v7;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7CB8606A31A
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 21:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7CB8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=e8qptpAO;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=sr2eg+v7
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 44D7BEC1232
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 16:54:03 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Tue, 01 Dec 2026 16:54:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796162037;
	 x=1796248437; bh=5IvAO+vGispgW0G4pEoK73fj1cyvYHMznTr63ToipCY=; b=
	e8qptpAOIJpgbsGyc4Eu/GXLgMEL/hrTXo7s2hCf3LHKHKc4/72DJJpXthmFjcJv
	nkGkujGP2RaDYXpfdth/oRi6nyEYQbgtHvCydSTbV1uUk162qPqW0n0bdObbl+W4
	gr9bMTTi2sPW7Nh5IzEGPWKTydrafhqa/ou7kSgoi1nrD7ZOByl4aMUkRrp9E60R
	oKWdCbmi68Ww7PCn7uBt0+DBQkFAzt1NSCwbtSfBkGHlGPpQ5pogb5fhCdW5pxht
	LdUyyRc7PWeRvrm+OTETzYN4YRxZix41jm+O4si1uNpD2TOoruJtjJVn/Dchzh1F
	I/A2q7+vWTItZAsLxK9i8w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796162037; x=
	1796248437; bh=5IvAO+vGispgW0G4pEoK73fj1cyvYHMznTr63ToipCY=; b=s
	r2eg+v7uckvvEzPdh/D0KLZNfqNtDzevFB0fPXMOgHfJpSoWNTP43Vp0WoNZTco5
	0VXBS6rKT8KOoS1tPz5SQxKqD/e8sgF3RATsuxRJd5FsfdlXaa4lYOj64zrmb0g6
	AgKhQcEiAAPkxvtfZsgcs5oacG4uDfGUYUgHe78iIELtk95SxB8ZegZSjfdfpJ7n
	K5L3ptCJu/yB0O+uz3lAUC5EvqGAZ3vo3gZRGRsmtEZEla+zR7+at6mVCXbDvrP0
	3oNeVmpdEJot1DgqdEpUr8dMFEMY0DYDP2IisPbii1kw8MqP/tFXRjqWdS/svNIq
	qq6DI0sDTs/b4bPLd2ieg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796162037; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+; rt=PGxsdm1AbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:S6oZuIzhkHCokU8352gEXKni/pN3T/1YoWslGu0gWLU8J5e
	fY4ep9qqwgr+vjNEt7NIeqT30Av4qAj/e5IHwdF/7S5QY06965MFQaNsA0ixvn1m
	sgN8GZX1hdBC2Suy60mBFk4oHm3bxLZym8bbsBNL1UBIYsjV0v/U8qgA892iu60g
	TAxgV7pLhh9gdKbuGda98go7DyIai3FLCOtDdHxeUv4/9YrJuj0sxuDMnBq28JMg
	Outbowj+t4TPl+Fd6oCRKwk7mAWUlB6+kU/5DEWXTaCI2JKKDoORC0nYYM7CfwDa
	/L1YltT4jYkrqbkTrv9aNeWqDTbv8cgJiMmbRFw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6ngLKCSDELvX7T/78yjB3ox0yxIymPvZMUDPYBBjRyQ=:LOojts6NfVDAc6JVGOVSna+sdalmLP1cAbkkXD0mhU0=;
X-ME-Sender: <xms:8EEPa1sFsoOu8w1p06dNCH9hcBrOqB9bwcCe-FjkU0g7xzMh9R3ykw>
    <xme:8EEPa5TdDrlsalB_11wJWq5_MIvPgv7SoVHZYHzMhYCHdf7iuMquGZNbyelDiKLz2
    yiqZ4WHAVhTNrzQQ4SAAWTIuqKUXP5u76pPflK_iLjMDkdaW09oWbzh>
X-ME-Proxy-Cause: dmFkZTFVxBA02s44DdUZazA3m1IeOsj9ipV9QNAv9H5s2iaSI4rq9xinegs2QHM5D523zi
    qWgtL1AnUQWGdrMCShSfYVYLeROCK9PihwbqiZa0c6o2DQOQCu0UEYWZzmH4P9hcXkECy0
    i11EzzZMhvEfS/BfxRlmxr3Q3KtOTYRZMI1iMqmI05od9FMJKBfgh/tjKeFfYr5DKAv/wH
    YRMqebd6uehH/aeLPLHjK+GSZ2OdQatQtv7DepA/TH5fMWPn/1jou0PmmImo7qYvm7fHZY
    oFzy6ESTvPMyOOdnPetkX3gUEkeQ3ln7OK4A+Bn3kysNR9A6XkMkU/t4e/+DBlR8Aj+6Rq
    Wd20keok8J69Dwds1rxPNKhO3F+R/911ZuN/jsN6yelh8DDdrLhbP9/PDRB1nN3Xiu7Cvf
    2BscFsFB12XQuzvFYuctt6zSCNEDWIPawHW1wXW5/o2qzwjBZnVS08/TwPVV/Zx84Y1w2P
    SB9BEeUGBqkXo/uJuJ8A6G+5NrsYahwnHydwOz3fSV430p2mhAVXNzhSbrqEYhyJW6XxDP
    NU2mDx/OrwzJLa+NJP599/6gkqlLbSLQzEUQflyoKhdVzMcFldma9wSrBCZEPt+hRsMfOI
    Nrgf3xIuWPIglYtkyuvtRDwMi6eLouRbbT6ewT0s6LH/hSSimv5RKXv301cA
X-ME-Proxy: <xmx:8kEPa1oWKZmpkmQmoV4jzT3NXMI_v7zHuHlWh51FBOIlEsuD2y5CBg>
    <xmx:8kEPa-De9RkSle7BcCe6r3mvJXJlQgV5IVsLxL-EfLyV708-pRM2RQ>
    <xmx:8kEPa-dGXSeD6GelWeHNwPVUsFkXawuQfUc7IpiIaYWuTwJqt2ZEqw>
    <xmx:8kEPa-tZzKRKsgXUG3CtVYpVllikPCAxNsjRAF-ah_WmuceRBy0VSw>
    <xmx:9UEPawzTyETxIz8tACCpVmJVT5WcV0v06-T1RlA777NGj2-R2lNDpy6H>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 4FC2A32A0099; Tue,  1 Dec 2026 16:53:52 -0500 (EST)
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
X-ThreadId: A_daGNHD8ghR
Date: Tue, 01 Dec 2026 22:53:11 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Steven Rostedt" <rostedt@goodmis.org>, "Arnd Bergmann" <arnd@kernel.org>
Cc: "Kees Cook" <kees@kernel.org>, "Nathan Chancellor" <nathan@kernel.org>,
 "Nick Desaulniers" <ndesaulniers@google.com>,
 "Bill Wendling" <morbo@google.com>, "Justin Stitt" <justinstitt@google.com>,
 "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>,
 "Randy Dunlap" <rdunlap@infradead.org>,
 "Alexei Starovoitov" <ast@kernel.org>, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev
Message-Id: <23f85d0b-5d9e-4728-a969-5c083a1b33f2@app.fastmail.com>
In-Reply-To: <20261201101314.233335f6@gandalf.local.home>
References: <20261201090627.699022-1-arnd@kernel.org>
 <20261201101314.233335f6@gandalf.local.home>
Subject: Re: [PATCH] seq_buf: avoid clang section mismatch from seq_buf_terminate
 optimization
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Dec 1, 2026, at 16:13, Steven Rostedt wrote:
> On Tue,  1 Dec 2026 10:06:16 +0100 Arnd Bergmann <arnd@kernel.org> wrote:
>>
>> I'm unsure whether this should be considered a bug in clang or the
>> kernel, or what the best workaround is. The two options I considered
>> are:
>
> It's definitely a bug in clang. If it created a specialized version of a
> function and that version is now causing section mismatches, that's a bug
> in the compiler. The kernel did nothing wrong.

Not sure I understand, do you mean clang should skip the FunctionSpecialization
in interprocedural constant propagation altogether when building the kernel,
or do you think we should teach clang about the kernel's concept of what
functions are allowed to reference .initdata?

Is the clang behavior fundamentally different from gcc here? It seems to
me that gcc just didn't hit this issue because unlike clang it does
inline across sections.

      Arnd
