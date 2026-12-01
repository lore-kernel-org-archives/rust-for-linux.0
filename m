Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123250;
	b=3djnCePmj++091X14t8c6Q8Vavc65r/d6vp92gjg2YYfoS5hSK5N+CUb34HPfAZKMJs3
	 1tYhAzW6xR++PeT8IdtQMB7Bdqxfw3ny6A+SAYrcrJF3rpN8uygPFmIQ5pQjdwqeTaE4H
	 VNd4LMcXbcTClB+olxK+aFGR5lQEgcx1oKJYxSUA8NrzyQ3NaufvYTwMNLEOedyvD5Pql
	 Yl3FuRM8w648jrvQL6QdHx2mdXtU5Mo4fdGseoAtTYlJ3VvCOBC2vYnSianFRl2/QYKCg
	 npFlnzCIDMOUZ5hlLQev8qOI9pfR71iFrPSyK8vwqmLHXYeQ5BoDDccR7IzzQ+dpEWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123250;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=oxSBgDzVa4xwzhe3j+zb888rWsU9OO83tmDWBgWxewg=;
	b=JuTh1vnVEqV3dZnEVt9N1TyIIr14j4uU74G4pF2LfD7OIBVUmfZO8ShZ+yF45zqL0QSq
	 uWWtqis2WLmo8onrYrEkPDC3k6Q1iAP4a2zADyiAUUGl5Kb+dj242nC9FI5Jdj6X7K7AA
	 23sIjFuhxOtwl3KF9jQ05HskHnjDF8I/ZQ5rLEpGqaNvQJ5mlSEzi3fwiBzSE02ZQaLYA
	 8jIrZW8veFzICpMe+h++4oWyVMMlwWZLmnCA38hSSBhNvPyHD1sfvFJg3IDem4Q6mNLxy
	 tq2l9ToPNnKFSfKGenoVb3NlNaPBtZIJOHB1vKfPBkIjC+JtnIMAo0yyiocQJaAvzgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=HtlBhrlq;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954D3606A332;
	Tue,  1 Dec 2026 11:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 954D3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=HtlBhrlq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796123247;
	bh=Tlm+mhirlNKOnyhSlHXj3MqYPWkWUIPmu5J0C4y+xbU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=HtlBhrlq+3EmfTLS029AtZnJ2s9TJlWQQOyZ3rX0xHRuBsf6UC4eW0GOvbdVea6Kb
	 eTSVdgOY0gT5ZyjqbZa38VlcZgAjhvXtMeWOXzq+UtushyTFljE7gmv+uzHIzUCFgZ
	 LzKwqODAwmlLsMWF+agO2wGq3m7Fy2goGgVDCILn8hsP5HlM7tUoSh7QpmQScjHEvb
	 1iVZFq2EdruzqKzZ1ARL7bx23B1dnzbiPgzz+n1sON0YyPUyn7JDKif8ibnf+YX56B
	 fbNnLXeWRrv1E67TqgzNbbjS/xlVUmY4Db3ZLt6WPMuS5HFzAESlD7Mdue7aOyTrLy
	 /gxllFe29M58w==
Received: from fedora1.home (unknown [100.64.0.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbrezillon)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id EC5D517E0390;
	Tue, 01 Dec 2026 12:07:26 +0100 (CET)
Date: Tue, 1 Dec 2026 12:07:20 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Ketil Johnsen <ketil.johnsen@arm.com>
Cc: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>, Chris Diamand
 <chris.diamand@arm.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Daniel Almeida
 <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v5 10/13] drm/panthor: Use a copy of suspend buffer
 sizes
Message-ID: <20261201120720.7ffe5598@fedora1.home>
In-Reply-To: <20261116112601.3483649-11-ketil.johnsen@arm.com>
References: <20261116112601.3483649-1-ketil.johnsen@arm.com>
	<20261116112601.3483649-11-ketil.johnsen@arm.com>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 16 Nov 2026 12:25:58 +0100
Ketil Johnsen <ketil.johnsen@arm.com> wrote:

> Store the suspend buffer sizes (normal and protected) provided by FW
> after FW start. Unsafe to read directly from FW as these will return
> zero between FW load and FW start.
> 
> Signed-off-by: Ketil Johnsen <ketil.johnsen@arm.com>

Reviewed-by: Boris Brezillon <boris.brezillon@collabora.com>

