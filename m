Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091601;
	b=Xh4IHp3TrEw3SRrvgs1gvh5yY8fZ/1e7Bnj3vnWJE8SHiI9L9b2AkQVqxaAMeESMAEZL
	 9yY6YAYkJMJhp+gdTAgL4WG8Jg7KKK+Spw+1xHkS9v8xAPcp587v2NtRw+L22xqe25LIS
	 af7VB8PguzNeptTM9+rpGClz3s54dxuO6zg/YlYwy4w63wHt4IVRwrj3lXgDeBlZiGA2b
	 YbKb86RJTCj3RHLbJBDSa3MdwTCcEoAYetWi7zTPJBtCU+qyApNWmYQpZcSDR2iciRi3u
	 5ddihxZw18sDwjAkxE3Bv9VshFPqueBPi5EEROmJBbCDcjJRUrs4ExTtF4Q2u+57yvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uCIbQn1Ui5tEzDVi/eKNS+H7S9gJpjT5mq3nSZW3/V0=;
	b=3Gt+cQZr4sXHQoJ/zSl5e3sFcuRmrX3G3iy4K3OhAFRvCG2mtKQfu3NhpdwuHuBbnZx2
	 2rW6Py0j9tI4Y3O0idldjV+59DZvvIVMLFQrM1UBeJSqf1pCq6oNRJ4o+e6BCKGGcDhU5
	 mFqlEEDtI9nm6/WABl1b3ab5v7axlc9LABT8ZjepY+FTlrkmnlVDsKwTC+R203lQq+2bx
	 G74Xv7Au+Ebr4TMtEp/2+PdCAeqE7qk3T8WK/kfvum7xufghOIUW9Qp3S4+3vQzRd4OHk
	 OeUJdqRjlx6KiXsHtfF9eRZDcJI8IOejEXOhsY5oHnQA+iMWthpLK2EWLXEc3+5hRNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N0nxAUaI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VTTX94rm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E5F606A325
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 02:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E5F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N0nxAUaI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VTTX94rm
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10WiQZ3987064
	for <llvm@lists.linux.dev>; Tue, 1 Dec 2026 02:19:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uCIbQn1Ui5tEzDVi/eKNS+H7S9gJpjT5mq3nSZW3/V0=; b=N0nxAUaI/ggMQSkh
	2vZXEYfG1VJzvUaodsN/A7pfv7RTUb7zBW4JlB4LYltf7u3S80Qo1pYVZS4MrcCE
	iPqd4VLSH3QgnQL08YPMFHyeJmJC0xQMMgS3qcEUM3ggDUmjoQlUmKfCLnEzWNhA
	BStlbpk55iugDFbrZdu0dqZDZFwRntnDvkGHX+Rwl8ECbXnVY+0umG0/T5UfX1G1
	HtEYyg+HqV6l0GjnT6aI7wW1e52AsG35C2fM6jIRUxQ6H0RG+P4BURQTsa4pYYG2
	pJ1eP1C7ShOZNZhY0sZHA7BrYqMT3bsi8aZNWeiF1HOVSswBxfiRgz4wi5b3G53W
	/okoPg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgs791-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 02:19:58 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso11051541eec.0
        for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 18:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796091598; x=1796696398; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uCIbQn1Ui5tEzDVi/eKNS+H7S9gJpjT5mq3nSZW3/V0=;
        b=VTTX94rmOk4XqVuYTOkLGYsk67w3SOMkAkX7fDsEsqR50FTGlLohRDYqDIpzQeQWOi
         ziWL5+YCH0EyKCiZc/PqgtKoJqpuNPSnYIH5XoAPR6EPWEBWKahJjJg09XJps3/+EK1a
         bVY73mO9vkN8eJQyjAijLot/6sNYc7J94gPZMG6JTOlhvTwIhJJBnEeoNzBy2Vw9NGy3
         udSrQbPQZwa7Pidcf1TOWIYL6NBXRr478csMuwR3WLoI8BtFn1K1nyBsmPg/75Gcqvt2
         qqB4WHqgKREQVM4oPL5B3ln3A9OK/UaZGcYovPMKx0imf09wIdCVKkINcMNvlVL7RqO6
         sYBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091598; x=1796696398;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uCIbQn1Ui5tEzDVi/eKNS+H7S9gJpjT5mq3nSZW3/V0=;
        b=bCfzRzsRhzMvwnOdjtpXGGZcaKGiH/bwDfW5djtWrHc+kaIGmTlfH5mjd0kFqgq80e
         58Wui4HJ5kOI7aY0cg7Q6WQtuPDQSIYqLI3yF5gQGWZFLrCU9MWPIT3yzPXDAvS86Oit
         NZN6CVCjZ1gWIbO0Ky01PLWgCHFgsEjGOShGK7VwdTWiL808zjU0zzSvmyxu2B+ip0+M
         VZLekjX8ZNK6SxoTiEeoQc9PR4Rf2+xsQUNbx7Sz8hkWkKzgQFOQDmUl8Ody1zvLzDFM
         sSiAXwqjPe8GwpWJpKqBHFVBy8tz+2plzw1srq3mMEqHoR+utiWqKPqqkhrhBIQcmxe+
         4ZJQ==
