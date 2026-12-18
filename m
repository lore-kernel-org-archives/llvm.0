Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=129.27.2.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626302;
	b=xZ8/kizhixcM3XDyAPv5AggikR3AeS1YP86uKHGsbF7EEJB2NBSpwt2Fq2Vsx62a5BzH
	 X3kga0ylQSEQYEu0N/TA1enniN1VCtJvxtr7Vs0XHnOrFbWeYVqNQg9LuWFJEpi3+I6+J
	 S1MjdpEAtHljDxOEPmMn7FGKZjZpdaeA1OgX+Pm4oVs8S0I1A3ikHB4+P4qM6WzBXisJC
	 EyVF5ImTi/Qt4M2hWGzQ2RgWko3kOkYEQgmprs/cX5h8mc1PJZPahHrCSE8uLlkpOF+oA
	 sjDutplY79hoFiwpP8BsJFUaW5RG53fdLvr2CWhxTupBS380eTvJjseM4ABcrIFLQBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626302;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-TUG-Backscatter-control:X-Spam-Scanner:
	 X-Spam-Score-relay:X-Scanned-By;
	bh=fA/GC+pZHv6Kf3FFy1mXpuyaMKKcNX1IWiYeg4TnIPY=;
	b=1aY5ahz1fTJvwQoLy2de3//un07qw8dZRqMphu1Vi5Nh+AfSknRU0U/PMksvTfeXgnyO
	 PCTNPizg03osiWXRqakhk8reT6eo2qGiDElxU44jQp+yJZlplJf8nsyY3oGov+2q+ez6R
	 Qp2vHrvgfil66qmJKYCODiuKoLWCakRM8oMRl2GBjXE74OcQB8ZvsuWXLi7iXOMDtHXhz
	 JVAxfms5d3Iai1kGg8ObrUcrQ8E1UfXyge2xtXg4bhIAS7eHZZa+qo/hVWQ2/pVA/BN9l
	 zCIuUiI9JBkzNKuZJmRQNS92cow8Xudn38uYgyC6A5qAUpBl22zZ9yIb8XZ+7biFUGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tugraz.at;
	spf=pass smtp.mailfrom=tugraz.at;
	dkim=pass header.d=tugraz.at header.i=@tugraz.at header.a=rsa-sha256 header.s=mailrelay header.b=rAjoaaEF;
	arc=none smtp.remote-ip=129.27.2.202
