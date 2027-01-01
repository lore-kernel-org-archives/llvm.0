Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=202.18.120.236
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798840729;
	b=FsTmZfPDLTAGjhg4JHWaFI4tLxOGzXbPRlwYdH84JITWtnTL8I81PEkNanONj0qNANes
	 QHDgFtF4ovzYCmBwFUQC21ExTR8mXH/HZIlv5UUaBVQpuIej+9jbMT5MX/vaxAZfYzh69
	 PFJ7xU9Yx0wyYVFekaNlwc6NAjFpxoKHpNxawXq6PKsmIef28Y4Tn6FyxHiLrCip7tLgX
	 wVFJc2c6TcFGY1mfwhaCIEqRe4DC7f15Yuql5lb8A8DuGA7YyvEZc1E3fvNDP/lqgPozH
	 TV6P2/sGCsmytg6c7y4oa4QBo6DXWwR+fpBW4b8i4ZK9RwHCJwc7dviqD/ncsTj+IfQ==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840729;
	h=DMARC-Filter:DKIM-Signature:CBR:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=bQW7iOwt+vSoGXRR5WFJWGfjBY5B4b0l/sEscyXmQSE=;
	b=pWxhKgSGVfDiiylSo0zqyFAnf55In8g1LT77Ea1cFYe1kleD4Z3As8u6ignkwg8q6HSk
	 xDmU09oi6jRieJzb5v2CQCbobNZl2Peah9DHaS2oEPpXBCvzDuHn6+e0i59nSb31Cr9NG
	 XVod0hm1nxkapcEfj1cG7mhW9sJ6GaVnNhnEZv3LwZIwZ5D3p0IYnAQ3rqc9a61NuCGUj
	 DTnDgfm24vpn8NZQnb5Z2N7CYvzzFdjVpOX7+QyWrB4qhS5goX8HZAfOHYU6S1VLnykHN
	 /D9zI99obswFqaP4aznpwHWzpGtufOi7w2t7RUW0HXv7vHbEyZmbtBtCpFeYN/MoCdQ==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shibaura-it.ac.jp;
	spf=pass smtp.mailfrom=shibaura-it.ac.jp;
	dkim=pass header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=shibaura-it.ac.jp header.b=D50mPT22;
	dkim=pass header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=google header.b=I6oPQZAV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=202.18.120.236
