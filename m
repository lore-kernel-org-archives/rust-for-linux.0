Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444089;
	b=niuOZjox1FLAU5rD3Kbnf0/IKUU6qUVaL0qgODpIwFyTw8+1QmLGHJRkT5tm61owXZVA
	 v8AHVOOfJ0PUAkVynujGQlshF9qxvzHkiKHdp3i7LnhINd0zsqfaYmA1LdGSJxvtWAFpL
	 yPGMrVm5IVVZTqdjARkC4sN690zCH4s7OZ16UCkKzjEiAYl+avA0JEfrcuxzwa24ToSKG
	 UrP8e36ayJta2DbzfxsuQKVL5t94d2Mz4tdPl0ip1s9TkNMGijMpyBtTTQlODKuA02axd
	 wjpBpVmytloYAzniINgH1gXJH5NUgUDnIgdBZGQBt6kmjrGPR0S8GvjP8wnjz+BqgUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=V4gCj5rZrPwopHKwPqauyudcFhZ2eh8CtjcDGrONNKU=;
	b=aItZoeee7iXdIfNptRCnHy1lt2W76jZFtC7jzDpd4eIH9DV24UEFpugjuY+GHRSu2XAT
	 lxn/whxpXUAV2k0H/JUI0eEljj/ODmice4kLcAVMvpH9IHJPoQyDpcLPV++QvtpWH5MJm
	 uoXAEi2U3kr/qjuyDQ4Ba4Uf6C+7tkn96ng+LdV+ykIA+8vAcIpogFh09kA3HLWFYxikR
	 3azO5CWkF6xJDMCMMFjj9SH44c30f9b5+P8bHJR6sAoBHXk+ZzJhhEsrKAjMelMpheBz8
	 QwcnGglmLRpfxGagGZGHQIqv9KZ4CsbpZ6BPPpI/Io9SNZ7+ptwIP+TIsOmBZMbirdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U7kqETDG;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387E3606A33E
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 18:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 387E3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U7kqETDG
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so315ad.1
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 10:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797444086; x=1798048886; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V4gCj5rZrPwopHKwPqauyudcFhZ2eh8CtjcDGrONNKU=;
        b=U7kqETDGkbPgmW1UnlDO5MGsBSXqFv2tBvxldC5qYiSj621+Il3z4OT37LBW3i7sCj
         Cie/3IJcQQP+s9KMjLy394kzmyYggsuhs5JOT4K24WZNzjG74VGFn2sW185fDHmWxJNh
         QGNUUQbpvjYMJtRFD2K9N96mWWdp8b3Z+PKLem0jFPcMuY2kdJLI2kAZqc2otNYcbEYx
         50h8Mx3dj4DfhF43VeJQAfJPlqEUDTRdB96sPsJK9kC7olu6SRgSTcMrcrqScVw14AQc
         UZ2x2l3ijeORE5xvYzV8TgD0M7XxhWEFpwgC/VCiOl+PPSaUPjDx5WrUj1Ckz524nvdk
         lkmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444086; x=1798048886;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4gCj5rZrPwopHKwPqauyudcFhZ2eh8CtjcDGrONNKU=;
        b=kZ3hUAuU+Ih7un5zYKnO+5mCkfiE9eFjnl04a45ro41fKayZ+Zmxx9bh7EpoJilO4y
         flBH2B9od5hvBE8aOfjZAfyITGZCa3xeBZGG1XtBbnSI2GEGAJT92UIv0lL0D3mGgZbs
         irDcIT5LE7yqOQSKadfZpY6ps9IGj93bt123568iI1facqysG8ORCmWOb9+AMZJLnHd9
         +/2M4pgzqHUIt4whnLRrQKFCb7bu0CZVGjA7G5U+k5EPw/m+tZPnuk0qtfFr1QEmx46X
         b+04E1t9KB7h35UCwa72YpFdfQQKhE3mwydY/yt7TrYLoHub4g21lFDH7AW9JPr5RGtW
         y3uw==
