Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356449;
	b=0qGRZSFKBrccbBn3/WQfRTwaFSKZ5ruIfB8fhoizaGtGDbYHDpDCE8Oac2j5xMOUdsWD
	 HLz1rP7q0bRYGTpVBE8a7WlHOcZfAwuV9QQgPyzLDoeWRpD4edfNe+OSdyzKCT/7RuEsn
	 wbWr9tOYoNLc0wE2FLcFW5Mgy0INRy++4QTAon/t4IeJyaMwi//BbPTXqWcPaJfQ2wWlx
	 BN5poy4NG+OqnsXLDDqgGtw9Qq3pRM1hdibG9tobezhbU0UUB3266M16ebMLRIK2J73EH
	 B8O28+6D9pwdjY5CSS4PJEo8gdmkVTnSeiz8Dyl5ZrV3uAR8VD5ApoRjF/FKbG+zznw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356449;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RO/KCwEsBDdyz2e9YHQLC0LHSABpFZBYkF43bjDV6rU=;
	b=esTqDsc/BVpoJ/0uQOVZAaduFQrIPwNA17dXlLU4E2rSOvAQ+c+OEnHQvBSSzGaYclS/
	 r9b0xImkq0kjerjAYhAdS73Pv01wwaKwPnkY6boOTLBjA2vXRgZc+M6+UOaOOLebdG0Ji
	 39eh9ffwnUjgBGHEpsLNFnJNIbLskZ+kPw0oqIQbRGjVUZnqyjiGds6ckervzzgbxD8pL
	 uvYjZ9QarYmOgBSOZ/BXJDBJ0Bp/vR9jzCi2dv41kGUGJbWr7fM20I7t0ya/GXMIaBETp
	 6oBrQiIycdoHjryvIblZWVy7e6tpeagcjybsLonLc9E7zo8JqHta5RnIdG25DZkiHhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OGSIJpAc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0449A606A322;
	Fri,  4 Dec 2026 03:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OGSIJpAc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F0561F000C2;
	Fri,  4 Dec 2026 03:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796356448;
	bh=RO/KCwEsBDdyz2e9YHQLC0LHSABpFZBYkF43bjDV6rU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OGSIJpAcQGx3ExXZ2QoYk9TCcGeaggzdoPPDu1hyCaNrFQBXJldoqObcBgNoIDWF0
	 VWa0zjnDMRsBkg5XIf8wlm3il1IS9LQfPgbBuK2I2/TPeyJ/rlUpecYb/IH0ZvRR3L
	 rUGRYJi8iFHyxFrm7QXtLqnrGsP/y0vDUhC5XjCc=
Date: Fri, 4 Dec 2026 04:42:46 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Poil Zero <poilandgginchi@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>, linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v4] rust_binder: unregister shrinker if binderfs
 initialization fails
Message-ID: <2026120427-suing-railroad-b0d7@gregkh>
References: <20261203032206.1039135-1-poilandgginchi@gmail.com>
 <2026120300-backed-deprive-58c8@gregkh>
 <CAGdLfDdeZxW1QgWJaBu0g6La1vSMVduFnL9bN+zUrx6ife9ZrQ@mail.gmail.com>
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
In-Reply-To: <CAGdLfDdeZxW1QgWJaBu0g6La1vSMVduFnL9bN+zUrx6ife9ZrQ@mail.gmail.com>

On Thu, Dec 03, 2026 at 09:31:02PM +0800, Poil Zero wrote:
> Hi Greg,
> 
> Sorry for the confusion over the name on the patch.
> 
> Poil Zero is the English name I've used for years in email, on GitHub and
> Reddit, and when reporting kernel issues. Shengqiang Zeng is the pinyin
> spelling of my Chinese name.
> 
> I'll use Shengqiang Zeng in both the From and Signed-off-by lines for v5
> and future kernel patches. I'll also address Alice's feedback in v5.

Why not just use your real Chinese name?  We will gladly take that.

thanks,

greg k-h