Received: from maildeliv2a.shibaura-it.ac.jp (maildeliv2a.shibaura-it.ac.jp [202.18.120.236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C3E4606A68E
	for <llvm@lists.linux.dev>; Fri,  1 Jan 2027 21:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C3E4606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=shibaura-it.ac.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shibaura-it.ac.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=shibaura-it.ac.jp header.b=D50mPT22;
	dkim=pass (1024-bit key) header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=google header.b=I6oPQZAV
Authentication-Results: maildeliv2a.shibaura-it.ac.jp; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.199
ARC-Seal: i=2; d=shibaura-it.ac.jp; s=shibaura-it.ac.jp; a=rsa-sha256;
	cv=pass; t=1798840723;
	b=NZ4bjtJ3z7kJ+Ucw3ZkNn59kK0p6wL1Q21F83xVwix562tzVKO6MQtkXuJDa40+udPAR
	 C+fPOyyLQOx8ewPaMpNT5zfXZqhQA7m8WE3oepNCeAyZuMNmnA77rOy+ZuvhuFz9p9QDz
	 1bI/L7SIK/iDaoR3zcacXncj0fb9tdyGUY=
ARC-Message-Signature: i=2; d=shibaura-it.ac.jp; s=shibaura-it.ac.jp;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840723;
	h=DKIM-Signature:DKIM-Signature:MIME-Version:From:Date:Message-ID:
	 Subject:To;
	bh=bQW7iOwt+vSoGXRR5WFJWGfjBY5B4b0l/sEscyXmQSE=;
	b=Ko6c3opUbw2wveSKH1nD2PbZSyN1JrYry2cXyfp7+fL3f3SMY0Eimfnj2ljGtIC2Md1X
	 Ps+O0Oc47EKQ1fJJYTf5AulEEhbSfLTC92kvYlV7gtqUIucojfIiL5oOaO8zUffYppJyC
	 DozqP4CWUIULy+AACa6HHiefjOeVvgi6ak=
ARC-Authentication-Results: i=2; maildeliv2a.shibaura-it.ac.jp; 
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.199
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=shibaura-it.ac.jp;
	s=shibaura-it.ac.jp; t=1798840723;
	bh=t4LsLaf9PlTmC0RJKxxpzVuJam6wyyAcmON4PjubYAE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
	b=D50mPT22yiTJZT6cYYJbP7hzGEpjJLgxXAUAqp1hE+0MiwmzLrmVFt/GR/IP3fQPm
	 hlLbj8rtsyaj0eR757UZHXFONjzzzktnzrvpYIgmWoKoCvzt4+4yVLNr03xfrrgq9s
	 Erz7TvK7ey8/Q1wLUowWwPEk2bwyoQk+Pkxab/gE=
CBR: GWALL_O365
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by maildeliv2a.shibaura-it.ac.jp (Postfix) with ESMTP id D84C55A016E
	for <llvm@lists.linux.dev>; Sat,  2 Jan 2027 06:58:43 +0900 (JST)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c55ba309c2so10615607b6e.1
        for <llvm@lists.linux.dev>; Fri, 01 Jan 2027 13:58:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798840722; cv=none;
        d=google.com; s=arc-20260327;
        b=oiwF+6eV6A+HBl4AM07APyKwxFACG4OY4iRuNVw97ZPN9zWKVBv8Wykyb1GgbTPZF0
         rJOVh0xiWFua/Kiq1xYQXwmbsLIc/kXRosMb628bhWjoJeayjeSaJ6ZOv7UhFSEzvXiV
         bczLTqlA2SrFDVha5TmSsqAssirG9P87XwF/BGBLTczJ5vuyJqdPvztpfffgS/V781l+
         kN09eKuvJw0WXgk/ZiNr3tnc+9yOqyjEEcwnD6ZpL+pZZDczKORvwj+DyIqiras3smFE
         omYStmgTxRJQNhKyibEESiRRqPq/78zCtnB2bGHawb31rbydOZrQ+EiFdYz5IsvylXCh
         4DHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bQW7iOwt+vSoGXRR5WFJWGfjBY5B4b0l/sEscyXmQSE=;
        fh=cB3hTnY8xVc3ok6XoXu8xIxu4acA9dFcDYxZsdv0sd0=;
        b=Ru2xCWRCg1L+hD52pJukKzvPHuFgtXb+aAmfyr5UysuVl9xizuZy5lv/l0gXMsiy0O
         8o8ibQJPwKrtteTOaUSfxFPmq0PJ5qDlcf7/MIvdWGuyEo2KK6upPlOILVoLzg99W9hx
         U1lZf+sb2pKZDnAcju9wTkjunlw4w2M2WGFXOoioEs956Jdex8lONfP9M/OCr3/d5seg
         iYDSfFve6bl9MYLnHHQQk4ctKA6qRvD0e7/OjisjJR7VDJpHws0bs9gGsdfiM0xsoQsS
         UsmCrQK7PZqjMd0JqMWm3i7KuBYyIaR4hiwYI4H+ddI2j5TLEPmM23o7Qe4zSIuCvj15
         6FTQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=shibaura-it.ac.jp; s=google; t=1798840722; x=1799445522; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQW7iOwt+vSoGXRR5WFJWGfjBY5B4b0l/sEscyXmQSE=;
        b=I6oPQZAVWNBibtn2IKSCztPzXpEByrpaHTJ+EOgmvfOGpkttne0Sd6nD+8b60fe69f
         HKBvj0GUBAJ80wB3XIgAwPkkD1VNGUpCKcxwd2gK0OGiTvDgwQGFWZQUX/Nv9NAVzQTw
         9mpybwYe5oa0S2rJUG9yDgjGJQdbfnq9q7AW4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798840722; x=1799445522;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bQW7iOwt+vSoGXRR5WFJWGfjBY5B4b0l/sEscyXmQSE=;
        b=vhMvfhPvBVLwOYuj5VjneHeUMjGjFufSlFU18dueOMcyQbogqTXTTXn0ygM0II35jF
         tw+in0PqO9qfcxVYVXZsVSrIFAPRNRfg9RIHIbXl60fiL9DKm4zgzb08cdaDFC+V8n5E
         A1Bkf5nPwhMt7Z1WC4re4babjyzpUWY4S+4hlxc/K9OgmyyJ9kVTHItJoYCx5LiLucke
         qUaTzHUZA0AfMmaAX2epAqScTTiL3zUVWstGfhiJGcSwF5u3WJKPsu2Jrh6wBYDLxFcY
         wAQVqHzohXBfIGTRB/gnzqMkXokuuCYfDyn4ncs4qwPcslMwSLqJgbCpncoz8xCa3Els
         JUHw==
X-Forwarded-Encrypted: i=1; AL+hErFLvK1A3at4xt+KgF016ae+19NrQLCNAc3m3eer0Y1y+z16OqfFgedD1hI+TeOXysIt1TbK@lists.linux.dev
X-Gm-Message-State: AB4q+uErW79CDLg2I0s5wUPxTF7nYVLQjmnM4hMqdvp/x1DHvTNkBqvf
	76Ege3Hc0DOHcELgbbaHcPZB2utABpykqgwIcFrnnwX73a/YxB88dTzxira+5gO0GL9hzyn53eM
	H7NV/6IVZf1KxlDTU5Vo3eMo0TnSeRwLb7hu7p6ffP6Y1RdmYbSvdSfzbZRUszcbLJUfJyL4LOj
	4oA4eYFnhdz75VrS8lOClrmOAfyXvmiOY0gv39bOaSEYOeCiKuXtp8
X-Gm-Gg: AZFdTZcCNrtG3S9UBOgrrC/DQyYIK0JfH+1kGFXK/viaHygwezLyMoUl0khuuMAgl2U
	TZtxV7ZFQK4fvkWF6OPf0CzpH6Ha2U/vq9SwDDL1UXIjX/Zexb6mbA4U63Dmvi6uDQYCswCH6pm
	uRqWDsF9Q9vKLSiqCXn4V20/r1WgNij4B3jifxhwiKClYNPFGW7W7bmOilJ50AI54uaNhu+8lug
	hKKa66RUwLKw1xFeHVWAQho230=
X-Received: by 2002:a05:6808:15a4:b0:571:846e:6f06 with SMTP id 5614622812f47-5899c4bfaa4mr29055553b6e.21.1798840722411;
        Fri, 01 Jan 2027 13:58:42 -0800 (PST)
X-Received: by 2002:a05:6808:15a4:b0:571:846e:6f06 with SMTP id
 5614622812f47-5899c4bfaa4mr29055538b6e.21.1798840721936; Fri, 01 Jan 2027
 13:58:41 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAO+_YLVa4CEa28ZYPji0Y+BY39Gt_uSM+kh-duZCnKrZf9dUHQ@mail.gmail.com>
 <4f0dc891-3826-4b92-a58f-eaa3962d7f8c@infradead.org>
In-Reply-To: <4f0dc891-3826-4b92-a58f-eaa3962d7f8c@infradead.org>
From: "Tasuku, ARAI" <mf20005@shibaura-it.ac.jp>
Date: Sat, 2 Jan 2027 06:58:31 +0900
X-Gm-Features: Aa3M54q8UrB0_a2_vMSkGN5G7dceHCmTj9f-CO1lQAGXdJkD4fOZwiKua8kLXvE
Message-ID: <CAO+_YLWjPWZxeNHw8t8cAcmd-R8YKW6ZxY94k36WLyd2k5Ftjw@mail.gmail.com>
Subject: Re: [PATCH] gen_compile_commands: Drop *.o from the help text
To: Randy Dunlap <rdunlap@infradead.org>
Cc: Nathan Chancellor <nathan@kernel.org>, nsc@kernel.org, linux-kbuild@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000003d3cec0664093e3c"

--0000000000003d3cec0664093e3c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Randy,

Thank you for pointing this out.

I apologize for omitting the actual patch in my previous email.
The intended change was as follows:

diff --git a/scripts/clang-tools/gen_compile_commands.py
b/scripts/clang-tools/gen_compile_commands.py
index 8d14b81..858a859 100644
--- a/scripts/clang-tools/gen_compile_commands.py
+++ b/scripts/clang-tools/gen_compile_commands.py
@@ -57,6 +57,6 @@ def parse_arguments():
     parser.add_argument('-a', '--ar', type=3Dstr, default=3D'llvm-ar',
help=3Dar_help)

     paths_help =3D ('directories to search or files to parse '
-                  '(files should be *.o, *.a, or modules.order). '
+                  '(files should be *.a or modules.order). '
                   'If nothing is specified, the current directory is searc=
hed')
     parser.add_argument('paths', type=3Dstr, nargs=3D'*', help=3Dpaths_hel=
p)

Best regards,
Tasuku Arai

2027=E5=B9=B41=E6=9C=882=E6=97=A5(=E5=9C=9F) 1:57 Randy Dunlap <rdunlap@inf=
radead.org>:
>
> Hi,
>
> On 1/1/27 2:20 AM, Tasuku, ARAI wrote:
> > Commit 321648455061 ("kbuild: use obj-y instead extra-y for objects
> > placed at the head") removed support for passing individual object
> > files, but the help text still lists *.o. Such paths are rejected
> > with "unknown file type".
> >
> > Update the help text to match the accepted inputs without changing
> > input processing or compilation database generation.
> >
> > ChatGPT assisted with the source and history review, reproduction
> > tests, and preparation of this change. Claude assisted in reviewing
> > the proposed fix.
> >
> > Fixes: 321648455061 ("kbuild: use obj-y instead extra-y for objects
> > placed at the head")
> > Reported-by: Omer Zalman <omerzalman42@gmail.com>
> > Closes: https://lore.kernel.org/all/CAGLNFZfd65P3C7wd=3DShsG3BwVqx56-3F=
TXRARvFXVoXEJmj6Lg@mail.gmail.com/
> > Signed-off-by: Tasuku Arai mf20005@shibaura-it.ac.jp
> > ---
> > Omer proposed restoring *.o support in the original report. This
> > patch instead corrects the help text, since support was removed
> > intentionally in the 2022 change.
> >
>
> Where is the patch? I dont' see it...
>
> --
> ~Randy
>

--0000000000003d3cec0664093e3c
Content-Type: text/plain; charset="US-ASCII"; name="gen_compile_commands_v2_body.txt"
Content-Disposition: attachment; filename="gen_compile_commands_v2_body.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_mydjb4560>
X-Attachment-Id: f_mydjb4560

Q29tbWl0IDMyMTY0ODQ1NTA2MSAoImtidWlsZDogdXNlIG9iai15IGluc3RlYWQgZXh0cmEteSBm
b3Igb2JqZWN0cwpwbGFjZWQgYXQgdGhlIGhlYWQiKSByZW1vdmVkIHN1cHBvcnQgZm9yIHBhc3Np
bmcgaW5kaXZpZHVhbCBvYmplY3QKZmlsZXMsIGJ1dCB0aGUgaGVscCB0ZXh0IHN0aWxsIGxpc3Rz
ICouby4gU3VjaCBwYXRocyBhcmUgcmVqZWN0ZWQKd2l0aCAidW5rbm93biBmaWxlIHR5cGUiLgoK
VXBkYXRlIHRoZSBoZWxwIHRleHQgdG8gbWF0Y2ggdGhlIGFjY2VwdGVkIGlucHV0cyB3aXRob3V0
IGNoYW5naW5nCmlucHV0IHByb2Nlc3Npbmcgb3IgY29tcGlsYXRpb24gZGF0YWJhc2UgZ2VuZXJh
dGlvbi4KCkNoYXRHUFQgYXNzaXN0ZWQgd2l0aCB0aGUgc291cmNlIGFuZCBoaXN0b3J5IHJldmll
dywgcmVwcm9kdWN0aW9uCnRlc3RzLCBhbmQgcHJlcGFyYXRpb24gb2YgdGhpcyBjaGFuZ2UuIENs
YXVkZSBhc3Npc3RlZCBpbiByZXZpZXdpbmcKdGhlIHByb3Bvc2VkIGZpeC4KCkZpeGVzOiAzMjE2
NDg0NTUwNjEgKCJrYnVpbGQ6IHVzZSBvYmoteSBpbnN0ZWFkIGV4dHJhLXkgZm9yIG9iamVjdHMg
cGxhY2VkIGF0IHRoZSBoZWFkIikKUmVwb3J0ZWQtYnk6IE9tZXIgWmFsbWFuIDxvbWVyemFsbWFu
NDJAZ21haWwuY29tPgpDbG9zZXM6IGh0dHBzOi8vbGttbC5pdS5lZHUvMjYwOS4zLzEwODY3Lmh0
bWwKU2lnbmVkLW9mZi1ieTogVGFzdWt1IEFyYWkgPG1mMjAwMDVAc2hpYmF1cmEtaXQuYWMuanA+
Ci0tLQp2MjogSW5jbHVkZSB0aGUgYWN0dWFsIGRpZmYgb21pdHRlZCBmcm9tIHYxIGFuZCBjb3Jy
ZWN0IHRoZSBzaWduLW9mZgogICAgZm9ybWF0dGluZy4gVGhhbmtzIHRvIFJhbmR5IER1bmxhcCBm
b3IgcG9pbnRpbmcgb3V0IHRoZSBvbWlzc2lvbi4KCk9tZXIgcHJvcG9zZWQgcmVzdG9yaW5nICou
byBzdXBwb3J0IGluIHRoZSBvcmlnaW5hbCByZXBvcnQuIFRoaXMKcGF0Y2ggaW5zdGVhZCBjb3Jy
ZWN0cyB0aGUgaGVscCB0ZXh0LCBzaW5jZSBzdXBwb3J0IHdhcyByZW1vdmVkCmludGVudGlvbmFs
bHkgaW4gdGhlIDIwMjIgY2hhbmdlLgoKIHNjcmlwdHMvY2xhbmctdG9vbHMvZ2VuX2NvbXBpbGVf
Y29tbWFuZHMucHkgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVs
ZXRpb24oLSkKCmRpZmYgLS1naXQgYS9zY3JpcHRzL2NsYW5nLXRvb2xzL2dlbl9jb21waWxlX2Nv
bW1hbmRzLnB5IGIvc2NyaXB0cy9jbGFuZy10b29scy9nZW5fY29tcGlsZV9jb21tYW5kcy5weQpp
bmRleCA4ZDE0YjgxLi44NThhODU5IDEwMDY0NAotLS0gYS9zY3JpcHRzL2NsYW5nLXRvb2xzL2dl
bl9jb21waWxlX2NvbW1hbmRzLnB5CisrKyBiL3NjcmlwdHMvY2xhbmctdG9vbHMvZ2VuX2NvbXBp
bGVfY29tbWFuZHMucHkKQEAgLTU3LDcgKzU3LDcgQEAgZGVmIHBhcnNlX2FyZ3VtZW50cygpOgog
ICAgIHBhcnNlci5hZGRfYXJndW1lbnQoJy1hJywgJy0tYXInLCB0eXBlPXN0ciwgZGVmYXVsdD0n
bGx2bS1hcicsIGhlbHA9YXJfaGVscCkKIAogICAgIHBhdGhzX2hlbHAgPSAoJ2RpcmVjdG9yaWVz
IHRvIHNlYXJjaCBvciBmaWxlcyB0byBwYXJzZSAnCi0gICAgICAgICAgICAgICAgICAnKGZpbGVz
IHNob3VsZCBiZSAqLm8sICouYSwgb3IgbW9kdWxlcy5vcmRlcikuICcKKyAgICAgICAgICAgICAg
ICAgICcoZmlsZXMgc2hvdWxkIGJlICouYSBvciBtb2R1bGVzLm9yZGVyKS4gJwogICAgICAgICAg
ICAgICAgICAgJ0lmIG5vdGhpbmcgaXMgc3BlY2lmaWVkLCB0aGUgY3VycmVudCBkaXJlY3Rvcnkg
aXMgc2VhcmNoZWQnKQogICAgIHBhcnNlci5hZGRfYXJndW1lbnQoJ3BhdGhzJywgdHlwZT1zdHIs
IG5hcmdzPScqJywgaGVscD1wYXRoc19oZWxwKQogCg==
--0000000000003d3cec0664093e3c--
