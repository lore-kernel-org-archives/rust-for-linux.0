Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872703;
	b=NXihB6eet+LomlhT9ajuqZyRy/ylf1++xb/MRGStPL7yJcqY6LQj9ERIc4aiJlTZy332
	 YtUSZ/Q0iZEVzCyrvzjMgqx3451YARv0MDHEctt/OgF4dI05XqPyWzQ84tK0UOrJuo4AE
	 khHEF2bak8/bwfJM58d57e0gDFKitZQlP9QSqdo/a+YyclivPTgqVuKsnEIJMV5QDYSZl
	 MvJ+73dmXerO5WMB+5yNgpsD5zK2vPZsijG5C5TU6rL9Ghw/43eu+6EtOImSQluUCeC5m
	 cRaz9Zuv7wU7J/3KCGY85tG5uqdaybhE2daP45SEXgLetVTkdobdvm3G6asCHuoWEgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872703;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Type:Date:Message-ID;
	bh=S3xIv+0d5brg+fJwxQ/siM3vd3yqpzsp6DvH0L7f0HQ=;
	b=RTck4y2M1fEY4hv02xjxbi/UtLdwYaQMhGOrxI6wTgnARlyJxl8MUVWONciS1705H7YZ
	 rTztmERBQKC3IedyNjxIZC2Afne11Ypf9zu7tkcAyQ+k1KuSfqilGanJBWrIDiCwY5Smp
	 tjmorWgT6+pUCrY71O6Oh51/DXNo/4CGVcyrmqDuwnKhMNgVDN7WO/YM3AdGp/TWH/vxd
	 NQ4+qz0eeYpB00rxGnzfB9yZ+NalL2gqmI6IsO3TmPmy0FG7jCZWmRhFHdf8wsXOjMXKE
	 Fy66r3v8jQ8ppihXKY5IFizBbGHkaaAOziRZGOFePt4nfNdVf0S9DCSRkvdgXdZQOIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jE7PrgJs;
	arc=none smtp.remote-ip=95.215.58.175
Received: from mta1.migadu.com (out-175.mta1.migadu.com [95.215.58.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 371E9606A31A
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 03:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 371E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jE7PrgJs
X-Envelope-To: rust-for-linux@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=S3xIv+0d5brg+fJwxQ/siM3vd3yqpzsp6DvH0L7f0HQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796872699; v=1; x=1797477499;
 b=jE7PrgJsSti2zwPfaGdHDhC1iA/xAYDbsuz6s0DgfBE5g2hrPlfaxUNXITr08G+HaGXSn2/v
 z6akXogKSfFntcV2cVtl/BQ1XhGK41p7ZK1DllWFicW2Joa40YK/soVwjo5AlEXbB+u/t1RjNlp
 dVcSpDL3f+M5vip7vO2EdxsM=
X-Envelope-To: rust-for-linux@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 78efaf2dbbdd16e1;
	Thu, 10 Dec 2026 03:18:19 +0000
X-Mizu-Trace-ID: 78efaf2dbbdd16e1
X-Migadu-Flow: FLOW_OUT
From: Alvin Sun <alvin.sun@linux.dev>
To: Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
    Alice Ryhl <aliceryhl@google.com>,
    Daniel Almeida <daniel.almeida@collabora.com>,
    David Airlie <airlied@gmail.com>,
    Simona Vetter <simona@ffwll.ch>,
    Sami Tolvanen <samitolvanen@google.com>,
    dri-devel@lists.freedesktop.org,
    rust-for-linux@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    sunke@kylinos.cn
Subject: Re: [PATCH v2 0/2] drm/tyr: unmap regions out-of-sync with gpuvm
In-Reply-To: <20261207-b4-mark_failed-v2-0-ff64d4da1553@collabora.com>
References: <20261207-b4-mark_failed-v2-0-ff64d4da1553@collabora.com>
Content-Type: text/plain; charset=utf-8
Date: Thu, 10 Dec 2026 03:18:19 +0000
Message-ID: <2797b42ad7e3fd21.1796872699@smtp.migadu.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list

On Mon, 07 Dec 2026 10:16:02 -0700 Deborah Brouwer <deborah.brouwer@collabora.com> wrote:

> This series prepares for the introduction of the vm_bind ioctl [1]
> by keeping track of regions that may be out of sync with
> gpuvm and allowing these regions to be unmapped.

I tested this series on my RK3588S board, on top of my Tyr ioctl series
rebased to drm-rust-next.

I wrote the test tool with AI assistance. It maps 8 MiB, injects one
allocation failure into an UNMAP of the middle of that range, then unmaps
the whole range again. Without this series the second UNMAP returns EINVAL
and the range cannot be unmapped again; destroying the VM triggers
io-pgtable warnings.

The branch with the test:
https://github.com/alvinsun039/linux-torvalds/tree/tyr-mark-failed-v2-test

Tested-by: Alvin Sun <alvin.sun@linux.dev>

Best regards,
Alvin
