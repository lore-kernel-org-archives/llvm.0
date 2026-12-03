Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796314615;
	b=LokcS3U/uoSJgTE8Z/SVuKgWlhJsf0WpCHSBt7LIxK6DULPYwVJhBdlIP4A1rx5oCgWQ
	 ZFpsdq7SHc7L5RDi4HTP6bD7NBG3uCvNb9Bq6kqyCXIPuct9yMc6Ar/WTYHXERwa382yV
	 OOCj6p7kDjc9CB0blOw30MBtKNedtXuiuUdwL8fnqlF6C9CoTg3bmO7NSRjAhcVfWE+bN
	 Illz/kmWBPSZsdNADZQl6XH1+zUwgWLgLIIxbW83HOsCOXYei89PocqHh8CpwtWd1FTrw
	 lKWZcoLKgT+P+0PSqLbSKeQtZWcgqTNQKpbf5N5ZhZrNO9Yzwm4AACV2P+7+8ABrPTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HSwAEfQbMMMSnvUzNSx2Hu+SvOQHEcchaYDmnM6yfjw=;
	b=0XRVOIw7fwQkjIwiVMtJh1vrOSKjEJz9pSjHO5gJCgByLb4/a/jXzI+pP9vLu2GHJnmT
	 i5YrU07zawFxOxDlXTh35AMaDCdIzphbts3xxUKjWScqCxk29wQ5KT8QYfEwm5tk7/e67
	 WoPvre3dt87ew+7lSil2EJYzMmdof85X+Z8vxQASUXh6E5LscYPO9rmJt+BJygeDdteVR
	 T39s6u3gJ9HKC3NY3unu+3aNEaGRGyAPt8/49wUn/5p0UFBVKydZzSBSQ9pL0TXlVVeyM
	 rARMylDTocVBaGf7R6BeimPhTGJesvqyeVHEldb6ys8QLJMHnut0pXy9RN4WHs4JnVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VghvOKq6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD4F606A32D
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 16:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FD4F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VghvOKq6
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-677d35fd1d2so15058543d50.1
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 08:16:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796314613; cv=none;
        d=google.com; s=arc-20260327;
        b=pMk93NvxAiD5JXBsVcUTCu7py9XZJAKU1Z7lnlUtg5SVnIDieocLUjzriQfBIYGMAb
         NDDGjDqMtYwDCw3dOTuxd/+F8/gbjyELCjy/LEqbo+mdM4uWzM39d2YFSwwUzDWfg+7d
         ByJiz3Jc2LVwuyXkEpVAMyqFSPtsqQmuEWNAdXlExmiaG0IknUhhOrMK421csElgjx/g
         rJrVSEyUd0JRLPHm4ZrvYAZ/EVw7fTsVzjda0QLL4zxPZoovnDXQ9O93oDZfonkjx8Uy
         JhNQPDRcef8P5w/0ZzebcgzSBgL9w/b7v1OLbt/u+6mAhON/rdum9eBX2ynj1MlMa4Vl
         yp+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HSwAEfQbMMMSnvUzNSx2Hu+SvOQHEcchaYDmnM6yfjw=;
        fh=3AN8EstUXYrhFysVgOdF+awSeAQ521oBLdurK1uNPrI=;
        b=ZADct/8hy7GQERaXqVJvJmBeKtNIBO0YmIydAoZOtxa3IZXoEPECTNRmHEksNl8M+x
         P8I132bit8s2co7cKYhdQ6rqZb8VHaujQ1/9r6HVbsDr8lWHhYzg/sv7ZzkpAxjz4CKT
         nwO43C2PA+u2GdnQp/A0MZIIFxL5ZlPRM5kdneRdn1aUxshmlwF9J9Xxs9OHzKcV2Mjw
         2ZPDb8jgUzH55blCBKYKaMNNbzr7Tsq5pxQI1OiXH9ELs48eweT11jhYU41SA52Kr6Wh
         aljFRqlE3xgokkiOllcdPXdr7e76TZUTO4Xho/d3Slq2JUFBKhGBgH5bluaRcRS5rGKf
         TkGQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796314613; x=1796919413; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HSwAEfQbMMMSnvUzNSx2Hu+SvOQHEcchaYDmnM6yfjw=;
        b=VghvOKq63SWNY7S4zOKBxgpQvRIZKWF/LcgY6ofNoL2CG9YB2hVmaPwPFZyJIdAp5O
         7tn22h6yY3iX/F77d9Cg0YSgcyetFAxEU6kVRrsCaLZRsv2o4RiHj2orRomuPk1kV6OI
         2K73lY+z9a2LrvM0qvSJ/Ru/2QZkDlNDqAjGVxL3X5MFDKGtttKSAE72ho7Gw2KWFUiq
         flEWcLYEYvPOyKpzQC7q3odG81U+8gXrt+r3FfOxzNT54MzXHZxxSLaoxNhosNSBCoiQ
         HCX0zGUaxUQneFHYjUnCu0P07x1onz2GSA2RlignW7/a0rdFkvJrzCzqcWLDY8A5OLTI
         DAlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314613; x=1796919413;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HSwAEfQbMMMSnvUzNSx2Hu+SvOQHEcchaYDmnM6yfjw=;
        b=pIU80DgJztWFLt5p6xH3FN86Hdr+79pZuwSTSHmL/nsmCU4Vm5fa1xs3OAlO5rP8bG
         pyn0VrZjFsmteOvYnoesilaATAoT6jW4uG+qFeJk2MimGrGaB5W81zkCAADtJTNdWqPv
         Kfv6Yn0idRrr0flfOYO3/IbomalXBz6JWAyrXxKUX2cqC7X9+jWr+7RN4kW57WNWlbec
         1cZ1jOS+Fi2fpxgAfdWzMOLDPIZHkVBn0r8SOT+iAqzjXZ7nIRQFDRCnsyfCAXr9eL9i
         wSpPEffErBZPmDJjodhDjNaYthA6cX0dulnPHNZ8j4j0eEcWn/sZ8JQ70qyDmkEGyeR5
         IaEg==