Received: from mailrelay.tugraz.at (mailrelay.tugraz.at [129.27.2.202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3230E606A32D
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 20:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3230E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tugraz.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tugraz.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tugraz.at header.i=@tugraz.at header.a=rsa-sha256 header.s=mailrelay header.b=rAjoaaEF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tugraz.at;
	s=mailrelay; t=1797626284;
	bh=fA/GC+pZHv6Kf3FFy1mXpuyaMKKcNX1IWiYeg4TnIPY=;
	h=Subject:From:To:Cc:Date:In-Reply-To;
	b=rAjoaaEFmUCn4f4LbeYBlWLDh1VjiQGh1kXLJ7oSgkhkbN1B59SaLEbo6FIFOI1MB
	 DTs730nm/9Zy8cpthEA6oztpXSSVUudeNxOZHRKNeJkDLOBRfHTz0kMBkRE24ZIILP
	 K2YV6u6N4Gm1752FCEaCH1kKYDZ86sZOrYTv013E=
Received: from vra-169-79.tugraz.at (vra-169-79.tugraz.at [129.27.169.79])
	by mailrelay.tugraz.at (Postfix) with ESMTPSA id 4jrfc96qxTz9s0w;
	Fri, 18 Dec 2026 21:38:01 +0100 (CET)
Message-ID: <a7b0cb335148166be02ca2624f758817d8ed08b2.camel@tugraz.at>
Subject: Re: [PATCH v3] sched/topology: Avoid unsequenced accesses to
 jiffies in sd_init()
From: Martin Uecker <uecker@tugraz.at>
To: peterz@infradead.org
Cc: bsegall@google.com, dietmar.eggemann@arm.com, juri.lelli@redhat.com, 
	justinstitt@google.com, kprateek.nayak@amd.com,
 linux-kernel@vger.kernel.org, 	llvm@lists.linux.dev, mgorman@suse.de,
 mingo@redhat.com, morbo@google.com, 	nathan@kernel.org,
 ndesaulniers@google.com, rostedt@goodmis.org, 	stable@vger.kernel.org,
 vincent.guittot@linaro.org, vschneid@redhat.com
Date: Fri, 18 Dec 2026 21:38:01 +0100
In-Reply-To: <20261126115032.GE49833@noisy.programming.kicks-ass.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-TUG-Backscatter-control: G/VXY7/6zeyuAY/PU2/0qw
X-Spam-Scanner: SpamAssassin 3.003001 
X-Spam-Score-relay: 0.0
X-Scanned-By: MIMEDefang 2.74 on 129.27.10.116


Hi Peter,

because I happened to see this mentioned somewhere else, some clarification=
s
about the C standard.

>=20
> On Wed, Nov 25, 2026 at 01:03:11PM -0700, Nathan Chancellor wrote:
> > On Wed, Nov 25, 2026 at 11:32:31AM -0800, Nick Desaulniers wrote:
> > > On Wed, Nov 25, 2026 at 1:46=E2=80=AFAM Peter Zijlstra <peterz@infrad=
ead.org> wrote:
> > > >
> > > > On Wed, Nov 25, 2026 at 12:23:35AM -0700, Nathan Chancellor wrote:
> > > > > Clang's warning is ultimately pointing out that jiffies may have =
two
> > > > > separate values in this initializer because it is volatile and ac=
cessed
> > > > > twice and the order of these accesses is not specified. This coul=
d
> > > > > result in unexpected or inconsistent behavior depending on the co=
de
> > > > > author's intent and whether they realized the variable was volati=
le or
> > > > > not.
> > > > >
> > > > > As two separate accesses is not necessary here, add a local varia=
ble to
> > > > > hold the value of jiffies before the designated initializer so th=
at a
> > > > > consistent value is used for initializing both members, clearing =
up the
> > > > > warning.
> > > >
> > > > None of this tells me why we should not just disable that warning a=
nd
> > > > get on with life.
> >=20
> > See below, I believe this warning has general value (but maybe not
> > here).
>=20
> Yeah, not here.

The Clang warning has a misleading name: It implies the behavior
is UB because the access is unsequenced while this is not the case
for initializers.  For initializers, they are indeterminately sequenced
which means one is sequenced after the other but the order is not specified
(also bad not as bad as UB).=20

>=20
> > > I think the warning has value generally across the tree, even if this
> > > particular single instance "isn't a bug, per se."
> >=20
> > Hard agree. Just because this particular instance is not a bug does not
> > mean future instances won't be. We pay a small cost to silence the
> > initial instances then we get to see what it flags in the future. If it
> > turns out there are never bugs, we can just turn the warning off
> > globally (we've done it before) but I'd rather have hard evidence of
> > that first; to me, these initial instances don't count. No maintainer
> > has objected to the other patches I have sent for the other instances o=
f
> > this warning and there were not all that many for how much code the
> > kernel has.
>=20
> I just don't understand any of this. Perhaps I'm being super dense, but
> calling this UB is utterly stupid IMO. It is trivial to define what
> should happen here and make the compiler do it, although perhaps it is
> not what people expect -- but at that point you can have a warning about
> performance, rather than it being UB.

I agree. Also I would say most in the C committee nowadays agree
with this. There is quite some effort to remove UB from the standard
and in particular some effort to remove the UB related to sequencing.

Compilers could help by just ordering these accesses left-to-right
and documenting that they do this.  (Function arguments are evaluated
right-to-left on some compilers though, so this will probably remain
implementation-defined)

> Most all of this is me being distrustful towards the C committee about
> volatile; they hate it while we live by it.

The importance of volatile is well understood in the C committee.
(It is the C++ committee that seemed to hate volatile.)

> But I really don't see the difference between two jiffie reads in an
> initializer vs two jiffie reads in random code. Its just two reads that
> cannot be fused, big deal.
>=20
> So they're making a big deal out of the unsequenced thing; but at the
> same time they're eroding actual sequence points; I mean WTF ?!
>=20
> So function calls used to be a sequence point; but then they allowed
> auto inlining (without the use of the inline keyword), and guess what?
> An inlined function is explicitly not a sequence point.

From the C standard's point of view, inlining=C2=A0has no impact on
sequence points. There is still a sequence point before the call.

>=20
> So they cannot be both concerned about sequence *and* erode sequence.
>=20
> All of this just sounds like a whole pile of wankery without actual
> merit.

> Also; the purported justification of UB has always been room for
> optimization, but volatile is the anti-thesis of that, it explicitly
> does not allow optimization. Marking something with volatile as UB is
> just batshit.

I agree, there is nothing specific about volatile that would make
this UB=C2=A0though.  And all this sequence-point related UB will hopefully
be removed in C29. =C2=A0

(BTW: Removing UB from the C standard is rather painful work done by
volunteers,=C2=A0 and any help would be much appreciated.)

>=20
> I mean, I suppose I can apply the patch, but I'm not buying any of it.
> This is not an improvement, it actively makes clang worse!


Martin


