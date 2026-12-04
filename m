Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419122;
	b=dppHQcehmxOvzaKk5b3TZBQIFTn8ipNyJuJy3IbD+Z4Bl+ClioMP0YoKuXewqq8dbXXI
	 QNZl1/xHcatsIph/8l7klXwFU5DXBwK0fH+91OxWBhhQKDTy/NAGYRjMeoqzScUzAQGDG
	 TyFvYLU6xrxl0r2qhFHdS8kTMd5ZJcrpZf6T9mtHW0WO7yBfqy2jqaQrO/8bSYst1JbsM
	 btr5eNrSD7K2aWGy7MH508uL4NQpaxrMqQhdgVVY5HVLAql85EcZnE0eHv0oNH8zU4a6W
	 iwCl5T5n+3jG9G4feMcDIOX3FngpnH8Uyp+ul1gHdrdOWpFTwjfCFIYxd9RhkbKIMlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Wh//Vls+IN6W8jpN/kkKt9F3h8PBG+VdjnVePEgYn4M=;
	b=feCiLVZOuOrWugNEQD44a233B9YTRkOUlbXNYyBARGYWK9UF6HhvmO4jKVraVdRpjmyZ
	 Xj9X5h5V8ZC3ufh99POLUTSUzKO5enLhE+REh+BRO+kyUMdLR5htn3zbnEzTx9lmFGDjD
	 PNutlGglDLgLcgUxDqvCvTkoZm80V6K5NTWl63XIgeOzJuvekA/BJRieVgItSKlwHExul
	 l/fXdm67mUDo57VpiGt4mJO47Q7SiPXcFuOdeOUZag+SZHriDdzopCpibbenZenERnV0O
	 BZDJ1A5qGIvm8g0FU4Wbybv0jcs5t2CJkGc4b+qpMZCMnZ7bR76p3ho3UN+WADmURKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BY+R3b3x;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E72606A32F
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 21:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84E72606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BY+R3b3x
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso2085229eec.1
        for <llvm@lists.linux.dev>; Fri, 04 Dec 2026 13:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796419122; x=1797023922; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wh//Vls+IN6W8jpN/kkKt9F3h8PBG+VdjnVePEgYn4M=;
        b=BY+R3b3xi8tciqr3WcYMJFS8mvRyK7mJC/D+ab4St6YFzRn44aJvp4407Pcik0lt1h
         VLzu+1/SWkjgGg+p+6DgCM0as3twXJCtfu2uGLqPsrGoyRbe99ktgwCBYNPdOlMtG1pk
         W8uFns5VndVXVQfx6kUhZr6ioRaQDbdKOp8WgDXVIVocsNohxOx2lPOH7NHJ9gUQTy8i
         oV37g35JmNba+qIdETxyvE2muUoVah9NnBd4do1AGv2JcnMkgh1olvGU/mec6Q7MANix
         vWwhLxSfBz2vw7HGDVMKsfefEPKED6/sCALS1/Z9dtg4ha0gRGLlvgYi9YebpV6s2qaV
         mzPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419122; x=1797023922;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wh//Vls+IN6W8jpN/kkKt9F3h8PBG+VdjnVePEgYn4M=;
        b=T7h17C5UJ3EHyFWekyZql/N2eIIe1nlWrXZEExx97UyNV5VCJAed4/RcBUHvZmvJbW
         C1yJqRJxHELMFk+06qp7aKj5v7jg1CCZJ0FtfQp+hVLxla0k4zop0YsLcEhrlsa5TyfO
         vsqmkWLJr7/wOYiyRSzs3+hqdw1NG+3ju8lswhDiVrZHSFZYon/XJoUWuSalC6CWGLVh
         CvwRJs1wqg88YN6AP52deW8CB9fLbJzqsHhRHsAlz9qDBQ1BRzo69M6+NZCrp1f083D7
         uhPRV+RLSyuPMoK0pYgnJ55tthvw8L2tM+aZx7C4m1ugzosYbiuR/Hd7PJSsVt09P7Ek
         gSyQ==
