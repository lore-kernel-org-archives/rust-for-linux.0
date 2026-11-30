Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796080336;
	b=QFfwZ5jf7dmf678tuR300hDsc7lFmOY8sHEjUm6AKy4A65xOjjNVTn8PWcPqj+jeY1JS
	 +h7MrIQkfF4j5xhWwZiCA+MeknGYWmwrFKtS+h7LTgNA0bU/76v2J8ugLbU52GuL1tSar
	 swTRzYAUQ/vJM1VIuKV/fzOBCmXHsU/N2NIDucM3xyxBTj+1CWAmz1ftCXreJg+Av62iA
	 XrlXajD/1VBsCwqN96mxmIlkhDNbm4nl3zY+LM2d1inS6K1/oKL5jMfBPqDedRtECIoJX
	 vbePVWfEQQuiW4yCGmHB4KTbzAQ6xkBxgVrq9gGn9pg/Fjm7A6saxd0I93hmihoYPlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080336;
	h=DMARC-Filter:DKIM-Signature:Received:Content-Type:Mime-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-ZohoMailClient;
	bh=q4IN6hViwTZZktgyxqNI/o/hCjWE/nNqtSEptV5w6VI=;
	b=sXWfOc9eAXIDsJxPBfqqAPMiD5Y4ou6uqkMtEtIL5CgNarQT9cWyDc+Uj1pwQw2VJUc2
	 oUcFOL4Pv8kPLrBCnhXWjiakJFVnkammTdyNQnsZ0anH2GFR6uFB+M3kcHLHQf+EXVcVS
	 1lqmOBYGg3UCpI0FV8QQNi7DAfUb9DcygU6s7e1s4Y4NIRDSniuY/bWhB/Aq1bI9x4/RD
	 WRAbCZu7h6Ge2KC8bYcZWhbdRKFZZDXjNhESuogtYpt72Q2MfdqTTglf5UTIOSmFrJnL3
	 kbz5bTjXjm54+XxrG7kMU8LicBNHRK+dWN9OUak8m1DpHzTJOvzPUSGhrnLcwE5INRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Cn4ZP8j7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27626606A31A
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 23:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27626606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Cn4ZP8j7
ARC-Seal: i=1; a=rsa-sha256; t=1796080293; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=dck5sFxxkkaNsdW6dovcix37dnRWFLajbpOX1pOHOp4ljWESGpJY4Cr2Zh/lK28kNtNSb5aJ3Wy+qc6EiqPmDxxM1zRVRZbg9xTrEl4lZgzBA99gEwFiTgTiMwyONQ+ogJ+QQi1MeKmZZP5VG/+eZiR8r8HasJoMUCJRHa39fC8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796080293; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=q4IN6hViwTZZktgyxqNI/o/hCjWE/nNqtSEptV5w6VI=; 
	b=ngVeNgNUuaIsa/yy7SJAER978X7kwhaHqzD9+N6ZvSD1ar+nPQaCOTE/eVhYIHp8DSf6o6gHYW0AxBznLIqtEOvFYu1L2ZQ8pPIlbDFBgnH6yccsPaIHIijfOwjuiGZOA4VkaDmeM2hSFs8cPXtK7uQ7NoElVu2ZiXC3X6Bodqo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=daniel.almeida@collabora.com;
	dmarc=pass header.from=<daniel.almeida@collabora.com>
DKIM-Signature: a=rsa-sha256; b=Cn4ZP8j76XPW2amnb1/nH7/KvtjCfpkzJVMVkoNtPa///3ffHNuYAoc1C1s+alSY6uT30V0xs3xmOc9LPB3hoz4PIIcYvMkGmLzBGL1blsW8g40cgyfSlZocCmvuKrr+Q40WeT9IkvTThHm1xiqquKaoPKaYcIz1cW53816ctBk=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=q4IN6hViwTZZktgyxqNI/o/hCjWE/nNqtSEptV5w6VI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796080290433613.8283999760099;
	Mon, 30 Nov 2026 15:11:30 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v7 09/10] drm/tyr: support write-combine BO mappings
