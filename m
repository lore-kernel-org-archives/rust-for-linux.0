Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852115;
	b=i190tuv/dEs+H+aFM6ut2Mim+x0Ff9C2vDGmZlGHbBxqOYLfK6kofO+ATxfn1vhu+Kl8
	 nMLFJdB0Msi0SVdIC+Bswd9L6aWO5oB+JLRcTCZrmFxEQxpOjgavMfFDELx6AxAn6Jl7p
	 VXqxFkgGwedH1y2tW7tdX7/o5WnMTDbJqjBV6Ru5SXq4GvbgU42dto3xTdrzO4YtLHvSk
	 /zXCG9cumpsjV9jVoxl8d3ct7/Q5vLNV+NrIhpeNa30mq0Hv9Y4VUuqAYN6OtOMyShWcY
	 hDaFU1bPkF7R8zSCEcidBzjduHHTKTQ4BSAfd8f1JPkNLOTCPZK09rh3z6e/8+nYuRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852115;
	h=Received:DKIM-Signature:Received:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer;
	bh=oW+ZUjV03JGvOEROxBjvDjhIy3i+r5vwnWMwReUkw1o=;
	b=FtnidCOOnGrHBSwd9yb0KV4mkkfEWfL7GxE1jUPKqDesGa3uTQYhi2EcI3h/hXo7bMER
	 Se5XXdCrrVa26V8jjHNwv/svxLtfyeX6MXqgCSGTXgDQQ+IkXmzN8pzRm3WBhZMlq6DPm
	 IaGZ4ZU3ce7EYVzXHSwm7u2AbNgzjhRUg+4RQqiZi18sOQgnS9D+GQUzBQUlic+TzOYNq
	 p5Lu9X7eMa9JCvm1gx1uacKyYKSSJEqN2QojW1bo2yZXuZqttx43JZxAGxfqgOgb67O0J
	 8LvK3CZIq5NE5Gji0Q+7cVpU4xc/2OvHHGsISBtv6zKjMzNdlhx5SGo5mvS4EnJq6Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9O1ZDfc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B4D606A31D;
	Wed,  9 Dec 2026 21:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9O1ZDfc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F2D31F00A07;
	Wed,  9 Dec 2026 21:35:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796852115;
	bh=oW+ZUjV03JGvOEROxBjvDjhIy3i+r5vwnWMwReUkw1o=;
	h=Subject:From:In-Reply-To:Date:Cc:References:To;
	b=H9O1ZDfculYUkdj1cx/rqllR6fbbCvhntbQbjnbHJEmu9kyQ8X74QoSy8HH9BkHRY
	 Ehr7HkC5xxmPTGXT6DVx0k0snAMa9ffswIhX1ApQQpFHwqAJKS6qho7KvUj65k2+hm
	 /V0OK5pYdD+l3jmJnwg/aSQcKBbHOuP3ebfok4fU4ATFdn2Ls2Ap0o24eM0H3J/v/6
	 At6lc4nmicS0O+dU4mlUFANfkIArxOJYT5CatdFw/OSzcxDx5sNM4oMZS+G5DLolRp
	 q3CVV/Nd4d2fy11vW8PBFTrJjCg68vXyaw3K87jqGSs7WuAgfgYQIKeZvEHPvaGSGX
	 vw9x/YqQUAjvw==
Received: from smtpclient.apple (localhost [127.0.0.1])
	by Daniels-MacBook-Air-2.local (Postfix) with ESMTP id 83A7D69855D7;
	Wed,  9 Dec 2026 18:35:13 -0300 (-03)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 1/2] drm/tyr: get preallocated gpuva before mapping
 starts
From: Daniel Almeida <daniel.almeida@kernel.org>
In-Reply-To: <20261207-b4-mark_failed-v2-1-ff64d4da1553@collabora.com>
Date: Wed, 9 Dec 2026 18:35:03 -0300
Cc: Danilo Krummrich <dakr@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 sunke@kylinos.cn,
 alvin.sun@linux.dev
Content-Transfer-Encoding: 7bit
Message-Id: <9348E871-4458-44AD-9BF0-70CEFCEA583F@kernel.org>
References: <20261207-b4-mark_failed-v2-0-ff64d4da1553@collabora.com>
 <20261207-b4-mark_failed-v2-1-ff64d4da1553@collabora.com>
To: Deborah Brouwer <deborah.brouwer@collabora.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
