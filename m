Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441380;
	b=Z5kJALEiWbvnerD1bqCrWZtKhV3riK+YWCj5KpTaEGAi7rJr0eiy/TYGFdPswE1Sa4oQ
	 vfA39gwmtZ1g+kzmZqt5g/PDifxixQWPEt/gValapwDCVx8X6eVMKMglt+VdwwUqFHncz
	 GGtIuYmG7Hd5Fp98oLU7uP6TVCk2VtHJDU+tqLNf4t1m5fPiWJuys/Rj5JPwqvmPjOYGl
	 Gpu5iGFvhGv8MhlJT8yKgMNh/il9HD40Qr7BvTHZZ2JWXcbtky5qhuBjc4xdesCd5LRp4
	 a7z298Kcdym8lirEKonezuiFWC3FqgyVpAHSnt6aNlUnEshFNPmffm70bvOSCq3V1YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441380;
	h=DMARC-Filter:Received:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:X-HE-Tag:
	 X-HE-Meta;
	bh=TiL9aTmOcc9eeEYr+1hn4jUflOwVaSQEUrFjhHcKETI=;
	b=rtjt7/3LWruDMo6f4pvXfL2nLtQRpB9UItfA1i/1ymRK0bpBQRpqEQ/Gd11P8661KH+t
	 tgN6QsOXTifuKcXP+FeFwKyoKJ+clvf3rtdUjDmw/u4NSHMFlL0O6PNtR/aZSzZiPJXMH
	 Z3/5ACFxeokwuzWHF9iBPWdbY4dHb4JvWaXDUEE6G3FHBIIPo1CinUUboBjn02v2Bj6dZ
	 X5Cok+CDXqw8HbKhNCDtcIfLyU/ZlKd/R1SsMf4LgMVGjjE78YSA04FKwep9QChiYgKrH
	 tu1QwPWS/bb/ICDPxRLgLXzPNGeL91AQoy8PuYuX0OW7Htdk746gOqfK3PMLrFBxwkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=perches.com;
	spf=pass smtp.mailfrom=perches.com;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72024606A31F;
	Mon, 28 Dec 2026 07:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72024606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=perches.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=perches.com
Received: from omf20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E1BB816040B;
	Mon, 28 Dec 2026 07:02:51 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: joe@perches.com) by omf20.hostedemail.com (Postfix) with ESMTPA id B953720029;
	Mon, 28 Dec 2026 07:02:49 +0000 (UTC)
Message-ID: <50cbd6985588d57f8a87511e31536c4aff2a8f65.camel@perches.com>
Subject: Re: [PATCH v2] checkpatch: add warning for panicking Rust methods
From: Joe Perches <joe@perches.com>
To: Faris Alfarhan <alfarhan@faris0x.dev>, apw@canonical.com, 
	dwaipayanray1@gmail.com, lukas.bulwahn@gmail.com
Cc: ojeda@kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Sun, 27 Dec 2026 23:02:48 -0800
In-Reply-To: <010201a2bb6f125c-15fd5fa3-3c03-4d54-b23e-1ce52b40df84-000000@eu-west-1.amazonses.com>
References: 
	<010201a2bb6f125c-15fd5fa3-3c03-4d54-b23e-1ce52b40df84-000000@eu-west-1.amazonses.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Rspamd-Queue-Id: B953720029
X-Stat-Signature: 9go6ygegxusad9dzka9fj9dnnkk7e3x6
X-Rspamd-Server: rspamout07
X-Session-Marker: 6A6F6540706572636865732E636F6D
X-Session-ID: U2FsdGVkX1/9o9zPgFWLwi9hkZ6OEj/0lLXV7QkrK8A=
X-HE-Tag: 1798441369-301758
X-HE-Meta: U2FsdGVkX19Nx3yoBukOsilcrEDCm4UbwUf65Gr8PfoIM0k5aQFuJNBytRe5AUJM8Cv0UraFMmaqab5TKk5abZqCoRg7I2ZT2Bl0G4B0aIiXvG4EI3Xn0ksW25Xq7TY1a9i8e4iloCbZB6Xcw8qRJZaCF6aimWQuecu/3OChc7Qqz6YoQ3glMXRjqW9vEUY/WW+JNoSb06NqSC05S+KkBiBxwr8LFVNmorcmn+udIwrUjYSlaHqh8T5CR9aUxn/rA/NTPsrTgBaVzLgGHzAqQzQajTWu/yvs4vIw17lqE9sb+657S/xQ57tGvw5+jHcV

On Mon, 2026-12-28 at 06:55 +0000, Faris Alfarhan wrote:
> Rust panics currently crash the kernel, so warn about common panicking
> methods such as unwrap() and expect() in patches touching Rust files.

v2: no changelog

why so different?