From: Daniel Almeida <daniel.almeida@collabora.com>
In-Reply-To: <aw3YDYBT9lqkbRNj@um790>
Date: Mon, 30 Nov 2026 20:11:11 -0300
Cc: Alvin Sun <alvin.sun@linux.dev>,
 Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?utf-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Lyude Paul <lyude@redhat.com>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Johan Hovold <johan@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>,
 rust-for-linux@vger.kernel.org,
 dri-devel@lists.freedesktop.org,
 driver-core@lists.linux.dev,
 Ke Sun <sunke@kylinos.cn>
Content-Transfer-Encoding: quoted-printable
Message-Id: <676AD4ED-AE96-4DE3-9479-BE6F714BAACB@collabora.com>
References: <20261122-tyr-ioctls-v7-0-3a2af624b992@linux.dev>
 <20261122-tyr-ioctls-v7-9-3a2af624b992@linux.dev>
 <992B7455-18DB-46A3-8C94-EE5EE937EFC4@collabora.com> <aw3YDYBT9lqkbRNj@um790>
To: Deborah Brouwer <deborah.brouwer@collabora.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-ZohoMailClient: External



> On 30 Nov 2026, at 17:09, Deborah Brouwer =
<deborah.brouwer@collabora.com> wrote:
>=20
> On Wed, Nov 25, 2026 at 04:59:08PM -0300, Daniel Almeida wrote:
>> Hi Alvin,
>>=20
>> This patch does quite a few things at once and I'd rather split this.
>>=20
>> The change we _really_ need in your series is the stale cache =
eviction
>> problem. It is unfortunate that this is a problem in general, and not
>> only in Tyr. For that, using the DMA API as soon as the BO is created =
is
>> enough. You can do that in patch 6 by calling sg_table() before the =
CPU
>> is allowed to touch the buffer, like you already do in this one.
>=20
> I agree you could add this to Patch 6 (the helpers patch) and I think =
a
> comment would be very helpful. IIUC something like this might work:
>=20
> +    // Ensure that the CPU cache is flushed before userspace writes =
to the buffer.
> +    // This prevents a subsequent CPU cache eviction from overwriting =
user data with
> +    // stale zero data remaining from the initial allocation.
> +    // This mismatch can occur when userspace is using the =
write-combine
> +    // caching strategy.

This is not about userspace. If you vmap() and then write a BO created =
with
map_wc=3D=3Dtrue before you call sg_table(), you'll run into the same =
problem.

The problem is that the pages are also mapped by other parts of the =
kernel
itself with WB caching. The initial values of the cache lines need to be
flushed before you read or write that memory from the CPU side, or they =
will be
clobbered, regardless of who does it.

>=20
> Then if we remove coherency from your series (which I agree with =
Daniel
> is the cleanest approach) then Patch 6 could also
> take a very pared-down version of should_map_wc(), something like:
>=20
> +/// Returns whether a BO should be mapped write-combine.
> +/// Write-combine and write-back are mutually exclusive.
> +pub(crate) fn should_map_wc(flags: u32) -> bool {
> +    flags & uapi::drm_panthor_bo_flags_DRM_PANTHOR_BO_WB_MMAP =3D=3D =
0
> +}
> +

I=E2=80=99d prefer if honoring writeback mappings was its own small =
patch.

>=20
> Then the only place you would need should_map_wc() would be in
> new_object() since the dummy object and kernel bo can just keep using
> write-combine.
>=20
> Finally, Patch 6 could also have your getter function for BoData flags
> which we will still need for your bo_mmap_offset() callback.
>=20
>>=20
>> Two other things are done by this patch:
>>=20
>> - Honor writeback mappings -> this should be its own patch.
>> - Add a "coherent" flag, and thread it through the driver.
>>=20
>> What it does not do is "support write combine mappings". In fact, =
write
>> combine mappings is the only thing properly supported and tested so =
far
>> :)
>>=20
>> The problem with the second bullet point is that a) everything else
>> needed to support coherent=3D=3Dtrue is missing and b) I don't have a =
system
>> where coherent=3D=3Dtrue to test this. If others do, great, but even =
still,
>> lets do this as a separate series. So I'd prefer if the coherent flag
>> was dropped, along with patch 8.
>>=20
>> =E2=80=94 Daniel
>=20

