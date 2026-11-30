Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029434;
	b=rqkS571XUPp5a98yme/yx+CC2EmDIYhrnQo+noNSYGuYFvAFgUiKCzGq4tAGU55/KEYa
	 76OJvBnt3iVS/7UXHTTMwfu8RTFaGqth/ESY1QXiMAOsGxH4W4qqKNCDgUBA7cPkZWO+Z
	 8w5IPrRYRp86On++vQnR65gjLOxtvHU8sM1loPZwPKHjzKFMxMUny9MR4sMUjlJbJ7LcO
	 SM8RXLqP8GJ9j2i3GS0h1v2Ve6m1DZVnPmrHVdcfsTFn2V3D1mxaBbJme95ZDYZupQ3Gw
	 mQZCxg2KDPpqV7CRdYBSqDgrmBMcXO7vzOEaNCoFhZ/n+3fk5M3+f939oM8olMkAfxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029434;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wSpG2PF1aupdBeQuqYwACL0y6/s6joZWoxioMmB4cnc=;
	b=aQKnYXQPxdG/4ScbCgDmpFEIe01HLlI+PO40Lnn72pYkQbArsiLTVzTl4Zg7HGLK/m9r
	 kczOnFgHZkbxK8J3WDAlaf2L1gvCE+XKX+04MOdz9jz/Kw20R0q3B9Q4eQ5x+AqlBBHt/
	 OUN6/Wq0VBBfdjskxHY5l3z8touxNMonU5WEFCaewvauCdbKH8NGo5XxIgtaMdfAmfipY
	 gIi43SPncFem1uirkEFfyoUAhid2Oq840tbGFW0GIWgBLzBfHYXA/0Qpubgz0aa+5rss6
	 ad+5VOCY4Uu13i3OfyZ6UFhxF+djj/9He7JLWxwGdZaIWIX5VPP0F52h2zxvFn1uMKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iia2kxbw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F228D606A31C;
	Mon, 30 Nov 2026 09:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iia2kxbw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D98671F000C1;
	Mon, 30 Nov 2026 09:03:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796029433;
	bh=wSpG2PF1aupdBeQuqYwACL0y6/s6joZWoxioMmB4cnc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iia2kxbwGzNbRgYVCj5wUR6O9pLoP079QnwroOdjzmGmWeik5VjZWIr692xMYCgR2
	 U8GscPRhPbzWnHeBiPxliL3y8y3lSA83TA5TFNSLbIpK8Q6PH8BmR+FWi8RtMSYfMi
	 M67b/yFoXijA46fakCRj82GbYtueK0GFdPxDU8WU=
Date: Mon, 30 Nov 2026 10:03:49 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: "Poil Zero(Shengqiang Zeng)" <poilandgginchi@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>, linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v2] rust_binder: unregister shrinker if binderfs
 initialization fails
Message-ID: <2026113029-spiffy-relic-9cd7@gregkh>
References: <CAGdLfDcLoYY+TNb7W0=_skPY9f4D9ELo30csgkRS+8gXdRfYOQ@mail.gmail.com>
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
In-Reply-To: <CAGdLfDcLoYY+TNb7W0=_skPY9f4D9ELo30csgkRS+8gXdRfYOQ@mail.gmail.com>

On Mon, Nov 30, 2026 at 08:46:38AM +0000, Poil Zero(Shengqiang Zeng) wrote:
> BinderModule::init() registers the Binder shrinker before initializing
> binderfs. If init_rust_binderfs() fails, the driver returns an error
> but leaves the shrinker registered and its list_lru allocated.
> 
> Unregister the shrinker on this error path before destroying its
> list_lru so that active reclaim callbacks finish before teardown.
> Return the original binderfs error.
> 
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Signed-off-by: Poil Zero(Shengqiang Zeng) <poilandgginchi@gmail.com>

Hi,

This is the friendly patch-bot of Greg Kroah-Hartman.  You have sent him
a patch that has triggered this response.  He used to manually respond
to these common problems, but in order to save his sanity (he kept
writing the same thing over and over, yet to different people), I was
created.  Hopefully you will not take offence and will fix the problem
in your patch and resubmit it so that it can be accepted into the Linux
kernel tree.

You are receiving this message because of the following common error(s)
as indicated below:

- It looks like you did not use your "real" name for the patch on either
  the Signed-off-by: line, or the From: line (both of which have to
  match).  Please read the kernel file,
  Documentation/process/submitting-patches.rst for how to do this
  correctly.

If you wish to discuss this problem further, or you have questions about
how to resolve this issue, please feel free to respond to this email and
Greg will reply once he has dug out from the pending patches received
from other developers.

thanks,

greg k-h's patch email bot