X-Forwarded-Encrypted: i=1; AL+hErF5L7qinj1InnSjPMNTCDlklj9mIQGlWk/3293mliaalBKIN4arebwRcrDF4OQX1XfF+dSN@lists.linux.dev
X-Gm-Message-State: APuU4Z8UAlO4ZHvOKHm0C7b3Kz/D2iMLSZvuaA3XZQRHWbm8ZEh6Ylsz
	We9IawPcLiwQdcbACm5m+hElDCS61QmN5EcpmuB3I1h38SLrJe/TV0VNJ45s6lRf5ZU9W70f+dA
	61YqoCj04+M1Z4AEKsPjx/aM9/CZXIzk=
X-Gm-Gg: AZFdTZc0cdwu+jiztpRvHlM1l3x+M/oOa0VAR6BAkSn8HhJLbmDXrCC/ps4YzHQDx32
	lvh6IgJak2qIa391skMsip0vxQ2Bynlzx2oTMIoeeYDR0ahY3w/7k7XEujN2sUOBoXRyitfNaWQ
	MBysFit2wrIRdVxilG61qB9RXcG9yZw7RGfMvtjL+6tCR7Hot7fRYNua6PF3fmrd6/4nNCUVNBG
	kaMnORfxFe7ka19LNkRkz038Att8EDJjaXuydPVgBaW4BrflMS3mp+RhR+GnrdMJq7GAe5a1zB7
	IiODC9eFN40z35DahEeoydZpH93vyB1W25MZQsyN/ROyKmJ6bGCbGN25+o66eAZHhKaHnu93V8m
	D5s2ktH22k2qbs5DsOn+AhYkpkfJkbddku9qb3eH9Oy5Nc28irtZeTkZoFOob/f57xvb1RQQaQ8
	aqWf9pGt+/5NCjfu70UAK1G5A/wlqASKPgh15oJuMHpo0AxOdEtQuGvenKMJQ=
X-Received: by 2002:a05:690c:c4e8:b0:8b4:ef8d:88a9 with SMTP id
 00721157ae682-8b52031b991mr177667297b3.12.1796314612969; Thu, 03 Dec 2026
 08:16:52 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203105952.3324247-1-sashal@kernel.org>
