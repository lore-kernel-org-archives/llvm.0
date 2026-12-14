Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212273;
	b=jXeRTf6AH6iJRSxlTSPChntruMBtXk0z7KmGCpB/hyWZCJAIVt7hJ2zuJFTvQ3doJjwh
	 sxgEyNZAzmyHzfu688DpuoEzZh94gYWwfQ5kJBpvdGa8nAYACs6mZ2ZR+7xhZJ/PMS1Om
	 RCNw/lap/28uXaM28T8CLPcpOHhassKp8IGhgetQidTR+cs+LQd1BovzjOWe5Kfe0HWqJ
	 JL1xLEHsl0yuckqz/ze9sshfRb9o24wChUO8g+a+vjnS3IiIu0FsZUcvZZhWFrpf5fod9
	 dg57V+PCd4+U2pSNymGG0RWtXJcKIbHKkiWYFCxH+BrYYO/DGLaj23qinqEOzGR3IHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Xo+LiqqxB23tFvOt8Y1ruCND5AW+Rr2fVlsQNO2YNYk=;
	b=l+tqQY8AS5Zum920iOxwhbzY2QijIYt7gf5JqNKnijKDhukj13VZOy3sMWmrREV5D1gD
	 2LWYqJ6GXndkt7fZD7KYLnVFDOFjA1AowMeXFx74bEsfIgClictm6+WaPoZ1uYbmkjhF8
	 fklIm5+7LZMBZUP1hSm+Ew+mXpi19KV4HVn6RwDBalLjkH9vulk1v33honCfiEIofFZ0W
	 ZMGj2L+0L2T2+xF82Oi0IJUFGORPn1KxMFi8XlIG+1pwUrkIE6l+hkls+s5ia2SAMR/MS
	 UVidixpI1bd05dYlctJYbKyz09IPY4eyUm4iHFDiSCg+0ZOU7cYop5BrLSmeY4SiOQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgmGRoF7;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16298606A329
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 01:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16298606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgmGRoF7
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b6202bd026so278510c88.0
        for <llvm@lists.linux.dev>; Sun, 13 Dec 2026 17:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797212272; x=1797817072; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xo+LiqqxB23tFvOt8Y1ruCND5AW+Rr2fVlsQNO2YNYk=;
        b=fgmGRoF7H45bXABBTJ+AZzkN2+JHk5eD4dRfrjZvh2vwecnqF8/2mQGHnmXv+Kq9Yz
         BlWqpI5GrTnqgHnv77t+I9Oc+8V87Imdyp5GF31J9SISk2ypealLHRhfiKl330N1S/56
         uvFpbRKWGSaNbhy4UnT1+ULLvK+6444tIT9zsLQd/0t8Gr2dcnubgkIPlR+epW42+rRT
         dvQShSvmgbHJ3zB9uB03imp1RGwFyQu04ekXppGgTErpMCsEwlkmBcyDPmw9VnzC9Tvf
         Pfql/DjiiLjvlnFRZd65HMXhF1KiyhhnKvRbwyI+DDKFtCNfffa76GXFdKxwCCVQJaX3
         4E3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797212272; x=1797817072;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xo+LiqqxB23tFvOt8Y1ruCND5AW+Rr2fVlsQNO2YNYk=;
        b=Ub/lyXzIx/LaBfansxk4d8yAOvi1WAhCd4CWyx5/IYAmwPZ5aW/eSjzO8OXFP9B31v
         7PJCHh0Ths3e0nXJP7USglnsDg+mqAm+WUPSl4WPhXd5LMVmkvGkyLw+edi85B7Yvt/A
         rXX4x7nRPo4mZQXB0EIyHhVhXKYnQWTxkY9PAKX5wHd3xVw+RR2lpboIOniTYRw3DCof
         v0baELRFAdXQM8ETws0liKVn4lj7MpnUMaY87BTz68l8YSB/ap9Vxk7Poa9iReffrl+A
         QdchpRbFJkfSzdG/VH7iKMknWC4fsZPyDIRSpsR7N8OdOjLsKVHS6YBZlj99Nzu2swRa
         LIPA==
