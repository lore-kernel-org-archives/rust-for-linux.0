Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796135360;
	b=D+XfCGzE10R8d8lwDkAxuDIVRLhTjwmkGKfWKmthfB01S2NfYughKcYMoXBzZ3kVsOsD
	 /j3MO2SAKylIsKD01litsXYSHmhtUWUIgnHstBxlcAGYSP/TTddDEysYzAqzIDPRUB2p9
	 qX2E+yGbhBhNFkQ4w/Vk5lc4Y6aAi//ZXbb5ewO1js0C3CVQera6Wx7oHWSR41MLlebbn
	 rM0phRveuGO+1HC4a4MAsDH6wZy5nZPMzAFyKS1yj4rD0exXefCeL4Bsq5Gd7t9UQNPXy
	 6l7YlO2L8iFASwnHz+40Vfa7+3hMwFy134TZbghKkJ95qHOs2V9e8fTYS2eeZS59wFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=9gKT/3ggy0WBHjuXGUW0fGihv1bIyS8gm3k+0En8Jag=;
	b=F8ouGtV+4qg8lCvN5pYV68FJvgD40frFi9H1Ufd+1oTDcb0j7I79Fup23+NTVm5XRxXD
	 LDGoi8Vi6xVZKvkygYrF2HGK0BKU1JUEsO68Xm1cj+92jxmEM52qp3Up3TR8fG4o2II62
	 nYuQ05rE6fgP7rjQbCJ1ckdzJJ94sdN7pDzERXqA6fbMfzBL77gW2muwAn6TP4Uy9NPFS
	 9uBWDalHYhZZ27SFLU7kJqRKS7DJb7k9ZCrNfZKAK/H4S03Q9+pqzJWxLGCnji+yAlCUV
	 9QXTC2lDt0pK37ZXn02aifI3CF/YKeLbEmbYh8KftxGHOaI8jQS3Yqp/TDfxFkWscuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hNV1gtOo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAAA606A32F
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 14:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DAAA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hNV1gtOo
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-490d59c3edaso8107658f8f.1
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 06:29:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796135350; cv=none;
        d=google.com; s=arc-20260327;
        b=L4xRO6b5ZM9QrBE8W0/29i3xu6WbaC6r5SdWHKTBi+lT4vQWY0LZ11v0mVJs2YZUW4
         ls5Vdbm7XOsTkI36JDuJb6cqNAhmHyYB7nylcQBaqhaC559irmyufr7s2Kr2y/1/HUPK
         SJQRqVCwYAKpSNYIPucgvpxsmk8+Qb/VDilaSf8CwX3oH48tAbAlEbqTdofbQGy+IQk/
         hBKRFaWxc2EROhJlqOBpMZ0p3j9FAg6N7vmRcxaoZIWZKN1yBEkII4wdPPm7cDCYaVVu
         XL7HuQwBu+LJdLZ1Bcpxf9Kql0w6GyCZC3YFgQc8ClCmR3cI6qJDCxINlw4eJw7kNrmA
         WnuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9gKT/3ggy0WBHjuXGUW0fGihv1bIyS8gm3k+0En8Jag=;
        fh=4UMeRj4ae0Vk54UvbwnZOuVCIIULZgqRbvu3Xnru4DY=;
        b=k+DfMhMxd/QYtl7TJ1JqhEK4Z0ZxzWEmZPADb+Wz1qQsl6T0GXKnPeq0BoI6ne+sDv
         XfDneUbNjEwzXDXt/f7g68ACR2uAGPSLvn9saaKYzDwF1XDhHAOkaWkpRRR6NdgEmrgJ
         ul4/D+TugjKDJCkeVOM+n973yCNyjuCa8suM+6hdriA10RFNskza0yRnHuj2apPyVzmv
         b2uUJWxSnr6RrYkVcjCFLbq7wK35NRWCrEuQ3J5+iDvjh2dJkIadQ1tOGcYLnJxr27qT
         N6Akt/bVEK8/n5zJRqtMeJ/2QkbcLFugaBH0PPkMVmb8PF4z5hxAXhh5N3oyyW4EoMxg
         DDkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796135350; x=1796740150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9gKT/3ggy0WBHjuXGUW0fGihv1bIyS8gm3k+0En8Jag=;
        b=hNV1gtOoA/fj7/fzNlerXe0HYzEpHVNBDsRCQliRmSu7pgG/sq38BbejQ0LVQO+5/G
         IAYbaF6OA+qVFacGz5RLzaL+Lb2AbqpqqOL/9k6qdIy63S8lOpjN9sN9+PvvnPJ2Mfhq
         4k3ImlI83DR4ixN69eX5aPB7GcuIOzUSO7tWz+lVVYkMggmzE4MODqZSnaFqXFJTNNVo
         o3njZEZs4s4WuyBVV8LmONW+GUrHgyNSQpzXy/PEjJHBqv6MXla1GkhlWh1IhkCjcL+T
         CtH1jAz202Lh3mDMcD/9E79IUrDfydSf8Y5OpSqayB6D0aEL26puOif4pN43QrKhsbbl
         a8mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135350; x=1796740150;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9gKT/3ggy0WBHjuXGUW0fGihv1bIyS8gm3k+0En8Jag=;
        b=v/DFBkYVfEc+TUTc6MxGJ0+IR4/fr0Z9Y6XfZ6OLk2Jrx7ROF/SYGapiM9ekkVSjbq
         jH6Js9XTqfkHcXqCfI5rc1EbmbUUAhxfwUefKBN5mJRscv2zz1Xb9s5xhDSAqWv6W6hP
         n+mg0ZCIub4cHfkYX+Z/Uwh2hitZjvcSmAime9KCO8qn41C5GzK6FzyQbjji2FFvWvOV
         tf88xkGvH4Tts/A/Dsy81/vdy9Q1vByGqbtVuSf0WEqBFFUXqwcE+hB+gL3Np6X8te+w
         1kxtm4r0uC7XcLjgyV6nb3E3CuQC8FhO+9nxVnvuIwWkZGBcfur49Jc0Cn27oC/0VUtU
         5icw==