X-Forwarded-Encrypted: i=1; AL+hErFy6l5G53dLmOWB9/IfyyJPhf2sK4dkgBxJNzjYHoly/kNOc9cNJM9iJ6/EyaLec4A343gX@lists.linux.dev
X-Gm-Message-State: APuU4Z+bzrgTqyBXgw0g2EpzOBwK4dCPI2S8FhDZulf6sEF7Ibe7u5nQ
	QjkjYZ4eV82vy1J3Cr397dQv2uVthQlxaL7x4pHm40HIzK2Nzm4kJxJmruwwzLI96rEsnvccFHD
	FMIXs5kEsllru/Pfn7bWrq2VpJbmkbi/+HNFLaBxGifh1GqnV4RiaG6sT
X-Gm-Gg: AZFdTZfrXp14W5hR1tQD0YKfJOLTYYKxMGyr6SpuV3XXkZt2q7+kdzILQYuilSOVa30
	15KXt3W0ADqnYsRPBXFvrVYcXHT4+gpOYzCfaZKHKg0mW8oI8fF7s2s4cPQOBJAdYLBeetahTEY
	B+fivH6kuhJghiZmjpLfUGqKvq+cGatsAZLSXZNG02n1srvanJyr7Klho6CB9BpDLINtBwST4jE
	lLnFgGN3Af2PKkb4zOHr5XYPS21Jy7IXr+kmCYSWNR49BESayDUaRBo0CPhYROddUQ1h29XVtfC
	AcTq/l0aL27DJauX+PeTyhPzSh0/lWpORTOWqO4YRKOM3dukdDxb/k/0rAV7docAH5iLF52hKTQ
	CfngJwBDaCQEg7MPQJSt+wc2WOC7diKmMUwUQVxQvwV+Lf31ep9vn3W9GhnUK9LQ9zqlA5iwA1F
	Y+AmTMRLmiYbMWauoKwPUzxNE=
X-Received: by 2002:a05:693c:88cd:20b0:386:a16d:1bce with SMTP id 5a478bee46e88-386a16d1cb0mr27608755eec.36.1796091597962;
        Mon, 30 Nov 2026 18:19:57 -0800 (PST)
X-Received: by 2002:a05:693c:88cd:20b0:386:a16d:1bce with SMTP id 5a478bee46e88-386a16d1cb0mr27608730eec.36.1796091597422;
        Mon, 30 Nov 2026 18:19:57 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm70938532eec.9.2026.11.30.18.19.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:19:57 -0800 (PST)
Message-ID: <79129bf6-5103-4a68-8b41-aa447a55b4f2@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 19:19:56 -0700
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
Subject: Re: [PATCH] bus: mhi: host: Fix uninitialized status handling on
 BHI/BHIe read errors
