Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640949;
	b=vPPKw45yIFNspE+UZfJKa7PyDtI3/XurSmq2e3tktD1VVB5V9LAD6NigBaoE/HzLoe1J
	 WlrD72V67ROEMy5SJPRuwG8NplIKqkYzDE4cndhh0aCMDkOmexokDeLuBdw1oKrDEsI29
	 zVfvnQJ0hj/k92+L1gkur1ON/Zz4clJ0v5euAeOaDmvYyEg344auiVWc/W9tiy9iBGUly
	 F9nTFagXShc7wVolOYf85XnE1bWgxTI2gEPUb5h5TwgN23cgjOJC7lKaPs31BpfrTjP2L
	 DipQhTuZQzOI/LYbA2CUBvjpDeNsPZE+thFFAwl3rx9I/NsE5HVDkD82aOKidjhIa4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640949;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TbDMllwuwhvLcARsTo5uZZH0Gr5tNOS9LNzJ4PjNpUQ=;
	b=Mv3wA5pOQkn8dpQAuwSHhDKE9lXjrsnWso98NQwvP2FizZOgzdKljae5cV15Kkmhkfm8
	 zhq8IBBYUHtxxelchqTdDY6/z3+zf1rKPTv9kFdTmua5u1U2D43wEisddYoAe7j5aqhiu
	 O7Eq9HlBA5gqtdPfTZtXv6kUOLNHaeVndkVhqDykisT6S5FU1K/rWem/B/Tw6WPamVXce
	 I+7+TwKVWxPUOED1EjqNlrbmCzp5hsNHd+lYa8NbOHJZNIm64FlTihd9RMo5L3cHEmurc
	 jPB5rY6PXls4nzZB21Ikt+FgagjHdJRvqN3ojZ1a1QRWk8XRm6zfcyBlf46YR5HyU6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTmDulwX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C212606A31D;
	Mon,  7 Dec 2026 10:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTmDulwX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B8381F0093B;
	Mon,  7 Dec 2026 10:55:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796640948;
	bh=TbDMllwuwhvLcARsTo5uZZH0Gr5tNOS9LNzJ4PjNpUQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=LTmDulwXzMSEC4ZPBUPK8aioFmIaqRSYYXt4B8mYNxdnst5FBL2zJcG9p/7ly+vOU
	 daWW6SXaBbAETlzEJ2GaD5ReW3GN0LCa4n9oJ1JusTvLUtSdDUhjOFULkFXuRnqXic
	 3WSksTbR8eJXAzcvrEdOAbcO2zTw41lnf2hjVZRoTyWhnmX/axiloLQUwcbs0G7KWU
	 t6uhJlMoIUwoKIivBprOjdcNkuq8N+CuYA9QdSJtNYT/5OFxHsMe3eqSQWySzDjYiY
	 1VsiL+pR6XUPfMs0JMHvn6Fk6dbGhaaor/p5jE9ir3Yw4DLYt9oo9Gjhl/4Bj9NyS8
	 b6bLMHbIJbEKA==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Wilcox <willy@infradead.org>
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
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, Jens Axboe
 <axboe@kernel.dk>
Subject: Re: [PATCH v22 0/6] rust: page: add page kinds
In-Reply-To: <410e230b-a0b7-4439-9a47-95e556e9d2d7@kernel.org>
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
 <875wx96uwq.fsf@t14s.mail-host-address-is-not-set>
 <410e230b-a0b7-4439-9a47-95e556e9d2d7@kernel.org>
Date: Mon, 07 Dec 2026 11:55:31 +0100
Message-ID: <87cxrd5pi4.fsf@t14s.mail-host-address-is-not-set>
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

"David Hildenbrand (Arm)" <david@kernel.org> writes:

> On 12/4/26 14:24, Andreas Hindborg wrote:
>> Zi Yan <ziy@nvidia.com> writes:
>>=20
>> <cut>
>>=20
>>>>
>>>> If this is the wrong approach, I can just as well use the refcounted
>>>> page underneath. I picked the frozen one because of Willy's suggestion
>>>> on an earlier version of this series.
>>>>
>>>
>>> I talked to willy and David in today=E2=80=99s THP cabal meeting about =
this.
>>> The consensus is that in the memdesc world, refcount should be only
>>> used by userspace memory like anon folio and pagecache folio and
>>> other kernel and driver allocations do not need it, unless there
>>> is something special. But we are not there yet.
>>>
>>> To get to the memdesc world, we need to understand why drivers want
>>> to use alloc_pages() instead of kmalloc(). kmalloc() can return
>>> up to MAX_PAGE_ORDER memory, the same as alloc_pages(). And why
>>> Rust chooses Page as a data access abstraction? Maybe we should
>>> discuss this in LSFMM.
>>=20
>> The concrete reason for rnull to use page allocation rather than kmalloc
>> and friends, is that this is what C null_blk does. rnull is a reference
>> Rust implementation of null_blk, meant to facilitate an apples to apples
>> comparison between the same functionality implemented in two different
>> languages. If we use backing memory allocated via a different allocator,
>> the comparison becomes less useful.
>
> We don't want people to work on raw pages, especially not in new driver c=
ode.
>
> At some point pages will stop having a refcount and other fields. Anybody=
 that
> needs metadata assigned to a page frame then needs to use a proper memdesc
> (folio, ptdesc etc).
>
> We'll have plenty of stuff to do to clean up all the C side of things alr=
eady,
> we certainly don't want to clean up the rust side as well "just because C=
 also
> did it".

I understand. It's not "just because" though. It is there to facilitate
a comparison. If I deviate from the C driver and the rust driver ends up
being slower (or faster), I'm never going to hear the end of it. Thus, I
want to keep the two implementations as close to each other as possible.

But looking at this from a different angle, given what you wrote, would
you say that changing the C null_blk from using direct page allocation
to using kmalloc or vmalloc is due?

Best regards,
Andreas Hindborg