X-Forwarded-Encrypted: i=1; AL+hErEf3zBU7vWgZCgUd/AAEa+4SJ2rhlyzJ1RPa6ham6lQsMVNiaKjg44Hi5uZHNn/6KZsyEcq@lists.linux.dev
X-Gm-Message-State: APuU4Z8G9nrGrpdMi5Fv1Y+VFaHoQ+0Q/PTHuQR2oYGTmDRHD1YHTfTO
	8kcoFzFG2b81KDefNU0pIumUdHyec3IFRnoCjtWEW1Cg1FJvV01ifuhi
X-Gm-Gg: AZFdTZdzvNh60+agf8nYtj4B85doFADdX2XnPuBkeTeCbQ4GKdhf1ZvQZqxGjtQmOnk
	eCGMGGKeGEQW3ME9O1H9FPzo56m1JQGjEExs7zXHiPl4IDcfT4PIb1+TOnPwHYdPo1+lu3B0zGW
	fF81bDPlgPbS5OhoFVJ6iBBN1jVd8B1LC04RG7c9hlmmo4OK39USxRheYCAAmFmPNahbb0jIeB+
	I/tDK/1VMBP/028l7+tFX4ezDxwaV7Lx2bDqrEDeeJt4iWUOyAMhE80/PZRekayC+FYaaBqSinI
	enMFbKF9wv3YOLBqlxQZuoCfQj8Dl1KneblFCv2mezddD4/6ysmJmdQMdAPWdtnud+TehQB4vaC
	47/WCMvxvp/9wz1DgnS7ekImz3o0z+p3TG6M9Ey9rAcqTgpiE8LjhAXfP90ipquq4oR3Anrontf
	SC3pgFi9GP2TENz8LI9vO3uNwq+EtAbrC61F2JTzwDChqFZi21eGPYB2/VN3FDhb2R/U7CfrgyZ
	dTsWJFFmZFbId7L+yGDKj1yph2l/F35RA8MAVkBkHqSC9Oo5MbHZjdYgr7uTeFMMWv5pvqem1dq
	cfe2gEhHbjLNQ/f3MejtWhBFfJ6/+rg4Eqn94XpMdKjsnNPHoM9W15hbbGszM789yzPjiPU3QDT
	RnXrWcRTzZxXCe3c=
X-Received: by 2002:a05:701a:cc41:10b0:13c:f65c:d5b5 with SMTP id a92af1059eb24-1b6210e8464mr4465045c88.3.1797212271998;
        Sun, 13 Dec 2026 17:37:51 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:e33:288b:2849:11bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7755ce247sm1877229c88.12.2026.12.13.17.37.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:37:50 -0800 (PST)
Date: Sun, 13 Dec 2026 17:37:48 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Ian Rogers <irogers@google.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>
Subject: Re: [PATCH] Input: ff-memless - fix 180-degree force inversion from
 s16 negation overflow
Message-ID: <ax9ISnDluovJ_0Vv@google.com>
References: <20261119170443.1513294-1-irogers@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119170443.1513294-1-irogers@google.com>

On Thu, Nov 19, 2026 at 09:04:43AM -0800, Ian Rogers wrote:
> In ml_combine_effects(), constant-force Y component calculation negates
> fixp_cos16(i) and passes it to fixp_mult(s16 a, s16 b):
> 
>   y = fixp_mult(-fixp_cos16(i), level) * gain / 0xffff;
> 
> At i = 180 degrees (direction ~ 0x8000), fixp_cos32(180) is -0x7fffffff,
> and arithmetic right shift by 16 in fixp_cos16(180) produces -0x8000
> (-32768). Negating -32768 in 32-bit int yields +32768, which overflows
> fixp_mult()'s s16 parameter a back to -32768, inverting the Y force from
> full positive (+127) to full negative (-127) right at 180 degrees.
> 
> Widen fixp_mult()'s parameters and return type from s16 to int so
> +32768 scales cleanly to +0x100 without truncation overflow.
> 
> Found by enabling Clang's -Wimplicit-int-conversion-on-negation on an
> x86_64 allyesconfig build, with AI coding assistant help to audit the
> warning and prepare the fix. Verified with a standalone C test sweeping
> 0..360 degrees and Clang build; not runtime-tested on force-feedback
> hardware.
> 
> Fixes: 559addc25b00 ("[media] fixp-arith: replace sin/cos table by a better precision one")
> Signed-off-by: Ian Rogers <irogers@google.com>

Applied, thank you.

-- 
Dmitry
