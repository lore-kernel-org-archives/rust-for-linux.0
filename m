Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390675;
	b=NV1UCz3ZYxnvRH4wyAMh4J/aYrpxQ20Ll6o+WTVFCG7Wa+roiKFS6LXwQUf93z6Maj6B
	 j7mXarlsscipmtOANeh0m5mSOrz3g7CJYQZ+Lk7rQkGwzWuiQB8dk94SbIztkLdclVAZc
	 OULkVXwnlvFrX05anCfAvKsF0V1CQHqr8AMl6xYJHsAHIoEHARm2BSwI6h82myQGf7Qlg
	 HguSLgXs2aT4kLJk/yOe55WS0Ux0VqCwwsRawSE79hooHcho5kUBvXr3xzrGJFNvcGrZu
	 PkKQ46E4s+GbuCHY9taicaTAtlbFinP/XR8yIbIsZH/m0e/KHNiXonROwFXfoWjIWCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390675;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Zv1d+NpfSeGY+sdbMoHTG6tj455G+tu+MiMSzCwtok0=;
	b=oI0YYYiBuHrzY8Be/nTysqImHqW2tIabpZhMHJn/mg/ibbzwy+8SCzDmUlYMAmOAuFQx
	 +/g1T4rpP+7m2UX9VetIKIwtiwQsIEypIHUXpcXo/5Srp618ERp3Oez/K91MDoNNeeCI3
	 wiFeJDzCk+fM8moIv//tmceNRfLPaBQOHowjRrpm16n5mMEUWsjmj0jYJJTtJN2CBRYTS
	 37I/rETrlXZ55g7GnqeUF34RLGswyao3FmeU0+kZCjuoVhDLQYZOHIm3kJBK6ZccN+WWR
	 qYGIo6TLEqfwo7hMXV5KQWiB5yyLp/MAe2jujALY8O3eZPWjm0Wq3Ys7pXcS0LbbCkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=msQFaeB4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2DE606A322;
	Fri,  4 Dec 2026 13:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=msQFaeB4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF4081F00931;
	Fri,  4 Dec 2026 13:24:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390675;
	bh=Zv1d+NpfSeGY+sdbMoHTG6tj455G+tu+MiMSzCwtok0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=msQFaeB42fHudOw16Uj/2Wjb6AvJI/jhSeVZ+bRpBmQ00kdRXqhss/fPodsADDbyp
	 j73gOo28uyRaN/m9cjdj7MCkv0AFue+T2sAB7L2bNRz/Vtz+rOgYf6CV3spCfjC1OT
	 SLvgSdl/22Y01/kYi4NVxQJfmuH2EF71GBB1KzO4oMn4IErwEIPdThrgq8jc17iIEg
	 qLoiHlADe9qc9AhlDxKbE/499vPMwgSJkzT3PHf68BkG8bTOxhZuLVwB7oiWdkgwjC
	 QHbDyMlMR57vH1vgnl2lPGrCeeEO8kQ7sAQtxSrSH4We5r4XcK89oiGMudv+xgv6SW
	 WPUhtEH//Bj/Q==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Zi Yan <ziy@nvidia.com>, Matthew Wilcox <willy@infradead.org>, David
 Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka
 <vbabka@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Uladzislau Rezki <urezki@gmail.com>, Suren
 Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Brendan
 Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>,
 Mike Rapoport <rppt@kernel.org>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Gregory Price <gourry@gourry.net>, Ying
 Huang <ying.huang@linux.alibaba.com>, Danilo Krummrich <dakr@kernel.org>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo
 <gary@garyguo.net>, =?utf-8?Q?Bj=C3=B6rn?= Roy Baron
 <bjorn3_gh@protonmail.com>, Benno
 Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, Trevor
 Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, Onur =?utf-8?Q?=C3=96zkan?= <work@onurozkan.dev>,
 Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Arve =?utf-8?B?SGrDuG5uZXbDpWc=?=
 <arve@android.com>, Todd Kjos
 <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, Carlos Llamas
 <cmllamas@google.com>, Igor B <igor.b@beldev.am>, Vitaly Wool
 <vitaly.wool@konsulko.se>, linux-mm@kvack.org,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v22 0/6] rust: page: add page kinds
