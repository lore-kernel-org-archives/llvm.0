Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287352;
	b=UgNcGOfiM5MzbX1E4yH3piyECXwePbuTL8RiimyeW4zjDmJcNwf1sDseikmGNUQ/uZie
	 iLUTtE+xG86G24zyZyv4oKWrTYYcckMbAfio5XbNifBblWrTu5Q+FQDVIy/1K0YDdniKU
	 l8/tcWMEX6XoC1vvdadF7uQUiT+I23CTCFF0SF7OxqhaY9gHwMe/QY0VJl2s8nU00dUtU
	 qeWTQ3aeUQpw2eoMs/iH2VMjLEfz6arPqOtJnovKNZMaU14lf+bXzb78YZ4rhGVTFGN/5
	 ykrYVlTr1eFLn2L5sBI9jYd3fYH5CDZznaA3gw6FHPa9GlC+A+rb+4dccTuJx3l1QLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KKQFOaCZ2I7o5wQ/IcWASBIlg5Bc1cNjYY9zJmTAJ2M=;
	b=VAvn0IEFA00k0SXjeGH/V9/kmWitRF5hCLLfj4bditqGe/DOkRR9WBzpMHCRs1UIYx/I
	 mL86DifST+kThUXBLGi0RbnJXyeDYnqvRXCjGqy3huJ+ge1kLmA88s+t6ScylBc6Vo1ME
	 R+i0OmAK0Lmed1EcGDn0F+jNCGpu2Z0cJNuFh0iWpbUCfqAHuEVJ0Pl2On0Nm4T//Hey8
	 QwsF/NLLwYrmt2puLhdI559wIzlnN422w+1K4vVubDEnBm2L6ZvJ33jjHrfsR88s4JSj5
	 fXaMWmXmRNEqy6GTpHZ73d5uxhXnIsdrZa5YkBaGfMF4mKpLdWOYhqbamAbSZThJAvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kYxWDNVC;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5238D606A326
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 22:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5238D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kYxWDNVC
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8644ca62919so19144a34.1
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 14:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287351; x=1797892151; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KKQFOaCZ2I7o5wQ/IcWASBIlg5Bc1cNjYY9zJmTAJ2M=;
        b=kYxWDNVCNsiYrT1GiAoNF46/9Ks5+6H3PpB/TFCvnCvrzA8Vn9OyP0Ecqyyyr/eiMK
         l5HZzsc3s+2tLn7Jr0OzKqC1jKjIb7S/+QzGIy4opM2BYLkM1bhcugmgNgx8xzlezPqd
         RwQAHnF8627LKLlwaCSVpsAVkLOb7vCKRiPswkUw/z0F+8cwyGp/vuGmPyARd0FGTC5A
         AbMs5UA0n9XQofrGaRsovhbhjZs6gOB6hcBca7CuU/ZQyVwMRArGSkjvwSiMJSEdp0Or
         elq/Y7fOZTLNS05vRprpuF8Zt65ZBRcJSwtJRGUrDVZTnm8LOwpzJ0ObRIPAutcWZWeN
         XQoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287351; x=1797892151;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKQFOaCZ2I7o5wQ/IcWASBIlg5Bc1cNjYY9zJmTAJ2M=;
        b=VWB+UgHxH5ny4JnCc8gf32U+RGyefsOXd7rFAS86YuY2H5ApE02VLz6eAxPWLOH8ef
         JwZ7O3O4E1iZd/P0BMkfWPevjG3TzSv45FbvLpMcXPXPj1q5MJpCP6IhEYgu8ItfHepf
         ygP+BcZv/K89yToC3UBe7sIQmnaI8AI6ghCLsGqpd+WcJxrzoRq6JAm5WGkKgTPeJvXZ
         5x469iU1uSW1gj83rkwAuv7sX4z3LaD5DC0E7DNHB1/AzAbLY2L4C3CLqRxnHraqbdyF
         bkucnDeBUdrvTONuA76pG4Ny73hvTDZs1rYuGQ046DAP5j0LhlIVTTRcqmSsxgAZh3XX
         AIQA==
X-Forwarded-Encrypted: i=1; AL+hErFNtsr/w/CL6GoUvZfE5CgLxUARc6P2cEvQ7r9tTKCGxYzBMxuIkMEyv4c5tbZjh1BFbdQF@lists.linux.dev
X-Gm-Message-State: APuU4Z/Itk97P5nFJJa/UFxOylmq55V27vZ03AJPt/0dr1PxZcB/V7rm
	0tONyfVryWsQarbJ4qdd/CzperRaNTMBZ2sydQSNnbvAeHTDqX3o55vGb3u8S0NygkLnAOtYbJ7
	QTQ==
X-Received: from otuj12.prod.google.com ([2002:a05:6830:270c:b0:83f:bbc2:b7fa])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:6411:b0:81c:37e2:2012
 with SMTP id 46e09a7af769-86474f935cbmr8276696a34.15.1797287351190; Mon, 14
 Dec 2026 14:29:11 -0800 (PST)
Date: Mon, 14 Dec 2026 22:29:09 +0000
In-Reply-To: <20261125221536.1417085-1-elkin@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261125221536.1417085-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222909.2478813-1-elkin@google.com>
Subject: Re: [PATCH wireless] wifi: mac80211: fix use-after-free in ieee80211_rx_h_data()
From: Elkin Cruz <elkin@google.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Johannes,

Friendly ping on this patch from two weeks ago in case it slipped off
the radar. Please let me know if any changes or a rebase are needed.

Thanks,
Elkin