> 
> ---
> 
> v5:
> - First version of this patch in this patch set.
> - This change was previously in a different patch in the set.
> ---
>  drivers/gpu/drm/panthor/panthor_fw.c    | 25 +++++++++++++++++++++++++
>  drivers/gpu/drm/panthor/panthor_fw.h    |  3 +++
>  drivers/gpu/drm/panthor/panthor_sched.c |  6 +++---
>  3 files changed, 31 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_fw.c b/drivers/gpu/drm/panthor/panthor_fw.c
> index fc07796fc9ef7..b565b362f401f 100644
> --- a/drivers/gpu/drm/panthor/panthor_fw.c
> +++ b/drivers/gpu/drm/panthor/panthor_fw.c
> @@ -255,6 +255,12 @@ struct panthor_fw {
>  	/** @iface: FW interfaces. */
>  	struct panthor_fw_iface iface;
>  
> +	/** @suspend_size: Size of regular suspend buffer */
> +	u32 suspend_size;
> +
> +	/** @protm_suspend_size: Size of protected suspend buffer size */
> +	u32 protm_suspend_size;
> +
>  	/** @watchdog: Collection of fields relating to the FW watchdog. */
>  	struct {
>  		/** @ping_work: Delayed work used to ping the FW. */
> @@ -549,6 +555,16 @@ panthor_fw_alloc_suspend_buf_mem(struct panthor_device *ptdev, size_t size)
>  					"FW suspend buffer");
>  }
>  
> +u32 panthor_fw_suspend_size(struct panthor_device *ptdev)
> +{
> +	return ptdev->fw->suspend_size;
> +}
> +
> +u32 panthor_fw_protm_suspend_size(struct panthor_device *ptdev)
> +{
> +	return ptdev->fw->protm_suspend_size;
> +}
> +
>  static u32 section_vm_map_flags(const struct panthor_fw_section *section)
>  {
>  	u32 cache_mode = section->flags &
> @@ -985,6 +1001,15 @@ static int panthor_init_csg_iface(struct panthor_device *ptdev,
>  		return -EINVAL;
>  	}
>  
> +	if (!csg_idx) {
> +		/* We make a copy of these sizes, as csg_iface can read these
> +		 * as zero during full GPU reset, between FW sections being
> +		 * reloaded and FW fully booted.
> +		 */
> +		ptdev->fw->suspend_size = csg_iface->control->suspend_size;
> +		ptdev->fw->protm_suspend_size = csg_iface->control->protm_suspend_size;
> +	}
> +
>  	if (csg_idx > 0) {
>  		struct panthor_fw_csg_iface *first_csg_iface =
>  			panthor_fw_get_csg_iface(ptdev, 0);
> diff --git a/drivers/gpu/drm/panthor/panthor_fw.h b/drivers/gpu/drm/panthor/panthor_fw.h
> index 4eda8f8e714c1..b3bf00191a96b 100644
> --- a/drivers/gpu/drm/panthor/panthor_fw.h
> +++ b/drivers/gpu/drm/panthor/panthor_fw.h
> @@ -511,6 +511,9 @@ panthor_fw_alloc_queue_iface_mem(struct panthor_device *ptdev,
>  struct panthor_kernel_bo *
>  panthor_fw_alloc_suspend_buf_mem(struct panthor_device *ptdev, size_t size);
>  
> +u32 panthor_fw_suspend_size(struct panthor_device *ptdev);
> +u32 panthor_fw_protm_suspend_size(struct panthor_device *ptdev);
> +
>  struct panthor_vm *panthor_fw_vm(struct panthor_device *ptdev);
>  
>  void panthor_fw_pre_reset(struct panthor_device *ptdev, bool on_hang);
> diff --git a/drivers/gpu/drm/panthor/panthor_sched.c b/drivers/gpu/drm/panthor/panthor_sched.c
> index ca6aa6a55661a..9c78f04d4f30a 100644
> --- a/drivers/gpu/drm/panthor/panthor_sched.c
> +++ b/drivers/gpu/drm/panthor/panthor_sched.c
> @@ -4058,7 +4058,7 @@ int panthor_group_create(struct drm_file *file,
>  	struct panthor_scheduler *sched = ptdev->scheduler;
>  	struct panthor_fw_csg_iface *csg_iface = panthor_fw_get_csg_iface(ptdev, 0);
>  	struct panthor_group *group = NULL;
> -	u32 gid, i, suspend_size;
> +	u32 gid, i;
>  	int ret;
>  
>  	if (group_args->pad)
> @@ -4109,8 +4109,8 @@ int panthor_group_create(struct drm_file *file,
>  		goto err_put_group;
>  	}
>  
> -	suspend_size = csg_iface->control->suspend_size;
> -	group->suspend_buf = panthor_fw_alloc_suspend_buf_mem(ptdev, suspend_size);
> +	group->suspend_buf =
> +		panthor_fw_alloc_suspend_buf_mem(ptdev, panthor_fw_suspend_size(ptdev));
>  	if (IS_ERR(group->suspend_buf)) {
>  		ret = PTR_ERR(group->suspend_buf);
>  		group->suspend_buf = NULL;