To: Ian Rogers <irogers@google.com>, Manivannan Sadhasivam <mani@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
        Elkin Cruz <elkin@google.com>
References: <20261119170424.1512172-1-irogers@google.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261119170424.1512172-1-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX2SP81yQWIJNz
 Z9wdbcNfftUqI1zz8LIG0mc9GXY0jTmMkAHLMw0Z+ZW26iW7y7cxb68UmzDM8GSf2lxjRlIvGiq
 9ZjtBmzTL0ghOfoHohezYJAY+l0kXoh8velU6h5/4tx0VIMqQXT8RRM3fNcYd2zmzb9hZ0oHbT2
 yG0E7iMDJEXjL9YGUeL2oeyCu3Pfk8WZZXY/UD+FvKbGe1DaDeoGJ0xyNuuxnw0DpkxZP/gNMl5
 S1auzOgiRCROar0nQ1N8pqo5owQjPHLWbzQuZKo90NiMFybN3Pxb2BWOTE3Q3m3aJJrGdABFo4L
 sBWFfkg5nAZ2XOccu9EL2LSwKhVfwRhUzbRaTGPGa0Y3Or9jx+4tEeP/3BRQPSgkEvFi3agk3ID
 s1CXCb0EgAo/RNYM5yWAqSwyg4eiHboKwnBLJIPAnr0P3Fs/B9LLHPRRjMY7bDHFPByTgkkNuck
 qxk1J7v8rJ5V+8PBr+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfXxo2Yv1eIhsCP
 b5q/pFctbddOyidQwLiez1hZR6Q75ZxrdMPtmARkHSF2nfKmILxzTnjuHK+xZ0sOsWY3koFApp3
 RKB7xXEiINundPHtmbKOkBIq6DxasUU=
X-Proofpoint-GUID: WsCto5Th3bg4_0kMQ9sy_K7EyVruXLV-
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e2ecf cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=vlpPlc9-J1Djpf4wdyoA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: WsCto5Th3bg4_0kMQ9sy_K7EyVruXLV-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1011 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010008

On 11/19/2026 10:04 AM, Ian Rogers wrote:
> mhi_download_rddm_image(), mhi_fw_load_bhie(), and mhi_fw_load_bhi()
> poll BHI/BHIe status registers inside wait_event_timeout() using:
> 
>    mhi_read_reg_field(..., &status) || status
> 
> When mhi_read_reg_field() returns a non-zero error code before ever
> writing *out, the short-circuit OR wakes wait_event_timeout() with a
> positive return value while leaving status uninitialized on the stack:
> 
> - In mhi_fw_load_bhi(), only tx_status == BHI_STATUS_ERROR (0x3) is
>    treated as an error after wait_event_timeout(), so any register read
>    error where stack garbage is not 0x3 causes mhi_fw_load_bhi() to
>    return 0 (success) despite failing to read BHI_STATUS.
> - In mhi_download_rddm_image() and mhi_fw_load_bhie(), status is
>    compared against BHIE_*_STATUS_XFER_COMPL (0x2), reading uninitialized
>    stack memory if the first register read fails.
> 
> Initialize rx_status and tx_status to their *_RESET (0) constants and
> require tx_status == BHI_STATUS_SUCCESS after a non-timeout wakeup in
> mhi_fw_load_bhi() so register read failures reliably return -EIO while
> genuine timeouts still return -ETIMEDOUT.
> 
> Found by enabling Clang's -Wconditional-uninitialized on an x86_64
> allyesconfig build, with AI coding assistant help to audit the warning
> and prepare the fix. Build-tested with Clang; not runtime-tested on MHI
> hardware.
> 
> Fixes: cd457afb1667 ("bus: mhi: core: Add support for downloading firmware over BHIe")
> Fixes: 6fdfdd27328c ("bus: mhi: core: Add support for downloading RDDM image during panic")
> Signed-off-by: Ian Rogers <irogers@google.com>
Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