X-Forwarded-Encrypted: i=1; AL+hErGnw/7ZOqp/45I6LV5YRI/kj9iD8jfUqdJQrcut+PPeS6VNQpkt/8ANJ3rXToOpR5NL8KXO@lists.linux.dev
X-Gm-Message-State: AB4q+uEoFeUh8T4eX5u9hxIsTl8jIhbX7y+YuHMhhYsqVvTepwyFSMe7
	IW4FgAibR2Z/Diq2v6MSeibJXpyjYJF0LK+oL2JCDgsAcmuK/IF1fPb0yrDnzJHstVgr31eqgFu
	lXhd6SoOvXg==
X-Received: from dybgo28.prod.google.com ([2002:a05:7301:259c:b0:386:d2ec:161a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:42cd:b0:369:fa21:ba0b
 with SMTP id 5a478bee46e88-387521f20e1mr2841407eec.33.1796419121172; Fri, 04
 Dec 2026 13:18:41 -0800 (PST)
Date: Fri,  4 Dec 2026 13:18:37 -0800
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204211837.4039719-1-irogers@google.com>
Subject: [PATCH net-next v2] net: pse-pd: pd692x0: Return FW_UPLOAD_ERR_RW_ERROR
 on I2C send failure
From: Ian Rogers <irogers@google.com>
To: Oleksij Rempel <o.rempel@pengutronix.de>, Kory Maincent <kory.maincent@bootlin.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

pd692x0_fw_reset() and pd692x0_fw_write() both return enum fw_upload_err,
but return the raw negative errno from i2c_master_send() on two error
paths (sending "RST" and sending 'P'), unlike the other I2C error paths
in the same functions which return FW_UPLOAD_ERR_RW_ERROR.

Return FW_UPLOAD_ERR_RW_ERROR on both paths so the firmware upload core
receives a valid enum fw_upload_err and reports "read-write-error"
instead of logging an invalid error code and reporting "unknown-error".

Found with Clang's -Wimplicit-int-enum-cast on an x86_64 allyesconfig
build and confirmed by reading both functions; Gemini helped audit the
warning and draft the patch. The issue was not triggered at runtime and
the patch is compile-tested only (LLVM=1 W=1 -Werror) because PD692x0
hardware is not available.

Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Target net-next and drop the Fixes tag (Kory Maincent).
      - Restrict the patch to the two return statements in pd692x0_fw_reset()
        and pd692x0_fw_write(), dropping the unrelated enum conversions and
        pd692x0_fw_recv_resp() change (Kory Maincent).
      - Simplify the commit message.
    
    v1: https://lore.kernel.org/r/20261119171014.1534691-1-irogers@google.com

 drivers/net/pse-pd/pd692x0.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/pse-pd/pd692x0.c b/drivers/net/pse-pd/pd692x0.c
index 667e0b818811..665c1aaea981 100644
--- a/drivers/net/pse-pd/pd692x0.c
+++ b/drivers/net/pse-pd/pd692x0.c
@@ -1524,7 +1524,7 @@ static enum fw_upload_err pd692x0_fw_reset(const struct i2c_client *client)
 		dev_err(&client->dev,
 			"Failed to reset the controller (%pe)\n",
 			ERR_PTR(ret));
-		return ret;
+		return FW_UPLOAD_ERR_RW_ERROR;
 	}
 
 	timeout = msecs_to_jiffies(10000) + jiffies;
@@ -1660,7 +1660,7 @@ static enum fw_upload_err pd692x0_fw_write(struct fw_upload *fwl,
 		dev_err(&client->dev,
 			"Failed to boot programming mode (%pe)\n",
 			ERR_PTR(ret));
-		return ret;
+		return FW_UPLOAD_ERR_RW_ERROR;
 	}
 
 	ret = pd692x0_fw_recv_resp(client, 100, "TOP\r\n", sizeof("TOP\r\n") - 1);
-- 
2.56.1.915.g69d5ec7298-goog