X-Forwarded-Encrypted: i=1; AL+hErFDuEjn/18W5Gq+ZDbp+Mg2tfaPEHsP95xSjbpXpUzrTpDvpney0h/FLqasJsQlEpC4EKe3+qnOoWSigouoKw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHTOE3lS1HLFrqDOCpU+IhkESzmOtZAC59x8xdgOxsh+A4Yrlyx
	ENIz2c6yEw3M4C5z9eUospY2L7DyaAZ7ZXvi4+wDrLgfIezQY7ln5W++qErp4yn3yQ==
X-Gm-Gg: AZFdTZe7OBcoKhmcz1Icy93DuubBL7xQpMgNJB+3jrHyI3P5ucjA15+8ROyqdEdw4cO
	SJOOQlvsYED4t6rDu7dctrNNjaLB3QX81HK2zM9MYBm7kCWiAl+3K1bDC6iptpCxwhORg1UpKrp
	sIlTq7YDLgVQ4ByGcFl2XFw7hlXKqKLlalGeR6GIB1SuCHhfVO8avhpnPAra+jpkKDuKi5KeSAg
	DwcPDbL4KLdA9ENerzVS5r2qw78gxHJpHs5FxLb8zMk7BW6UnbE8GtDBz3c6QHRcTquZbquSZKv
	sj3GyX28yDirijEqE1LBXS0ZQl78V+pd6xNC4DMwMIjzPaj47XwTzEmPifcy3MKMlJfvle/pKWy
	vGrQjyPOZZBM9jPjKjPKcHfR7YubpK7o3x8366akBdH7WJApOzZdcd0G1Uyq8Cw52Nzkd3bYDii
	V66UGkxttG0NQWpD204pOOExBWm1spZgKeG8h4W3n2h6L9OrlmFsM+O0v6n5x2gURsFLZ0odBVw
	NhCOWmb5pDpaiR/teU/BjJit7sMcALgmCI/QkEPbqevl4nD6kUH6/kRfzEtNAQR15whDkH29n6H
	owGV4+gnLNOWP6cqr5h2VPEOJOpACrAI7Xp1aAvd41kF5QXzpphPLg4/MLu6V3RqwOUYYOE59O9
	qMqIcx9FlxiiptdKUD9qkay0xVIIlgtXQo1cJHGC3fLyRgxL7cS81dyWXl/dD4wxk9TfVA3T6le
	cedoApqvQM4OE3IH1zG2J4+L5TO75pRo8WWW2BIjgObSrE/IkHs2PymNQkXXg85h6hrEi7l73QA
	6FBhOTtEeRUcTkye2C7
X-Received: by 2002:a17:903:185:b0:2f1:b8a0:2232 with SMTP id d9443c01a7336-2f5206bdd52mr2417765ad.30.1797444085911;
        Wed, 16 Dec 2026 10:01:25 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm11665516a91.16.2026.12.16.10.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:01:25 -0800 (PST)
Date: Wed, 16 Dec 2026 18:01:20 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/3] rust_binder: use KVVec for debug_print() snapshots
Message-ID: <ayLR8BFqfqfTxHA6@google.com>
References: <20261215-binder-kvvec-v1-0-ff0fc90293bc@google.com>
 <20261215-binder-kvvec-v1-2-ff0fc90293bc@google.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-binder-kvvec-v1-2-ff0fc90293bc@google.com>

On Tue, Dec 15, 2026 at 02:32:25PM +0000, Alice Ryhl wrote:
> Process::debug_print() currently snapshots a process's threads and
> nodes into `KVec`s, so a process with more than 524,288 live nodes
> exceeds `KMALLOC_MAX_SIZE` (4 MiB) and triggers `WARN_ON_ONCE` in
> `___kmalloc_large_node()`. Thus switch to kvmalloc().
> 
> Even with KVVec, `all_nodes` has no hard upper bound, so an unbounded
> snapshot could exceed kvmalloc()'s INT_MAX (2 GiB) limit and also
> iterate indefinitely while holding `self.inner.lock()`. Thus, cap both
> `all_threads` and `all_nodes` at `MAX_DEBUG_PRINT_ITEMS` (65536) and
> print a truncation notice when exceeded.
> 
> Cc: stable@vger.kernel.org
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> ---

I just had a look at sashiko's feedback about locking around `all_nodes`
and it makes sense to me. wdyt?

--
Carlos Llamas
