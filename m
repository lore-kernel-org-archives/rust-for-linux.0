Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727145;
	b=mfVVdEOz/ap5qtRxkOnHAegTq1+M+8ejx6nOzsjd/ABDISgDgQz9icmiAIPmhlqgUJ6D
	 bG8VQgPD68QZMcQur7NJb2O7AZZbI6kMJwgZwvby96fq9Xb6FdwafPHbra9ScOBLVYgy+
	 SVkmoPaw+jTRxGo+mwLsIrz788qI+TDzpVJSuteZzztSnEkIaKW3YsV5c9zsxu/rF+qKy
	 yla4zZ7dMUGAnq2BKQcdNGWCR/7s+oU6t3zpcrbi180qwWJOdb41Tun0d5YzjrZucfGxl
	 MVWh+fAX82Q3cr41Mz5DULdn6IDQyqnGt1b2kOJB6awqXMN7kq3RV0Lh6lXTItTeb/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727145;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9jfk6oYSVx9CMPSKkKqfvVZixo3sV9XBp0VQ5YIoB1E=;
	b=T8ZoG7qDaMqye6uEMkqa3v4NCFcRAWTzMfXD7mKHiXKz4ZtW84WzDb0ulNZYMCySd73R
	 TBr0Z/1WDMh5gpyGfvyQ+lATSA1cVrBAckB6y0lp9DGgPwukXtUhUpGU4CDpujRUNK1xr
	 BzdqSmSJ7XLmAQM1AJtxJcO5ePcRPrB4M2cquLpcPsIYavPQf3eBQj5knZigHsjTu1CFH
	 xXrGVeAhtAjSNseUiZKEVm8PJ+gDM4/O9pRyyZd7BXYxcHUOBk7PwsDq5AIz78LvT4pci
	 hBfO4TmFJUIL2sMVI3UgZt3MJ2zVyyqGXp52czRm5wpI5gf+c0n6v5hmEelcCne7RAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c+R9pPw/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A703C606A31D;
	Tue,  8 Dec 2026 10:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+R9pPw/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCFBA1F0092B;
	Tue,  8 Dec 2026 10:52:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796727145;
	bh=9jfk6oYSVx9CMPSKkKqfvVZixo3sV9XBp0VQ5YIoB1E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c+R9pPw/5P2PRPknBvcfEbNWfg+i7Oqb/cFWR7hn2zCHoZijX0gYaurtmvGL6swFX
	 GktKUSmLVTxRf6HxnidSV+nBypIBPCM/ejGRWNNBKRgNlkppyOOub8PQ5/GN5eA4SO
	 9rOCQXOSOVSJm9AwIEyptuB9rn7xwFS1Po1Ne8KwbeXDzp6iQseoeCR+5K4tnMQTXt
	 AOh3GlZctuKa4crnCJKVCiphmwx/wjsS8eEOJpWq+dF2+mIFWEwDwPXd0VB1cnUAG6
	 aEtHLqCgYd80EbBw+su1BX0l5a+aisJSkbLsjj3T+hHUKl/QHoNS4xhLZue21PSigv
	 lEfcG8sSs1VcQ==
From: Miguel Ojeda <ojeda@kernel.org>
To: aeesec@126.com
Cc: aliceryhl@google.com,
	boqun@kernel.org,
	linux-kernel@vger.kernel.org,
	ojeda@kernel.org,
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH] rust: rbtree: call rb_erase() before KBox::from_raw() in remove_current()
Date: Tue,  8 Dec 2026 11:52:15 +0100
Message-ID: <20261208105215.12090-1-ojeda@kernel.org>
In-Reply-To: <20261127120553.1233-1-AeeSec@126.com>
References: <20261127120553.1233-1-AeeSec@126.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 27 Nov 2026 20:05:53 +0800 Bilal Hashim <AeeSec@126.com> wrote:
>
> In CursorMut::remove_current(), KBox::from_raw(this) is currently called
> before bindings::rb_erase(&mut (*this).links, ...). Constructing and
> moving a KBox asserts exclusive (noalias) ownership over the allocation,
> which invalidates the raw pointer `this` and aliases with the subsequent
> bindings::rb_erase() call that mutates the rb_node links in C.
>
> Move bindings::rb_erase() before KBox::from_raw(this), matching the order
> already used in CursorMut::remove_neighbor().
>
> Tested with LLVM=-22 and Rust KUnit doctests in QEMU (372/372 passed,
> including all 11 rbtree doctests).
>
> Signed-off-by: Bilal Hashim <AeeSec@126.com>

Applied to `rust-next` -- thanks everyone!

    [ Alice writes:

        Note that `KBox` doesn't actually emit `noalias` today, but it is of
        course still semantically wrong.

          - Miguel ]

Cheers,
Miguel
