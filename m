Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142495;
	b=vkUL7ZtyyOz0xjaTf4ppUVgJI9hewWIG7ws0zOb7fWvI3pTI9jcaVbziHQLFAFoSe9zf
	 TKyzpdvJDavAXod26WeEovV5aNSEUgqmMa1AusBB+bIEjPqIaF5Uuzm5AdLGyMBxntBMw
	 EG5kyMXSctJU/yL4guxXkG/yuEigupEeiNkLGEpYKlVv+mEwGDZubuS94ewi+OPcwVH1T
	 4k1V7zVGDVtV1DBu3RuSKWmLj/6LvV+LtoCoyug25ZXph/2+xwWtFkndtv1SL8DgkPUiJ
	 bYiGzybzX0nEQIMEmAHvnDRDctmXhAJnWapzJZphbIortLPelnr0x1xV7amQlTQU2eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142495;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=lUmHqykV2j/gKIpqzJgLrwgOwMpsi5cEF8oWXfrXrG4=;
	b=TKb7jbarVXORJh2pkTeCO3WCNOr+cpWvZuvwH3jFm+xwEnWOqCuqtyQeFjGWw+/cNcJi
	 +/MTiwOEW2ZMxbvNz55gf7jif9WTWPjRCMPWVc5YUlilxfWMsQAz6n+hINUE0STqM0Mg/
	 7uR897q30yt01S7P7mRwucHQeY4a++FbVU1/20Tm+UDYS/APlQv57r64YCctBQh8lsSQL
	 uuaYLjruA2QoldyCbCDaYyBqcOU1aJj4nrMdod0PWtBKOd/WCCrC2A24/HTBecOBpucIJ
	 1xVsyS2Y6TyQUg4sGK2Zszjkco1mnIMSv2PzlSbdcWiEHQUtNhxLrsekMR7+3Dag4Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="F/fe8y2Q";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10660606A686
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 16:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10660606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F/fe8y2Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796142489;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lUmHqykV2j/gKIpqzJgLrwgOwMpsi5cEF8oWXfrXrG4=;
	b=F/fe8y2Q2YYFvLbsuDfzJmem9fTTDuP8y08r5z7fhGGvo7l0NzloKr8z8W6xE89As13M6x
	e8zwqcnNNd5AUqRYvZmsWQIB2j22KwAsbATxQ3TUzANTnbvOxtCF2KQvOvZoG8KtqyUcg7
	SQ1YLsl783feubWWWD/b6Kv7TWFItp4=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-433-nkgLwPkxOyGjQHeNymumjg-1; Tue,
 1 Dec 2026 16:28:04 +0000
X-MC-Unique: nkgLwPkxOyGjQHeNymumjg-1
X-Mimecast-MFC-AGG-ID: nkgLwPkxOyGjQHeNymumjg_1796142482
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4E791196DFD8;
	Tue,  1 Dec 2026 16:28:02 +0000 (UTC)
