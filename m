Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257895;
	b=SDy7qBO9WTDONmE1/yZpqBiOqs0XqK3XetQdSQhp8decjc6lLgqP6up+2Ix2DzR0Pqqx
	 uLWCaOoRWJmyTR345+J5mAxFJtsZnNirX/QdVp8XICZcpntLQy2dESyde/AaAXuVJ4L7C
	 +2bFX5saXd4v7i4AMjgTpb+oFVdEzjWGWRFw3aCowg8VXzvryk9XhG+AsZKCydyeAPeTa
	 OAhvfQh8BTNeYS7mTj/Ttou3QJmQGc+3ab3RMFgeTArZk2c1JSeJQLZpwsvHRsg/eHrmF
	 WgVYSWEJIII16KbkVn4fepDlmZMlJdBkuNuvJegnv0l7KLInQSsy+eFRYmnQz8cL4AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257895;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=LCU7+JqkE+2D6aUWqbeejASZaJx+qkwzC/G5Bb4lnpc=;
	b=5QmnYXJ1DcNUN1/tu+ilcKDVI+pVcqKrAmk/80TW3Nu+SLMoyLAdiGYKBetdAfZMN9np
	 6VmyR/XrB9Nq2o5mP2tWj8conWWOLvaRFXNRkVansgy8WdX6mbl+ZqcLBwA30/5PYh74p
	 wBBMk6VRbtHVqlPW9qQXHoX4sGxGBeXLOUXtYZ0Oud1qkwtfW8mviC7gQMUnWU/q1/ny3
	 /xdHbkb8vUdxolWxBrQ0ZhBipMf3gOMjl14KChTVYxwud6cUPu3GIyamnuRJ8rl8TS8yX
	 Ajiib+8P9dIdOsU3yPWlOdDNZreVy5nrClXXYLK2Q//yk1akKdzNvpJLgb1j5Ps/P3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONCvdEMW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04049606A68B;
	Mon, 14 Dec 2026 14:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONCvdEMW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81A491F00936;
	Mon, 14 Dec 2026 14:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797257894;
	bh=LCU7+JqkE+2D6aUWqbeejASZaJx+qkwzC/G5Bb4lnpc=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=ONCvdEMW/vrjrgnoosUKmcYXEDHbuON1ZIv5FvAzmtikVq9/JoZ51HZkhPnBvVxLv
	 0OTexB3aHk4CDBeo36qSd0g2lBJ4Aad2xh2BjZ5KzNjPqwaHTNNkWoZHzP0xhuHjNQ
	 UeJxRiShH+mBqQXAomO1Jqa5YAN6D9LJcLh0NIHYASlqW5RUd6eRGdSKAvd7hPl5CH
	 lGB6fyarooS6GaY9P3D4+q6O5LvtUAuZkfmXlzdM1yPg6eKA7ULl5TDU1ZGQ5P+CRu
	 pNbkH4d9DfbEQUbkvykAx2qY8bKHWPqqRjq9LWlE0jA/F3Q4/KdfuJefkVEaXpL2fF
	 FyUtWUqNVShJg==
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 15:18:08 +0100
Message-Id: <DNKIQZXU3CJH.13QA6G63FM6K4@kernel.org>
Subject: Re: [PATCH v8 2/3] drm/tyr: add TyrIrq threaded IRQ wrapper
Cc: "Laura Nao" <laura.nao@collabora.com>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Alice Ryhl" <aliceryhl@google.com>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Tamir Duberstein" <tamird@kernel.org>, "Alexandre Courbot"
 <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <rust-for-linux@vger.kernel.org>, <kernel@collabora.com>, "Deborah Brouwer"
 <deborah.brouwer@collabora.com>
To: "Daniel Almeida" <daniel.almeida@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261211-tyr-irq-v2-v8-0-ceb70490314b@collabora.com>
 <20261211-tyr-irq-v2-v8-2-ceb70490314b@collabora.com>
 <179701548426.529733.18019921942214685111.b4-review@b4>
In-Reply-To: <179701548426.529733.18019921942214685111.b4-review@b4>

On Fri Dec 11, 2026 at 7:58 PM CET, Daniel Almeida wrote:
> On Fri, 11 Dec 2026 15:18:13 +0100, Laura Nao <laura.nao@collabora.com> w=
rote:
>> diff --git a/drivers/gpu/drm/tyr/irq.rs b/drivers/gpu/drm/tyr/irq.rs
>> new file mode 100644
>> index 0000000000000..28fbdafd31f1a
>> --- /dev/null
>> +++ b/drivers/gpu/drm/tyr/irq.rs
>> @@ -0,0 +1,240 @@
>> [ ... skip 205 lines ... ]
>> +        // deregistered. `free_irq()` itself waits for any handler alre=
ady in
>> +        // flight to complete, and having already flagged `Unregisterin=
g`, such a
>> +        // handler will not re-enable the mask (see `TyrIrq::handle_thr=
eaded`).
>> +        let handler =3D self.registration.handler();
>> +        let hw_guard =3D handler.hw.access();
>> +        *handler.lock.lock() =3D IrqState::Unregistering;
>
> This lock needs to still be taken when the statement below runs:
>
>> +        handler.irq.clear_mask(hw_guard.iomem());
>
> But since there is no let binding, it is immediately unlocked instead.
>
> Could you please reintroduce it? i.e.:
>
> let mut state =3D handler.lock.lock();
> *state =3D IrqState::Unregistering;
> handler.irq.clear_mask(hw_guard.iomem());

That seems very error prone (as this patch kind of proves). Your synchroniz=
ation
primitive should ideally own the data it synchronizes against, alternativel=
y you
may also use LockedBy.

Isn't this possible in this case? If not, what's the issue?