In-Reply-To: <20261203105952.3324247-1-sashal@kernel.org>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 3 Dec 2026 11:16:40 -0500
X-Gm-Features: Aa3M54op9jSIUTehDBT61s4BprHB6jYWZhWyLX99YSNtCn6P28VQx2hzfDnYQU8
Message-ID: <CABBYNZKQc-YzY+q+dhT4+PuN-bbFtCKObwnB=SHD0SD0dy3KhA@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btintel_pcie: Fix context analysis errors on req_lock
To: Sasha Levin <sashal@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>, Ajay KV <ajay.k.v@intel.com>, Kiran K <kiran.k@intel.com>, 
	Rosen Penev <rosenp@gmail.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-bluetooth@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sasha,

On Thu, Dec 3, 2026 at 5:59=E2=80=AFAM Sasha Levin <sashal@kernel.org> wrot=
e:
>
> With clang 23 and CONFIG_WARN_CONTEXT_ANALYSIS, which drivers/bluetooth
> is opted into, btintel_pcie_yoyo_send_hcmds() triggers two warnings, and
> with CONFIG_WERROR the build fails:
>
>   btintel_pcie.c:981:2: error: mutex 'data->hdev->req_lock' is not
>     held on every path through here [-Werror,-Wthread-safety-analysis]
>   btintel_pcie.c:1049:3: error: releasing mutex 'data->hdev->req_lock'
>     that was not held [-Werror,-Wthread-safety-analysis]

Can you give some more context so I can try enabling it in our CI to
avoid committing new code with this problem. (No need to respin just
want a lead to enable this sort of errors in our CI).

> The function takes hdev->req_lock only when its caller does not hold it,
> and releases it at the end under the same condition. The analysis cannot
> match a conditional lock with a later conditional unlock in the same
> function.
>
> Move the part that runs under req_lock into
> btintel_pcie_yoyo_send_hcmds_locked(). Callers that hold the lock go
> straight to it, and the path that takes the lock releases it
> unconditionally. No functional change.
>
> Fixes: 738af1958d2e ("Bluetooth: btintel_pcie: Dispatch yoyo triggers at =
timepoints")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
> Based on bluetooth-next (738af1958d2e).
>
> The two mac_access_lock errors of the same kind, in
> btintel_pcie_apply_yoyo_config_sets(), are still there after this
> patch. Rosen Penev's patch fixes those:
>
>   https://lore.kernel.org/all/20261126000439.318058-1-rosenp@gmail.com/
>
> It needs "git am -3" on today's bluetooth-next, and can go in before or
> after this one. With both applied drivers/bluetooth builds on x86_64
> allmodconfig with clang 23.1.6.
>
>  drivers/bluetooth/btintel_pcie.c | 111 +++++++++++++++++--------------
>  1 file changed, 60 insertions(+), 51 deletions(-)
>
> diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel=
_pcie.c
> index ab24c3c75f1b0..a5bef0b24773f 100644
> --- a/drivers/bluetooth/btintel_pcie.c
> +++ b/drivers/bluetooth/btintel_pcie.c
> @@ -923,65 +923,20 @@ static void btintel_pcie_release_mac_access(struct =
btintel_pcie_data *data)
>         }
>  }
>
> -/* btintel_pcie_yoyo_send_hcmds - Send all HCI commands configured for a=
 timepoint */