Received: from [100.91.18.181] (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 45B0030002F8;
	Tue,  1 Dec 2026 16:28:00 +0000 (UTC)
Message-ID: <bfc87291-52d0-47ae-8cf8-9a28b636a2ad@redhat.com>
Date: Tue, 1 Dec 2026 11:27:59 -0500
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
Subject: Re: [PATCH v2] locking/rwsem: don't let readers retain the lock past
 a queued writer
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: linux-kernel@vger.kernel.org, "David Hildenbrand (Arm)"
 <david@kernel.org>, llvm@lists.linux.dev
References: <20261126-rwsem-dont-steal-from-queued-writer-v2-1-9772914de49e@kernel.org>
From: Waiman Long <longman@redhat.com>
In-Reply-To: <20261126-rwsem-dont-steal-from-queued-writer-v2-1-9772914de49e@kernel.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: sDEhyuvIA1xGGZ7mho7d7C-QSkqGXNnrmN2NvhYzYwc_1796142482
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 5:14 PM, Lorenzo Stoakes (ARM) wrote:
> Since commit 1a728dff855a ("locking/rwsem: Enable reader optimistic lock
> stealing"), a racing read lock can steal an rwsem from under a queued
> writer whose handoff timeout hasn't expired yet.
>
> This is most problematic when an rwsem read lock is released then
> reacquired in order to relieve lock contention, as instead it will simply
> have the lock handed right back to it ahead of the intended beneficiary.
>
> Naturally, this behaviour rather defeats the object of doing this kind of
> thing, so this is less than ideal.
>
> Fix this by updating the optimistic read lock stealing code in
> rwsem_down_read_slowpath() to explicitly check whether the first queued
> lock is a waiting writer and the rwsem was last held by a reader, and to
> not allow the theft if so.
>
> This still permits reader stealing if a writer last held the lock, as
> failing to do so can starve readers in favour of writers. This maintains
> fairness.
Yes, I like this idea of maintaining some fairness.
>
> When a steal is disallowed, keep the existing sem->wait_lock held when
> jumping to the queue code to avoid useless lock acquisition/release.
>
> Also update the comment describing optimistic read lock acquisition
> conditions to include this newly introduced behaviour.
>
> Care is taken to ensure correct ordering of lock acquisition, lock waking
> and marking the lock reader-owned.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
> Testing:
>
> All on an AMD threadripper 9980X with 64 cores, one thread per core (SMT off),
> bare metal testing.
>
> Correctness
> -----------
> locktorture: RWSEM01-08 all pass, 30 minutes each, 0 read/write failures,
> no splats.
> Bare metal: no dmesg splats on any boot.
>
> Writer latency (microbenchmark, bare metal, p99)
> ------------------------------------------------
> readers          base      patched
> 2             3813 us        17 us
> 4             3868 us        29 us
> 16            5369 us      4008 us  (within expected stddev)
> 62            4612 us      3835 us  (ditto)
> 2, one CCD    3865 us        17 us
> 7, one CCD    3951 us        35 us
>
> Writer throughput +35-54% at 2 and 4 readers and in both one-CCD cases.
> Reader steals in this test: 4.8M -> 8.
Just to confirm if the reader steals had dropped from 4.8M to just 8. 
That is really low. What is the test duration?
>
> stress-ng (bare metal, 64 instances, 2 boots each, alternating)
> ---------------------------------------------------------------
> vma        59.9k -> 67.1k bogo-ops/s   +12.0%
> msg                                     +9.5%
> madvise                                 +5.0%
>
> vma in guests: 64.2k-66.7k vs 58.8k-61.0k base.
>
> will-it-scale (t=8 and t=64)
> ----------------------------
> mmap1, mmap2, brk1, open1, page_fault1/2/3, unlink1: within noise.
>
> Real workloads
> --------------
>                                base     patched
> kernel build, LLVM (guest)    28.33 s  28.51 s   +0.6%
> kernel build (bare metal)     26.86 s  27.03 s   +0.6%
> relink with lld               6.136 s  6.154 s   +0.3%
> zstd                          0.617 s  0.610 s   -1.1%
> ripgrep                       0.154 s  0.153 s   flat
> Go std build                  3.718 s  3.707 s   flat
>
> I.e. all within noise levels.
>
> v2:
> * Update to allow reader stealing if a writer last held the lock to avoid a
>    spinning writer from starving readers.
> * Simplified the code.
> * Ran a full suite of tests and benchmarks on bare metal to ensure
>    correctness and avoid performance regressions.
>
> v1:
> https://lore.kernel.org/r/20261105-rwsem-dont-steal-from-queued-writer-v1-1-275e070f426f@kernel.org
> ---
>   kernel/locking/rwsem.c | 44 +++++++++++++++++++++++++++-----------------
>   1 file changed, 27 insertions(+), 17 deletions(-)
>
> diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
> index b9c180ac1eee..c49e518f1b2c 100644
> --- a/kernel/locking/rwsem.c
> +++ b/kernel/locking/rwsem.c
> @@ -59,7 +59,9 @@
>    * A fast path reader optimistic lock stealing is supported when the rwsem
>    * is previously owned by a writer and the following conditions are met:
>    *  - rwsem is not currently writer owned
> - *  - the handoff isn't set.
> + *  - the handoff isn't set
> + *  - a writer isn't at the head of the wait queue while the rwsem was last
> + *    held by a reader.
>    */
>   #define RWSEM_READER_OWNED	(1UL << 0)
>   #define RWSEM_NONSPINNABLE	(1UL << 1)
> @@ -1018,47 +1020,55 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
>   {
>   	long adjustment = -RWSEM_READER_BIAS;
>   	long rcnt = (count >> RWSEM_READER_SHIFT);
> +	bool reader_owned = atomic_long_read(&sem->owner) & RWSEM_READER_OWNED;
>   	struct rwsem_waiter waiter, *first;
>   	DEFINE_WAKE_Q(wake_q);
>   
> -	/*
> -	 * To prevent a constant stream of readers from starving a sleeping
> -	 * writer, don't attempt optimistic lock stealing if the lock is
> -	 * very likely owned by readers.
> -	 */
> -	if ((atomic_long_read(&sem->owner) & RWSEM_READER_OWNED) &&
> -	    (rcnt > 1) && !(count & RWSEM_WRITER_LOCKED))
> -		goto queue;
> -
>   	/*
>   	 * Reader optimistic lock stealing.
>   	 */
>   	if (!(count & (RWSEM_WRITER_LOCKED | RWSEM_FLAG_HANDOFF))) {
> -		rwsem_set_reader_owned(sem);
> -		lockevent_inc(rwsem_rlock_steal);
> -
>   		/*
> -		 * Wake up other readers in the wait queue if it is
> -		 * the first reader.
> +		 * To prevent a constant stream of readers from starving a
> +		 * sleeping writer, don't attempt optimistic lock stealing if
> +		 * the lock is very likely owned by readers.
>   		 */
> +		if (reader_owned && rcnt > 1)
> +			goto queue;
> +
>   		if ((rcnt == 1) && (count & RWSEM_FLAG_WAITERS)) {
>   			raw_spin_lock_irq(&sem->wait_lock);
> -			if (sem->first_waiter)
> +			first = sem->first_waiter;
> +			/*
> +			 * If a reader last held this lock, let a queued writer
> +			 * take precedence to avoid writer starvation.
> +			 */
> +			if (reader_owned && first &&
> +			    first->type == RWSEM_WAITING_FOR_WRITE)
> +				goto queue_locked;
> +			rwsem_set_reader_owned(sem);
> +			/* If first reader, wake other readers in queue. */
> +			if (first)
>   				rwsem_mark_wake(sem, RWSEM_WAKE_READ_OWNED,
>   						&wake_q);
>   			raw_spin_unlock_irq(&sem->wait_lock);
>   			wake_up_q(&wake_q);
> +		} else {
> +			rwsem_set_reader_owned(sem);
>   		}
> +
> +		lockevent_inc(rwsem_rlock_steal);
>   		return sem;
>   	}
>   
>   queue:
> +	raw_spin_lock_irq(&sem->wait_lock);
> +queue_locked:
>   	waiter.task = current;
>   	waiter.type = RWSEM_WAITING_FOR_READ;
>   	waiter.timeout = jiffies + RWSEM_WAIT_TIMEOUT;
>   	waiter.handoff_set = false;
>   
> -	raw_spin_lock_irq(&sem->wait_lock);
>   	first = sem->first_waiter;
>   	if (!first) {
>   		/*
>
> ---
> base-commit: 05441d697f7f9a927264f4058cbbc6a03dfcac9d
> change-id: 20261105-rwsem-dont-steal-from-queued-writer-04b11d9d406b

Other than a question about the drop in reader stealing count, the patch 
looks reasonable to me and the benchmark results look good too.

Reviewed-by: Waiman Long <longman@redhat.com>