In-Reply-To: <879166BB-179A-412E-99C9-A3570DFA6890@nvidia.com>
References: <20261118-page-ownable-v22-0-d63ff73f4075@kernel.org>
 <37B6D4A8-288E-40E8-9214-EDABBFE49C39@nvidia.com>
 <871p8iue5y.fsf@t14s.mail-host-address-is-not-set>
 <3C3421E5-5B7D-42B8-ABD2-185375693D7A@nvidia.com>
 <87se0vu2ul.fsf@t14s.mail-host-address-is-not-set>
 <C1137621-6CF4-4C52-A40A-C2875D37EC6F@nvidia.com>
 <874id3vqd4.fsf@t14s.mail-host-address-is-not-set>
 <513DF0BA-DC37-4A90-ADD7-9FCCCFC00623@nvidia.com>
 <87h5gxs2yh.fsf@t14s.mail-host-address-is-not-set>
 <879166BB-179A-412E-99C9-A3570DFA6890@nvidia.com>
Date: Fri, 04 Dec 2026 14:24:21 +0100
Message-ID: <875wx96uwq.fsf@t14s.mail-host-address-is-not-set>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Zi Yan <ziy@nvidia.com> writes:

<cut>

>>>>>> - Pages used for backing storage like in the null block driver. These
>>>>>>   are modeled as `Page<Exclusive>`.
>>>>>
>>>>> null_alloc_page() uses alloc_pages() and gets refcount =3D=3D 1 pages.
>>>>> unless you mean struct nullb_page.
>>>>
>>>> Yes, the C null block driver uses reference counted pages. The Rust nu=
ll
>>>> block driver implementation will use frozen pages. Matthew suggested
>>>> this approach.
>>>
>>> This worries me, because
>>> 1. willy, David, and I have been talking about a new page type for
>>> device allocated memory to separate it from rmappable folio (anon
>>> or pagecache folios) and this using frozen pages is different;
>>>
>>> 2. it introduces a new long-live frozen page (exclude zone device memor=
y), whereas existing frozen pages without a page type are either transient =
or
>>> marked by PG_hwpoison. The transient ones are
>>> a) PCP pages,
>>> b) compaction=E2=80=99s cc->freepages[],
>>> c) temporarily isolated free pages.
>>>
>>> I am not sure core-mm has code properly handles this new long-live
>>> frozen page. At least, page_is_unmovable() used by memory offline
>>> needs to handle this kind of frozen page, since it assumes
>>> frozen and untyped pages are free or about to be freed and can lead
>>> offline_pages() looping on them. See commit 213268869301f ("mm:
>>> page_isolation: do not take slab pages for free") for more context.
>>>
>>> David and willy, what is your take on this? Either we assign a
>>> page type to Page<Exclusive> or still uses refcounted pages.
>>
>> If this is the wrong approach, I can just as well use the refcounted
>> page underneath. I picked the frozen one because of Willy's suggestion
>> on an earlier version of this series.
>>
>
> I talked to willy and David in today=E2=80=99s THP cabal meeting about th=
is.
> The consensus is that in the memdesc world, refcount should be only
> used by userspace memory like anon folio and pagecache folio and
> other kernel and driver allocations do not need it, unless there
> is something special. But we are not there yet.
>
> To get to the memdesc world, we need to understand why drivers want
> to use alloc_pages() instead of kmalloc(). kmalloc() can return
> up to MAX_PAGE_ORDER memory, the same as alloc_pages(). And why
> Rust chooses Page as a data access abstraction? Maybe we should
> discuss this in LSFMM.

The concrete reason for rnull to use page allocation rather than kmalloc
and friends, is that this is what C null_blk does. rnull is a reference
Rust implementation of null_blk, meant to facilitate an apples to apples
comparison between the same functionality implemented in two different
languages. If we use backing memory allocated via a different allocator,
the comparison becomes less useful.

Best regards,
Andreas Hindborg