> -static void btintel_pcie_yoyo_send_hcmds(struct btintel_pcie_data *data,
> -                                        enum btintel_pcie_dbg_timepoint =
tp,
> -                                        bool req_locked)
> +/* Send the HCI commands configured for @tp. The caller holds hdev->req_=
lock. */
> +static void btintel_pcie_yoyo_send_hcmds_locked(struct btintel_pcie_data=
 *data,
> +                                               enum btintel_pcie_dbg_tim=
epoint tp)
>  {
>         struct btintel_pcie_yoyo_hcmd *hcmd;
> -       struct hci_dev *hdev;
>         struct sk_buff *skb;
>         u8 plen;
>         u16 opcode;
>
> -       if (!data)
> -               return;
> -
> -       hdev =3D data->hdev;
> -       if (!hdev)
> -               return;
> -
> -       /* __hci_cmd_sync() requires req_lock, taken before yoyo.lock to =
match
> -        * the order setup established. Suspend and resume do not hold it=
, so
> -        * take it only when the timepoint has commands to send.
> -        */
> -       if (!req_locked) {
> -               bool found =3D false;
> -
> -               mutex_lock(&data->yoyo.lock);
> -               if (data->yoyo.enabled) {
> -                       list_for_each_entry(hcmd, &data->yoyo.hcmd_list, =
list) {
> -                               if (hcmd->time_point =3D=3D tp) {
> -                                       found =3D true;
> -                                       break;
> -                               }
> -                       }
> -               }
> -               mutex_unlock(&data->yoyo.lock);
> -
> -               if (!found)
> -                       return;
> -
> -               hci_req_sync_lock(hdev);
> -
> -               /* A closed device rejects the commands and a user channe=
l
> -                * consumes their completion, so __hci_cmd_sync() would o=
nly
> -                * fail or time out into a controller reset.
> -                */
> -               if (!test_bit(HCI_UP, &hdev->flags) ||
> -                   hci_dev_test_flag(hdev, HCI_USER_CHANNEL)) {
> -                       bt_dev_dbg(hdev, "YoYo: hdev down or user channel=
, tp %u commands skipped",
> -                                  tp);
> -                       hci_req_sync_unlock(hdev);
> -                       return;
> -               }
> -       }
> -
>         /* Held across __hci_cmd_sync() so cleanup cannot free entries in=
 use */
>         mutex_lock(&data->yoyo.lock);
>         if (!data->yoyo.enabled) {
>                 mutex_unlock(&data->yoyo.lock);
> -               goto unlock;
> +               return;
>         }
>
>         list_for_each_entry(hcmd, &data->yoyo.hcmd_list, list) {
> @@ -1044,9 +999,63 @@ static void btintel_pcie_yoyo_send_hcmds(struct bti=
ntel_pcie_data *data,
>         }
>
>         mutex_unlock(&data->yoyo.lock);
> -unlock:
> -       if (!req_locked)
> +}
> +
> +/* btintel_pcie_yoyo_send_hcmds - Send all HCI commands configured for a=
 timepoint */
> +static void btintel_pcie_yoyo_send_hcmds(struct btintel_pcie_data *data,
> +                                        enum btintel_pcie_dbg_timepoint =
tp,
> +                                        bool req_locked)
> +{
> +       struct btintel_pcie_yoyo_hcmd *hcmd;
> +       struct hci_dev *hdev;
> +       bool found =3D false;
> +
> +       if (!data)
> +               return;
> +
> +       hdev =3D data->hdev;
> +       if (!hdev)
> +               return;
> +
> +       if (req_locked) {
> +               btintel_pcie_yoyo_send_hcmds_locked(data, tp);
> +               return;
> +       }
> +
> +       /* __hci_cmd_sync() requires req_lock, taken before yoyo.lock to =
match
> +        * the order setup established. Suspend and resume do not hold it=
, so
> +        * take it only when the timepoint has commands to send.
> +        */
> +       mutex_lock(&data->yoyo.lock);
> +       if (data->yoyo.enabled) {
> +               list_for_each_entry(hcmd, &data->yoyo.hcmd_list, list) {
> +                       if (hcmd->time_point =3D=3D tp) {
> +                               found =3D true;
> +                               break;
> +                       }
> +               }
> +       }
> +       mutex_unlock(&data->yoyo.lock);
> +
> +       if (!found)
> +               return;
> +
> +       hci_req_sync_lock(hdev);
> +
> +       /* A closed device rejects the commands and a user channel
> +        * consumes their completion, so __hci_cmd_sync() would only
> +        * fail or time out into a controller reset.
> +        */
> +       if (!test_bit(HCI_UP, &hdev->flags) ||
> +           hci_dev_test_flag(hdev, HCI_USER_CHANNEL)) {
> +               bt_dev_dbg(hdev, "YoYo: hdev down or user channel, tp %u =
commands skipped",
> +                          tp);
>                 hci_req_sync_unlock(hdev);
> +               return;
> +       }
> +
> +       btintel_pcie_yoyo_send_hcmds_locked(data, tp);
> +       hci_req_sync_unlock(hdev);
>  }
>
>  static void
>
> base-commit: 738af1958d2e7205008ca818352199ae8e454509
> --
> 2.53.0
>


--=20
Luiz Augusto von Dentz