X-Gm-Message-State: APuU4Z8tboKxGEd+WwoekKOGR+S38AWLowmB+iuhUWAb+xlV0wygMDVz
	eIadw851ItdiOMaFLUloyzb1IG3Y2Qb81Zu2QBdvpx9Ge2sRePUF0kJMVcsIaFN9cQeSJskF84Q
	EituFRWeFdHMVmXvW++pX9RCXy6tn4v7dMIcyOYtI
X-Gm-Gg: AZFdTZeeTwdgnMAItseh+tPzLxqtUbnkUwIdwJjeFxlgP4BuRX/j7f/5kqXzkrp0dNF
	8VcgZUn+yMP6dVua5UpwRNB+9CXSfJsOA69iIZkd8GiOU0lpZVkTGikQNxOt8MrMsscaRAXyFX8
	9Kz5Apu47HIgYxjypY7QCoelvhE1X7mEK8iRVu4LmhcR99OWgW02O5xjjCclVMnW0S5pgJeLz+c
	CoMcFkh+j+21QLPhHiDLC3+jU5VbGInW2wEds3lWoBpMIOAqPKMCyhnI74w50SBS/4SRRKbUBaN
	DqwaBZD/+9C5vvMBbVN0rbv75fCoGElDMrw19RQKTNJ1sRlo5OUtlAU0NEJTSc0SwNzBUGFSwoW
	SXEC6PObufN2wQnPws6auggFZzAL/sUN98fAdU40oVZ2ZeXC2G97oFRx/WHZByQJThPOd/0ud0B
	ML3fmmvbjejWFe4w==
X-Received: by 2002:a05:6000:29c6:b0:4a6:56b1:cfc9 with SMTP id
 ffacd0b85a97d-4abb41f4e0cmr54543626f8f.22.1796135349470; Tue, 01 Dec 2026
 06:29:09 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261022204924.230453-1-enselic@gmail.com>
In-Reply-To: <20261022204924.230453-1-enselic@gmail.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Tue, 1 Dec 2026 15:28:55 +0100
X-Gm-Features: Aa3M54pmn-CsAFWUO0bKsrqhEopd9SqevkYY7Qi3ATY0FsNNjtx3mGDdLIdBv7E
Message-ID: <CAH5fLgg9m-H3mc94Sh-X=jdJgkWLij9wtTPuQf-Cv9_a5=ut-g@mail.gmail.com>
Subject: Re: [PATCH] rust: list: Improve `List::remove()` SAFETY comments (and
 remove TODO)
To: Martin Nordholts <enselic@gmail.com>
Cc: rust-for-linux@vger.kernel.org, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nikolai Grlica <nikolai@nikolaigrlica.dev>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Oct 22, 2026 at 10:51=E2=80=AFPM Martin Nordholts <enselic@gmail.co=
m> wrote:
>
> See the comments themselves for more details.
>
> Signed-off-by: Martin Nordholts <enselic@gmail.com>
> Suggested-by: Miguel Ojeda <ojeda@kernel.org>
> Link: https://github.com/Rust-for-Linux/linux/issues/351
> ---
>  rust/kernel/list.rs | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/rust/kernel/list.rs b/rust/kernel/list.rs
> index 0f367264ee2e..24f2896feff2 100644
> --- a/rust/kernel/list.rs
> +++ b/rust/kernel/list.rs
> @@ -599,11 +599,12 @@ pub fn pop_front(&mut self) -> Option<ListArc<T, ID=
>> {
>      ///
>      /// `item` must not be in a different linked list (with the same id)=
.
>      pub unsafe fn remove(&mut self, item: &T) -> Option<ListArc<T, ID>> =
{
> -        // SAFETY: TODO.
> +        // SAFETY: The user provided a reference, and references are nev=
er dangling. Additionally,
> +        // our pointer will not outlive the lifetime of the reference.
>          let mut item =3D unsafe { ListLinks::fields(T::view_links(item))=
 };

I don't love the wording "Additionally, our pointer will not outlive
the lifetime of the reference." How about:

SAFETY The user provided a reference, so `item` is valid for the
duration of this call to remove().

> -        // SAFETY: The user provided a reference, and reference are neve=
r dangling.
> +        // SAFETY: The raw pointer is valid because we just derived it f=
rom a reference.
>          //
> -        // As for why this is not a data race, there are two cases:
> +        // As for why deferencing is not a data race, there are two case=
s:

typo: dereferencing

> @@ -628,6 +629,7 @@ pub unsafe fn remove(&mut self, item: &T) -> Option<L=
istArc<T, ID>> {
>
>              // SAFETY: We just checked that `item` is in a list, so the =
caller guarantees that it
>              // is in this list. The pointers are in the right order.
> +            // Mutating `&T` is ok, links are behind `UnsafeCell` (in `O=
paque` in `ListLinks`).
>              Some(unsafe { self.remove_internal_inner(item, next, prev) }=
)

This argues about mutations of `links`, but remove_internal_inner()
lists no such safety requirement in its docs, so this should not be
mentioned here.

Alice
